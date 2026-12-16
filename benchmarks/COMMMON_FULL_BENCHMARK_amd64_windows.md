# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 18:55 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1893/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.56× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,356.0 | 4,773.0 | 3.52× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 870.0 | 3,060.0 | 3.52× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 820.0 | 2,770.0 | 3.38× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 860.0 | 2,900.0 | 3.37× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 840.0 | 2,710.0 | 3.23× slower |
| maximum **NumPy wins** | 1,024 elements | 787.6 | 2,375.0 | 3.02× slower |
| minimum **NumPy wins** | 1,024 elements | 824.9 | 2,431.7 | 2.95× slower |
| trunc **NumPy wins** | 1,024 elements | 859.5 | 2,511.0 | 2.92× slower |
| floor **NumPy wins** | 1,024 elements | 735.4 | 2,094.2 | 2.85× slower |
| ceil **NumPy wins** | 1,024 elements | 745.1 | 2,100.9 | 2.82× slower |
| argmax **NumPy wins** | 1,024 elements | 1,279.5 | 3,503.0 | 2.74× slower |
| fmax **NumPy wins** | 1,024 elements | 855.0 | 2,296.5 | 2.69× slower |
| fmin **NumPy wins** | 1,024 elements | 878.5 | 2,084.5 | 2.37× slower |
| fmin.different **NumPy wins** | 1,024 elements | 847.5 | 2,000.0 | 2.36× slower |
| rint **NumPy wins** | 1,024 elements | 790.0 | 1,668.5 | 2.11× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,900.0 | 1.77× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,000.0 | 1.74× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,635.0 | 2,750.0 | 1.68× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,440.0 | 2,390.0 | 1.66× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,480.0 | 2,440.0 | 1.65× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,686.9 | 4,409.7 | 1.64× slower |
| Array method: min **NumPy wins** | 1,024 elements | 930.3 | 1,367.0 | 1.47× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,650.0 | 2,420.0 | 1.47× slower |
| Array method: max **NumPy wins** | 1,024 elements | 950.2 | 1,377.8 | 1.45× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,300.0 | 1.38× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,291.1 | 3,132.5 | 1.37× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,399.3 | 4,581.5 | 1.35× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,830.0 | 3,770.0 | 1.33× slower |
| logical and **NumPy wins** | 1,024 elements | 1,805.7 | 2,383.3 | 1.32× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 6,350.0 | 1.30× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,550.0 | 3,300.0 | 1.29× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,900.0 | 11,300.0 | 1.27× slower |
| isnan **NumPy wins** | 1,024 elements | 1,007.5 | 1,276.5 | 1.27× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,570.0 | 1,950.0 | 1.24× slower |
| equal **NumPy wins** | 1,024 elements | 713.0 | 881.2 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,400.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,900.0 | 26,800.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 26,800.0 | 1.21× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,772.0 | 19,118.5 | 1.21× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,174.4 | 1,420.8 | 1.21× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,430.0 | 1,730.0 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 5,200.0 | 1.21× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,167.9 | 9,845.9 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 6,500.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 6,600.0 | 1.20× slower |
| not equal **NumPy wins** | 1,024 elements | 724.4 | 868.0 | 1.20× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,530.0 | 1,830.0 | 1.20× slower |
| vecdot **NumPy wins** | 1,024 elements | 979.0 | 1,158.5 | 1.18× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,315.0 | 5,100.0 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 27,300.0 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,700.0 | 26,800.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,550.0 | 5,350.0 | 1.18× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,540.0 | 1,810.0 | 1.18× slower |
| divide **NumPy wins** | 1,024 elements | 1,026.7 | 1,206.5 | 1.18× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,585.0 | 1,860.0 | 1.17× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,550.0 | 1,810.0 | 1.17× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 710.0 | 825.0 | 1.16× slower |
| less **NumPy wins** | 1,024 elements | 718.5 | 831.9 | 1.16× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,620.1 | 9,890.7 | 1.15× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 9,720.3 | 11,137.0 | 1.15× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 4,300.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 5,200.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,200.0 | 1.11× slower |
| true divide **NumPy wins** | 1,024 elements | 1,039.2 | 1,149.3 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,100.0 | 24,350.0 | 1.10× slower |
| isfinite **NumPy wins** | 1,024 elements | 1,040.5 | 1,143.5 | 1.10× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 10,100.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,800.0 | 23,600.0 | 1.08× slower |
| log2 **NumPy wins** | 1,024 elements | 10,390.5 | 11,136.5 | 1.07× slower |
| logical or **NumPy wins** | 1,024 elements | 1,852.7 | 1,977.5 | 1.07× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 6,800.0 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 23,600.0 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 55,550.0 | 58,400.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 98.0 | 103.0 | 1.05× slower |
| sqrt out **NumPy wins** | 512 elements | 830.0 | 870.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,500.0 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,970.0 | 8,340.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 98.0 | 102.5 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 5,750.0 | 1.05× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,200.0 | 15,800.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 5,300.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 56,300.0 | 58,500.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,500.0 | 1.04× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,925.0 | 10,215.0 | 1.03× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,170.0 | 3,255.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 4,000.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,900.0 | 4,000.0 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,650.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,285.0 | 10,500.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,300.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,145.0 | 28,500.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,900.0 | 16,100.0 | 1.01× slower |
| round **NumPy wins** | 1,024 elements | 1,579.2 | 1,597.1 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,700.0 | 18,900.0 | 1.01× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,250.0 | 18,400.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,300.0 | 15,400.0 | 1.01× slower |
| exp **NumPy wins** | 1,024 elements | 5,759.0 | 5,781.0 | 1.00× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 26,400.0 | 26,500.0 | 1.00× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,520.0 | 12,560.0 | 1.00× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,395.0 | 75,540.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,500.0 | same speed |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,450.0 | 23,450.0 | same speed |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 14,900.0 | same speed |
| ascontiguousarray | 3 elements | 97.5 | 97.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 56.7 | 56.4 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 10,100.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 17,600.0 | 1.01× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,670.0 | 13,515.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 24,800.0 | 1.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,650.0 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,665.0 | 8,540.0 | 1.01× faster |
| random.rand | 1,024 elements | 7,235.0 | 7,128.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 25,900.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 16,150.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,300.0 | 19,000.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 5,400.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,950.0 | 20,450.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 16,100.0 | 1.02× faster |
| arcsin | 1,024 elements | 7,377.5 | 7,190.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,700.0 | 1.03× faster |
| power | 1,024 elements | 18,250.0 | 17,765.0 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,195.0 | 75,140.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 102.1 | 99.1 | 1.03× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,440.0 | 21,735.0 | 1.03× faster |
| pow | 1,024 elements | 19,128.0 | 18,505.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 17,300.0 | 1.03× faster |
| arcsinh | 1,024 elements | 23,202.0 | 22,415.5 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,450.0 | 9,120.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,650.0 | 4,485.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,750.0 | 24,800.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,300.0 | 20,500.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 12,000.0 | 1.04× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,560.0 | 3,410.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,600.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 15,200.0 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 9,040.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,100.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 16,100.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,700.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,050.0 | 12,300.0 | 1.06× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,710.0 | 1,610.0 | 1.06× faster |
| around | 1,024 elements | 1,733.5 | 1,631.0 | 1.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,520.0 | 1,430.0 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,070.0 | 7,590.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,950.0 | 8,400.0 | 1.07× faster |
| around.decimals | 1,024 elements | 4,061.0 | 3,808.5 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,900.0 | 17,700.0 | 1.07× faster |
| log10 | 1,024 elements | 6,458.0 | 6,045.0 | 1.07× faster |
| sinh | 1,024 elements | 10,469.0 | 9,777.0 | 1.07× faster |
| log1p | 1,024 elements | 8,185.0 | 7,642.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| log | 1,024 elements | 6,154.0 | 5,743.0 | 1.07× faster |
| Array method: tolist | 3 elements | 140.4 | 131.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,948.5 | 6,451.0 | 1.08× faster |
| Output reuse: tan | 512 × 3, float64 | 6,760.0 | 6,270.0 | 1.08× faster |
| arctan2 | 1,024 elements | 13,919.0 | 12,892.0 | 1.08× faster |
| divmod | 1,024 elements | 14,563.5 | 13,477.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 8,550.0 | 7,910.0 | 1.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 3,700.0 | 1.08× faster |
| Output reuse: not equal | 512 × 3, float64 | 990.0 | 915.0 | 1.08× faster |
| round.decimals | 1,024 elements | 4,088.0 | 3,774.0 | 1.08× faster |
| greater | 1,024 elements | 717.3 | 661.5 | 1.08× faster |
| sin out | 512 elements | 3,160.0 | 2,910.0 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 251.9 | 230.9 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,500.0 | 9,600.0 | 1.09× faster |
| ptp | 1,024 elements | 3,129.5 | 2,856.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 19,350.0 | 1.10× faster |
| arccos | 1,024 elements | 6,771.1 | 6,138.0 | 1.10× faster |
| Array protocol: len | 3 int64 elements | 63.1 | 57.2 | 1.10× faster |
| logical not | 1,024 elements | 1,221.6 | 1,107.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 19,300.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,530.0 | 75,395.0 | 1.11× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,700.0 | 1.11× faster |
| Output reuse: sin | 512 × 3, float64 | 5,120.0 | 4,620.0 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 9,600.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,123.0 | 80,793.5 | 1.12× faster |
| integer equal | 1,024 elements, int64 | 758.5 | 677.4 | 1.12× faster |
| hypot | 1,024 elements | 5,424.5 | 4,842.1 | 1.12× faster |
| integer divmod | 1,024 elements, int64 | 9,766.5 | 8,703.9 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 341.1 | 303.8 | 1.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,725.0 | 75,400.0 | 1.12× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 870.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 19,350.0 | 1.13× faster |
| tan | 1,024 elements | 6,434.5 | 5,711.1 | 1.13× faster |
| cos | 1,024 elements | 4,347.7 | 3,848.1 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,100.0 | 8,900.0 | 1.13× faster |
| less equal | 1,024 elements | 731.4 | 644.4 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,200.0 | 18,550.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,494.0 | 66,853.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,550.0 | 18,800.0 | 1.15× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 850.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: power | 512 × 3, float64 | 28,760.0 | 24,885.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,950.0 | 8,600.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 786.5 | 675.2 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,556.0 | 14,947.0 | 1.17× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,800.0 | 17,700.0 | 1.18× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,480.0 | 4,650.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,626.0 | 59,074.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| left shift | 1,024 elements | 1,619.4 | 1,370.0 | 1.18× faster |
| integer greater | 1,024 elements, int64 | 803.0 | 674.9 | 1.19× faster |
| Output reuse: greater | 512 × 3, float64 | 990.0 | 830.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,123.5 | 46,971.5 | 1.19× faster |
| sin | 1,024 elements | 4,294.7 | 3,588.5 | 1.20× faster |
| right shift | 1,024 elements | 2,027.2 | 1,692.5 | 1.20× faster |
| floor divide | 1,024 elements | 15,005.0 | 12,522.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,125.0 | 20,025.0 | 1.20× faster |
| integer greater equal | 1,024 elements, int64 | 814.1 | 675.2 | 1.21× faster |
| greater equal | 1,024 elements | 699.7 | 580.1 | 1.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,800.0 | 18,900.0 | 1.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 18,400.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,650.0 | 18,600.0 | 1.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 18,300.0 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 815.0 | 668.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,110.0 | 6,630.0 | 1.22× faster |
| amax | 1,024 elements | 1,638.8 | 1,335.2 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,500.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,950.0 | 7,250.0 | 1.23× faster |
| arctan | 1,024 elements | 7,410.0 | 5,989.5 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,800.0 | 11,955.0 | 1.24× faster |
| interp | 1,024 elements | 8,037.0 | 6,492.0 | 1.24× faster |
| sign | 1,024 elements | 1,590.0 | 1,284.2 | 1.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 5,000.0 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,865.0 | 11,950.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 252.0 | 202.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 169.5 | 1.24× faster |
| amin | 1,024 elements | 1,623.1 | 1,303.1 | 1.25× faster |
| isinf | 1,024 elements | 1,041.0 | 833.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 4,000.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,650.0 | 17,300.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,500.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 660.0 | 1.26× faster |
| operator.divmod | 1,024 elements | 10,444.0 | 8,295.9 | 1.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 770.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,050.0 | 17,500.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,600.0 | 1.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,340.0 | 2,640.0 | 1.27× faster |
| Array method: transpose | 3 elements | 254.0 | 200.0 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 5,500.0 | 1.27× faster |
| operator.left shift | 1,024 elements | 2,231.4 | 1,750.7 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,200.0 | 7,200.0 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,800.0 | 19,400.0 | 1.28× faster |
| integer less | 1,024 elements, int64 | 800.9 | 625.6 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,400.0 | 8,100.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,800.0 | 8,400.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,910.0 | 2,260.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 3,800.0 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 850.0 | 657.8 | 1.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 7,500.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,700.0 | 1.30× faster |
| random.uniform | 1,024 elements | 9,354.5 | 7,199.5 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 4,750.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 865.3 | 661.2 | 1.31× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,100.0 | 5,400.0 | 1.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,460.0 | 1,110.0 | 1.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,800.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 3,800.0 | 1.32× faster |
| clip | 1,024 elements | 2,849.5 | 2,162.4 | 1.32× faster |
| bincount | 1,024 elements | 1,581.0 | 1,199.5 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 866.8 | 657.6 | 1.32× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,470.0 | 1,870.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,400.0 | 17,700.0 | 1.32× faster |
| squeeze | 1 × 3 | 423.0 | 317.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,500.0 | 4,875.0 | 1.33× faster |
| operator.right shift | 1,024 elements | 2,353.2 | 1,763.0 | 1.33× faster |
| integer operator.greater equal | 1,024 elements, int64 | 900.4 | 674.3 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,050.0 | 18,700.0 | 1.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,125.0 | 21,655.0 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,600.0 | 16,800.0 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 3,700.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.5 | 126.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,600.0 | 16,700.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,000.0 | 8,100.0 | 1.36× faster |
| integer operator.greater | 1,024 elements, int64 | 894.7 | 657.7 | 1.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,565.0 | 1,150.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,400.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,900.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,800.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,780.0 | 4,930.0 | 1.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 730.0 | 530.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,400.0 | 6,800.0 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 3,400.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 917.4 | 660.2 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,350.0 | 13,100.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 4,600.0 | 1.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| float64 | scalar 1,024 | 128.0 | 91.0 | 1.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,500.0 | 4,600.0 | 1.41× faster |
| float64 | scalar 3 | 128.0 | 90.5 | 1.41× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,900.0 | 2,050.0 | 1.41× faster |
| Array method: reshape | 1,024 elements | 223.0 | 156.4 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 674.1 | 471.8 | 1.43× faster |
| iterable | 1,024 elements | 139.5 | 97.5 | 1.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 3,350.0 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 12,700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,500.0 | 14,200.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,600.0 | 1.44× faster |
| iterable | 3 elements | 139.5 | 96.5 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,700.0 | 7,400.0 | 1.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 1,980.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,250.0 | 5,000.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,630.0 | 1,120.0 | 1.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,320.0 | 4,340.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,500.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,500.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,500.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,600.0 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 410.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,800.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,900.0 | 12,200.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 3,100.0 | 1.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,720.0 | 16,825.0 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 780.0 | 530.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 3,800.0 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 520.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,700.0 | 1.48× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,450.0 | 3,000.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| count nonzero | 1,024 elements | 1,131.5 | 762.0 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,750.0 | 1.49× faster |
| signbit | 1,024 elements | 1,019.5 | 682.0 | 1.49× faster |
| pow | 3 elements | 493.7 | 329.5 | 1.50× faster |
| random.randint | 1,024 elements | 11,853.5 | 7,911.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 13,450.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,700.0 | 15,100.0 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 800.4 | 531.3 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,219.3 | 5,454.8 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 545.0 | 360.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,500.0 | 1.51× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,530.0 | 1,010.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,400.0 | 2,900.0 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,290.0 | 850.0 | 1.52× faster |
| flip | 1,024 elements | 530.0 | 348.0 | 1.52× faster |
| power | 3 elements | 490.2 | 321.6 | 1.52× faster |
| bitwise and | 1,024 elements | 1,043.0 | 683.2 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,030.0 | 1,980.0 | 1.53× faster |
| copysign | 1,024 elements | 2,753.0 | 1,798.0 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 1,225.0 | 800.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,700.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| fromiter | 1,024 elements | 18,118.0 | 11,799.5 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,600.0 | 13,400.0 | 1.54× faster |
| integer operator.negative | 1,024 elements, int64 | 705.0 | 458.2 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,700.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,800.0 | 14,100.0 | 1.55× faster |
| integer minimum | 1,024 elements, int64 | 837.3 | 540.4 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 9,190.0 | 5,920.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,300.0 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,265.0 | 810.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 3,200.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,245.0 | 3,965.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,800.0 | 1.58× faster |
| atleast 1d | 3 elements | 316.0 | 200.0 | 1.58× faster |
| Array method: ravel | 3 elements | 153.0 | 96.8 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 3,100.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 315.5 | 199.5 | 1.58× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,570.0 | 990.0 | 1.59× faster |
| random.seed | seed value | 1,465.0 | 923.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,700.0 | 1.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,340.0 | 840.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 449.9 | 280.7 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,800.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| trunc | 3 elements | 470.0 | 292.0 | 1.61× faster |
| bitwise xor | 1,024 elements | 1,084.2 | 671.2 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,500.0 | 16,400.0 | 1.62× faster |
| Array method: prod | 1,024 elements | 1,844.5 | 1,141.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 3,000.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 152.7 | 94.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| arange | 1,024 elements | 805.9 | 496.4 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,450.0 | 13,800.0 | 1.63× faster |
| Array method: reshape | 3 elements | 223.3 | 137.2 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 3,500.0 | 1.63× faster |
| remainder | 3 elements | 467.4 | 286.5 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,240.0 | 760.0 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,500.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 3,200.0 | 1.64× faster |
| Output reuse: degrees | 8 × 3, float64 | 435.0 | 265.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,165.9 | 2,526.6 | 1.65× faster |
| add | 3 elements | 427.5 | 259.2 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| subtract | 3 elements | 430.4 | 260.1 | 1.65× faster |
| multiply | 3 elements | 426.4 | 257.1 | 1.66× faster |
| frombuffer.writable | 3 elements | 259.0 | 156.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 15,700.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,750.0 | 15,450.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 3,000.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,850.0 | 16,100.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,700.0 | 17,200.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,950.0 | 15,550.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,900.0 | 14,900.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,150.0 | 15,600.0 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 259.0 | 154.5 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.0 | 14,000.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 3,300.0 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,050.0 | 17,250.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 3,500.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,100.0 | 12,500.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 1,073.2 | 632.3 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,050.0 | 4,700.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,650.0 | 5,050.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,450.0 | 12,450.0 | 1.72× faster |
| nvarray | 3 elements | 193.6 | 112.0 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,850.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,050.0 | 11,000.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| operator.floordiv | 1,024 elements | 10,432.4 | 6,018.6 | 1.73× faster |
| empty | 3 elements | 189.8 | 109.4 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,750.0 | 11,950.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,986.2 | 1,718.4 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 1,570.0 | 900.0 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,550.0 | 2,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| var | 1,024 elements | 11,324.0 | 6,457.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,700.0 | 1.75× faster |
| linalg.norm | 1,024 elements | 1,546.0 | 879.9 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,600.0 | 14,000.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,550.0 | 13,400.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| frombuffer | 3 elements | 272.0 | 154.5 | 1.76× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 1,010.0 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,205.0 | 15,430.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,800.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.0 | 12,800.0 | 1.77× faster |
| array equal | 1,024 elements | 2,243.0 | 1,269.0 | 1.77× faster |
| subtract | 1,024 elements | 778.4 | 440.2 | 1.77× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,930.0 | 2,785.0 | 1.77× faster |
| ascontiguousarray | 1,024 elements | 174.5 | 98.5 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 440.0 | 1.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,042.6 | 588.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,030.0 | 580.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 900.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,500.0 | 11,500.0 | 1.78× faster |
| add | 1,024 elements | 794.0 | 445.2 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,094.5 | 612.7 | 1.79× faster |
| diagonal | 32 × 32 | 813.0 | 455.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 6,150.0 | 1.79× faster |
| multiply | 1,024 elements | 795.8 | 444.9 | 1.79× faster |
| diagonal | 1 × 3 | 813.0 | 454.5 | 1.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,650.0 | 14,895.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,676.1 | 1,492.1 | 1.79× faster |
| copysign | 3 elements | 444.0 | 247.5 | 1.79× faster |
| operator.xor | 1,024 elements | 1,355.5 | 755.5 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,420.0 | 15,260.0 | 1.80× faster |
| negative | 1,024 elements | 710.8 | 395.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,350.0 | 2,400.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| arctan | 3 elements | 457.0 | 251.5 | 1.82× faster |
| zeros | 1,024 elements | 370.7 | 203.6 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 450.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,650.0 | 2,000.0 | 1.83× faster |
| mod | 3 elements | 469.8 | 257.4 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,704.8 | 1,481.6 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,450.0 | 1.83× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,750.0 | 2,600.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,500.0 | 1.83× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,225.0 | 2,310.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,355.0 | 7,300.0 | 1.83× faster |
| Arguments: take clip | 8 × 3, float64 | 1,190.0 | 650.0 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 2,400.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,500.0 | 1.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 430.0 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,299.8 | 707.2 | 1.84× faster |
| where(condition): 1d | 8 elements | 460.0 | 250.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 2,500.0 | 1.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,160.0 | 630.0 | 1.84× faster |
| true divide | 3 elements | 417.3 | 225.6 | 1.85× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 670.0 | 1.85× faster |
| divide | 3 elements | 415.6 | 224.2 | 1.85× faster |
| absolute | 1,024 elements | 733.7 | 395.3 | 1.86× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,450.0 | 1,320.0 | 1.86× faster |
| floor divide | 3 elements | 467.3 | 251.4 | 1.86× faster |
| Output reuse: stack | 512 × 3, float64 | 7,500.0 | 4,030.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| unique | 1,024 elements | 14,895.5 | 7,980.7 | 1.87× faster |
| fabs | 3 elements | 445.5 | 238.5 | 1.87× faster |
| empty like | 3 elements | 350.5 | 187.5 | 1.87× faster |
| abs | 1,024 elements | 743.2 | 396.9 | 1.87× faster |
| ndim | 3 elements | 231.5 | 123.5 | 1.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,545.0 | 15,225.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,450.0 | 12,500.0 | 1.88× faster |
| fromiter | 3 elements | 650.5 | 346.5 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 3,811.1 | 2,029.4 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,188.8 | 1,161.4 | 1.88× faster |
| interp.periodic | 1,024 elements | 50,222.0 | 26,607.0 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 2,211.7 | 1,171.5 | 1.89× faster |
| fmin.different | 3 elements | 438.0 | 232.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| fmax | 3 elements | 478.0 | 253.0 | 1.89× faster |
| fmin | 3 elements | 480.0 | 254.0 | 1.89× faster |
| normalize | 1,024 elements | 3,196.1 | 1,690.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,298.2 | 3,854.6 | 1.89× faster |
| 3D vector addition | pre-existing rows | 450.9 | 237.8 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,000.0 | 1.90× faster |
| size | 1,024 elements | 273.0 | 143.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,100.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| sin out | 8 elements | 440.0 | 230.0 | 1.91× faster |
| var | 3 elements | 9,310.0 | 4,852.5 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 477.8 | 249.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,650.0 | 1,900.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 1,900.0 | 1.92× faster |
| square | 3 elements | 454.5 | 236.5 | 1.92× faster |
| sinh | 3 elements | 468.5 | 243.5 | 1.92× faster |
| frombuffer | 1,024 elements | 295.5 | 153.5 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,800.0 | 1.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,915.0 | 2,010.0 | 1.95× faster |
| arcsinh | 3 elements | 496.0 | 254.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,800.0 | 920.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 490.0 | 1.96× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,585.0 | 6,910.0 | 1.97× faster |
| concatenate | 3 elements | 834.0 | 424.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,100.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,800.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 770.0 | 390.0 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 465.1 | 235.4 | 1.98× faster |
| mod | 1,024 elements | 14,609.0 | 7,385.1 | 1.98× faster |
| isscalar | 3 elements | 663.0 | 335.0 | 1.98× faster |
| remainder | 1,024 elements | 15,058.0 | 7,587.1 | 1.98× faster |
| isscalar | 1,024 elements | 664.5 | 334.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 1,000.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 680.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| atleast 2d | 3 elements | 582.0 | 291.0 | 2.00× faster |
| atleast 2d | 1,024 elements | 580.0 | 290.0 | 2.00× faster |
| nvarray | 1,024 elements | 338.7 | 168.6 | 2.01× faster |
| empty | 1,024 elements | 239.1 | 118.9 | 2.01× faster |
| expm1 | 3 elements | 457.5 | 227.5 | 2.01× faster |
| array | 3 elements | 380.2 | 188.6 | 2.02× faster |
| transpose | 16 × 64 | 577.5 | 286.0 | 2.02× faster |
| exp | 3 elements | 452.5 | 224.0 | 2.02× faster |
| Output reuse: isnan | 8 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 400.0 | 2.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,200.0 | 1,580.0 | 2.03× faster |
| zeros | 3 elements | 244.1 | 120.4 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D vector addition | pre-existing rows | 485.5 | 238.9 | 2.03× faster |
| flip | 3 elements | 619.5 | 304.5 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 482.3 | 236.7 | 2.04× faster |
| 3D vector subtraction | pre-existing rows | 491.0 | 240.4 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,050.0 | 1,000.0 | 2.05× faster |
| count nonzero | 3 elements | 334.0 | 162.5 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| cumprod | 1,024 elements | 6,440.4 | 3,127.8 | 2.06× faster |
| log1p | 3 elements | 462.5 | 224.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,775.0 | 2,800.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| array equiv | 1,024 elements | 2,794.5 | 1,350.5 | 2.07× faster |
| arcsin | 3 elements | 461.0 | 222.5 | 2.07× faster |
| rad2deg | 3 elements | 388.3 | 186.6 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,250.0 | 600.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 9,100.0 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| log2 | 3 elements | 465.5 | 221.5 | 2.10× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 280.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,350.0 | 9,650.0 | 2.11× faster |
| bitwise or | 1,024 elements | 1,176.8 | 557.6 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 6,239.3 | 2,955.8 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| prod | 1,024 elements | 2,745.0 | 1,299.5 | 2.11× faster |
| Array method: flatten | 3 elements | 287.2 | 135.5 | 2.12× faster |
| degrees | 3 elements | 388.0 | 183.0 | 2.12× faster |
| Array method: copy | 3 elements | 285.3 | 134.5 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,990.0 | 2,350.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| bincount | 3 elements | 447.5 | 210.5 | 2.13× faster |
| radians | 3 elements | 388.8 | 182.5 | 2.13× faster |
| deg2rad | 3 elements | 390.1 | 182.3 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 447.8 | 208.7 | 2.15× faster |
| log | 3 elements | 458.5 | 213.5 | 2.15× faster |
| less | 3 elements | 455.8 | 212.0 | 2.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| log10 | 3 elements | 462.5 | 215.0 | 2.15× faster |
| bitwise not | 1,024 elements | 1,044.6 | 485.5 | 2.15× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 840.0 | 390.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,450.0 | 8,100.0 | 2.15× faster |
| square | 1,024 elements | 851.0 | 395.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,550.0 | 3,500.0 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 3,700.0 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,125.0 | 520.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,500.0 | 3,000.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 240.0 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,460.0 | 2,520.0 | 2.17× faster |
| rint | 3 elements | 418.5 | 193.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 2,950.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| bitwise invert | 1,024 elements | 1,059.9 | 485.8 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 1,200.0 | 550.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 1,158.0 | 530.7 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,615.0 | 740.0 | 2.18× faster |
| invert | 1,024 elements | 1,059.3 | 484.8 | 2.19× faster |
| integer mod | 3 elements, int64 | 445.8 | 203.7 | 2.19× faster |
| matmul | 1,024 elements | 1,069.3 | 488.4 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 340.0 | 2.21× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| nanmax | 1,024 elements, finite/NaN | 3,251.0 | 1,469.5 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 452.0 | 204.2 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 2,100.0 | 2.21× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,635.0 | 10,670.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,400.0 | 8,300.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| integer less equal | 3 elements, int64 | 415.8 | 187.3 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,000.0 | 2,700.0 | 2.22× faster |
| nanmin | 1,024 elements, finite/NaN | 3,218.0 | 1,447.5 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,940.0 | 2,215.0 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| dot | 1,024 elements | 829.7 | 368.7 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,350.0 | 11,250.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,500.0 | 12,200.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,650.0 | 2,500.0 | 2.26× faster |
| logical or | 3 elements | 501.6 | 221.8 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 190.0 | 2.26× faster |
| arctan2 | 3 elements | 464.3 | 205.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,350.0 | 2,800.0 | 2.27× faster |
| integer less | 3 elements, int64 | 427.4 | 188.1 | 2.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 330.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| array split | 1,024 elements | 7,256.0 | 3,178.5 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| integer not equal | 3 elements, int64 | 429.2 | 187.7 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,900.0 | 12,200.0 | 2.29× faster |
| signbit | 3 elements | 462.5 | 202.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,050.0 | 12,200.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 424.8 | 184.5 | 2.30× faster |
| right shift | 3 elements | 425.3 | 184.7 | 2.30× faster |
| integer greater | 3 elements, int64 | 429.7 | 185.9 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.power | 1,024 elements, int64 | 2,851.7 | 1,232.5 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,238.3 | 534.7 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 431.1 | 186.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,450.0 | 11,400.0 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,312.7 | 564.8 | 2.32× faster |
| isinf | 3 elements | 464.0 | 199.5 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,200.0 | 12,550.0 | 2.33× faster |
| integer equal | 3 elements, int64 | 432.3 | 185.4 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,350.0 | 11,300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,680.0 | 720.0 | 2.33× faster |
| integer power | 3 elements, int64 | 427.3 | 182.8 | 2.34× faster |
| where(condition): 2d | 512 × 2 | 7,045.0 | 3,010.0 | 2.34× faster |
| where(condition): 1d | 512 elements | 2,135.0 | 910.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,650.0 | 12,200.0 | 2.35× faster |
| not equal | 3 elements | 447.6 | 190.5 | 2.35× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 400.0 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 472.3 | 200.9 | 2.35× faster |
| left shift | 3 elements | 425.5 | 180.9 | 2.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,200.0 | 510.0 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| isfinite | 3 elements | 461.5 | 195.5 | 2.36× faster |
| operator.matmul | 1,024 elements | 995.0 | 421.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 1,092.8 | 461.6 | 2.37× faster |
| isnan | 3 elements | 463.0 | 195.5 | 2.37× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| concatenate | 1,024 elements | 1,550.0 | 653.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| greater equal | 3 elements | 443.6 | 186.6 | 2.38× faster |
| logical xor | 3 elements | 519.1 | 218.2 | 2.38× faster |
| around.decimals | 3 elements | 2,604.0 | 1,093.0 | 2.38× faster |
| bitwise xor | 3 elements | 425.3 | 178.5 | 2.38× faster |
| bitwise and | 3 elements | 423.9 | 177.7 | 2.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer add | 3 elements, int64 | 428.9 | 179.4 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 750.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 750.0 | 2.40× faster |
| integer subtract | 3 elements, int64 | 423.0 | 175.9 | 2.40× faster |
| bitwise or | 3 elements | 433.6 | 180.3 | 2.40× faster |
| equal | 3 elements | 445.4 | 185.2 | 2.40× faster |
| integer multiply | 3 elements, int64 | 427.5 | 177.5 | 2.41× faster |
| logical and | 3 elements | 458.3 | 189.9 | 2.41× faster |
| minimum | 3 elements | 440.6 | 182.3 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 700.0 | 2.43× faster |
| column stack | 1,024 elements | 3,676.0 | 1,512.0 | 2.43× faster |
| Array method: astype | 1,024 elements | 1,093.8 | 449.7 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,600.0 | 2.44× faster |
| hypot | 3 elements | 431.9 | 177.1 | 2.44× faster |
| ceil | 3 elements | 400.8 | 164.2 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 900.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D vector component-wise division | pre-existing rows | 481.3 | 196.8 | 2.45× faster |
| less equal | 3 elements | 470.5 | 192.1 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,550.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 406.0 | 165.5 | 2.45× faster |
| split | 1,024 elements | 8,327.5 | 3,387.0 | 2.46× faster |
| greater | 3 elements | 458.1 | 186.1 | 2.46× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,035.0 | 420.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| round.decimals | 3 elements | 2,716.0 | 1,100.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,800.0 | 2.47× faster |
| ndim | 1,024 elements | 350.5 | 141.5 | 2.48× faster |
| Output reuse: clip | 8 × 3, float64 | 2,180.0 | 880.0 | 2.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,265.0 | 1,720.0 | 2.48× faster |
| squared distance | 1,024 elements | 1,933.5 | 776.1 | 2.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| floor | 3 elements | 402.3 | 160.7 | 2.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,510.0 | 600.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,900.0 | 2.52× faster |
| arange | 3 elements | 453.2 | 179.4 | 2.53× faster |
| inner | 1,024 elements | 1,038.0 | 409.5 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| array split | 3 elements | 6,587.5 | 2,573.5 | 2.56× faster |
| squared length | 1,024 elements | 924.9 | 361.2 | 2.56× faster |
| integer operator.remainder | 3 elements, int64 | 521.2 | 203.5 | 2.56× faster |
| Output reuse: round | 8 × 3, float64 | 1,130.0 | 440.0 | 2.57× faster |
| linspace: dtype=int64 | 512 samples | 8,240.0 | 3,205.0 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,150.0 | 5,100.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 850.0 | 2.59× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,000.0 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| Array method: astype | 3 elements | 407.6 | 156.7 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,150.0 | 2.60× faster |
| operator.divmod | 3 elements | 1,281.6 | 491.9 | 2.61× faster |
| integer operator.power | 3 elements, int64 | 568.6 | 218.1 | 2.61× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 440.0 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,100.0 | 2.62× faster |
| shape | 1,024 elements | 257.0 | 98.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer divmod | 3 elements, int64 | 1,132.0 | 431.0 | 2.63× faster |
| interp | 3 elements | 1,069.0 | 406.5 | 2.63× faster |
| nonzero | 3 elements | 646.0 | 245.5 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| operator.floordiv | 3 elements | 562.4 | 213.3 | 2.64× faster |
| linspace: dtype=float64 | 512 samples | 6,305.0 | 2,390.0 | 2.64× faster |
| split | 3 elements | 7,324.0 | 2,775.0 | 2.64× faster |
| maximum | 3 elements | 475.3 | 179.9 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| tan | 3 elements | 398.2 | 150.3 | 2.65× faster |
| shape | 3 elements | 257.0 | 97.0 | 2.65× faster |
| Array method: flatten | 1,024 elements | 539.6 | 203.2 | 2.66× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,960.0 | 1,490.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,000.0 | 3,000.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| Array method: copy | 1,024 elements | 540.7 | 202.5 | 2.67× faster |
| isneginf | 1,024 elements | 2,795.0 | 1,045.5 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.multiply | 3 elements, int64 | 547.1 | 203.5 | 2.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,350.0 | 11,620.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,100.0 | 3,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| empty like | 1,024 elements | 525.5 | 193.5 | 2.72× faster |
| arccos | 3 elements | 408.9 | 150.5 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| invert | 3 elements | 394.8 | 144.2 | 2.74× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 448.0 | 163.5 | 2.74× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,804.0 | 11,948.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 393.0 | 143.0 | 2.75× faster |
| reshape | 3 elements | 1,263.5 | 459.5 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| sin | 3 elements | 396.5 | 144.1 | 2.75× faster |
| unravel index | 3 elements | 900.0 | 327.0 | 2.75× faster |
| result type | 1,024 elements | 219.4 | 79.6 | 2.76× faster |
| interp.unordered | 1,024 elements | 38,521.5 | 13,935.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| positive | 3 elements | 397.4 | 143.7 | 2.77× faster |
| result type | 3 elements | 221.5 | 80.0 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 650.0 | 2.77× faster |
| cos | 3 elements | 398.2 | 143.7 | 2.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,180.0 | 425.0 | 2.78× faster |
| integer negative | 3 elements, int64 | 399.8 | 143.8 | 2.78× faster |
| Array protocol: iter | 1,024 int64 elements | 33,230.0 | 11,940.0 | 2.78× faster |
| integer operator.bitwise and | 3 elements, int64 | 521.2 | 187.1 | 2.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| integer operator.greater equal | 3 elements, int64 | 484.2 | 173.6 | 2.79× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| bitwise not | 3 elements | 396.8 | 141.9 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| logical not | 3 elements | 398.5 | 142.3 | 2.80× faster |
| integer absolute | 3 elements, int64 | 395.8 | 141.1 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| integer minimum | 3 elements, int64 | 437.7 | 155.3 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,660.0 | 940.0 | 2.83× faster |
| Arguments: interp period | 512 elements | 22,205.0 | 7,845.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 19,000.0 | 6,700.0 | 2.84× faster |
| operator.xor | 3 elements | 509.8 | 179.7 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,600.0 | 2.84× faster |
| integer abs | 3 elements, int64 | 393.1 | 138.2 | 2.84× faster |
| bitwise invert | 3 elements | 413.1 | 145.1 | 2.85× faster |
| integer add | 1,024 elements, int64 | 1,090.7 | 382.7 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,150.0 | 6,350.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,430.6 | 500.1 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 481.3 | 168.2 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| nonzero | 1,024 elements | 4,883.0 | 1,698.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 519.4 | 179.9 | 2.89× faster |
| integer maximum | 3 elements, int64 | 437.3 | 151.4 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 18,200.0 | 6,300.0 | 2.89× faster |
| copy | 3 elements | 943.5 | 326.5 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 485.5 | 168.0 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,900.0 | 4,800.0 | 2.90× faster |
| operator.left shift | 3 elements | 566.6 | 195.5 | 2.90× faster |
| operator.right shift | 3 elements | 534.2 | 184.3 | 2.90× faster |
| integer subtract | 1,024 elements, int64 | 1,107.1 | 381.4 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,475.0 | 850.0 | 2.91× faster |
| integer operator.not equal | 3 elements, int64 | 485.9 | 166.7 | 2.91× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,950.0 | 6,500.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 483.0 | 165.5 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 490.4 | 167.9 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 650.0 | 2.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| bool | scalar 1,024 | 279.5 | 95.5 | 2.93× faster |
| array equal | 3 elements | 1,576.0 | 537.0 | 2.93× faster |
| sign | 3 elements | 423.4 | 144.2 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,530.0 | 4,860.0 | 2.99× faster |
| integer operator.positive | 3 elements, int64 | 428.9 | 143.1 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 380.0 | 3.00× faster |
| bool | scalar 3 | 278.0 | 92.5 | 3.01× faster |
| sqrt | 3 elements | 388.5 | 129.0 | 3.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 690.0 | 3.01× faster |
| Output reuse: amax | 512 × 3, float64 | 16,470.0 | 5,460.0 | 3.02× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| absolute | 3 elements | 408.0 | 134.0 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| integer operator.add | 3 elements, int64 | 489.4 | 159.8 | 3.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| flatnonzero | 1,024 elements | 5,425.5 | 1,768.5 | 3.07× faster |
| abs | 3 elements | 412.7 | 134.5 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 4,200.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 4,100.0 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,100.0 | 3.07× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,030.0 | 660.0 | 3.08× faster |
| Output reuse: amin | 512 × 3, float64 | 16,490.0 | 5,360.0 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 600.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,400.0 | 3.08× faster |
| indices | 32 × 32 | 4,031.0 | 1,303.0 | 3.09× faster |
| take | 1,024 elements | 4,467.0 | 1,443.0 | 3.10× faster |
| moveaxis | 1 × 3 | 2,787.0 | 899.5 | 3.10× faster |
| integer operator.subtract | 3 elements, int64 | 526.8 | 169.9 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,575.0 | 3,080.0 | 3.11× faster |
| integer operator.add | 1,024 elements, int64 | 1,175.6 | 378.0 | 3.11× faster |
| diag | 3 elements | 1,259.0 | 402.0 | 3.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 902.6 | 287.9 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D vector absolute value | pre-existing rows | 415.8 | 132.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| where | 1,024 elements | 2,260.5 | 717.0 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,050.0 | 650.0 | 3.15× faster |
| Array protocol: contains | 1,024 int64 elements | 2,979.5 | 941.2 | 3.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector absolute value | pre-existing rows | 417.9 | 131.4 | 3.18× faster |
| Arguments: index range | 512 × 3, float64 | 30,675.0 | 9,640.0 | 3.18× faster |
| negative | 3 elements | 423.0 | 132.8 | 3.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,105.0 | 2,230.0 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,750.0 | 4,300.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,040.0 | 325.0 | 3.20× faster |
| Array method: prod | 3 elements | 709.0 | 221.5 | 3.20× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,060.0 | 330.0 | 3.21× faster |
| Output reuse: positive | 512 × 3, float64 | 965.0 | 300.0 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,550.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 4,300.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,500.0 | 3.23× faster |
| frombuffer.offset | 3 elements | 571.5 | 176.5 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,300.0 | 4,100.0 | 3.24× faster |
| integer operator.negative | 3 elements, int64 | 430.2 | 132.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,950.0 | 600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,050.0 | 3,700.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.0 | 4,200.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,480.0 | 760.0 | 3.26× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,070.0 | 940.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 578.0 | 176.5 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,510.0 | 765.0 | 3.28× faster |
| unique: return counts | 512 elements | 14,615.0 | 4,450.0 | 3.28× faster |
| size | 3 elements | 473.0 | 144.0 | 3.28× faster |
| Array method: all | 1,024 elements | 2,507.7 | 760.8 | 3.30× faster |
| broadcast arrays | 1,024 elements | 1,413.5 | 427.0 | 3.31× faster |
| copy | 1,024 elements | 1,020.0 | 308.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| integer operator.invert | 3 elements, int64 | 424.7 | 128.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,600.0 | 4,400.0 | 3.32× faster |
| sort | 3 elements, non-monotonic | 982.0 | 295.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,150.0 | 4,550.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,000.0 | 4,500.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 600.0 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| eye | 32 × 32 | 1,719.0 | 515.5 | 3.33× faster |
| 3D vector unary plus | pre-existing rows | 427.5 | 128.2 | 3.33× faster |
| isclose | 1,024 elements | 18,759.5 | 5,612.5 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 2,275.0 | 680.0 | 3.35× faster |
| isposinf | 1,024 elements | 3,379.0 | 1,007.0 | 3.36× faster |
| 2D vector unary plus | pre-existing rows | 429.8 | 128.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,150.0 | 3,600.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 210.0 | 3.38× faster |
| random.rand | 3 elements | 667.5 | 197.0 | 3.39× faster |
| linspace: retstep=True | 512 samples | 6,035.0 | 1,780.0 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,800.0 | 2,300.0 | 3.39× faster |
| reshape | 1,024 elements | 1,255.5 | 370.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| diag | 32 elements | 1,764.5 | 516.5 | 3.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.0 | 660.0 | 3.42× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,780.0 | 1,100.0 | 3.44× faster |
| array equiv | 3 elements | 2,080.5 | 603.5 | 3.45× faster |
| broadcast arrays | 3 elements | 1,472.5 | 427.0 | 3.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,690.0 | 780.0 | 3.45× faster |
| Array method: min | 3 elements | 691.2 | 200.3 | 3.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,625.0 | 760.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,900.0 | 3.46× faster |
| column stack | 3 elements | 2,298.0 | 662.5 | 3.47× faster |
| Array method: sum | 1,024 elements | 979.9 | 282.4 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,500.0 | 3.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| diff | 3 elements | 2,120.0 | 608.5 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,500.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,400.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| distance | 1,024 elements | 2,780.1 | 792.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 2,605.0 | 740.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,200.0 | 4,600.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,200.0 | 4,600.0 | 3.52× faster |
| full | 3 elements | 1,088.0 | 308.0 | 3.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.0 | 1,400.0 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,150.0 | 4,000.0 | 3.54× faster |
| cumsum | 1,024 elements | 4,927.5 | 1,390.0 | 3.54× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 3,800.0 | 3.55× faster |
| 2D vector addition | existing row, tuple as right operand | 764.5 | 214.2 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| moveaxis | 16 × 64 | 2,854.0 | 797.5 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,750.0 | 4,400.0 | 3.58× faster |
| linspace: endpoint=False | 512 samples | 5,245.0 | 1,465.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 510.0 | 3.59× faster |
| diff | 1,024 elements | 2,962.0 | 825.0 | 3.59× faster |
| vstack | 3 elements | 2,500.5 | 696.0 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.0 | 1,600.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 937.7 | 260.9 | 3.59× faster |
| Array method: max | 3 elements | 719.4 | 199.1 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,255.0 | 2,005.0 | 3.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,545.0 | 1,255.0 | 3.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 833.0 | 229.8 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,600.0 | 3.62× faster |
| vstack | 1,024 elements | 3,580.5 | 987.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 978.5 | 269.7 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,710.0 | 1,020.0 | 3.64× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,350.0 | 2,020.0 | 3.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 700.0 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,400.0 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 976.2 | 267.6 | 3.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,740.0 | 750.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 983.6 | 269.2 | 3.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,650.0 | 1,270.0 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| int64 | scalar 1,024 | 308.0 | 84.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 949.8 | 258.7 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 977.3 | 265.9 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 988.5 | 268.9 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 764.7 | 206.8 | 3.70× faster |
| int64 | scalar 3 | 307.5 | 83.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 988.4 | 266.3 | 3.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,960.0 | 3,490.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| transpose | 1 × 3 | 650.5 | 175.0 | 3.72× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 640.0 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 993.6 | 266.9 | 3.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,381.0 | 370.6 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D vector negation | pre-existing rows | 442.7 | 118.5 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 988.6 | 264.6 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 3,800.0 | 3.74× faster |
| allclose | 1,024 elements | 21,459.0 | 5,738.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,022.7 | 272.7 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 619.3 | 165.1 | 3.75× faster |
| flatnonzero | 3 elements | 1,228.5 | 327.5 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,021.8 | 272.0 | 3.76× faster |
| 3D vector addition | existing row, tuple as right operand | 810.1 | 215.5 | 3.76× faster |
| Output reuse: sum | 512 × 3, float64 | 7,710.0 | 2,050.0 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 3,800.0 | 3.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 3,800.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| unique: return index | 512 elements | 17,300.0 | 4,590.0 | 3.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,850.0 | 1,020.0 | 3.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 798.2 | 211.0 | 3.78× faster |
| intp | scalar 3 | 323.5 | 85.5 | 3.78× faster |
| integer operator.absolute | 3 elements, int64 | 429.5 | 113.5 | 3.78× faster |
| divmod | 3 elements | 1,187.0 | 313.5 | 3.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 398.0 | 105.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,038.1 | 272.9 | 3.80× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,033.6 | 271.1 | 3.81× faster |
| 3D vector negation | pre-existing rows | 454.2 | 119.0 | 3.82× faster |
| intp | scalar 1,024 | 326.5 | 85.5 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,035.9 | 271.2 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.8 | 272.2 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,600.0 | 3,550.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| eye | 2 × 2 | 1,515.0 | 395.0 | 3.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| stack | 1,024 elements | 3,262.9 | 844.9 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| trace | 32 × 32 | 1,386.0 | 357.5 | 3.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| rollaxis | 1 × 3 | 790.5 | 203.5 | 3.88× faster |
| Arguments: searchsorted right | 8 elements | 1,090.0 | 280.0 | 3.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,580.0 | 1,170.0 | 3.91× faster |
| determinant | 32 × 32 | 10,877.0 | 2,775.5 | 3.92× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,410.0 | 870.0 | 3.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 768.5 | 195.9 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,050.0 | 3,300.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 755.7 | 190.8 | 3.96× faster |
| take | 3 elements | 1,008.5 | 254.5 | 3.96× faster |
| positive | 1,024 elements | 842.9 | 211.0 | 3.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,400.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,180.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,720.0 | 430.0 | 4.00× faster |
| Array method: any | 3 elements | 1,450.0 | 362.0 | 4.01× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,400.0 | 4.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 1,400.0 | 4.04× faster |
| ravel multi index | 3 elements | 1,083.5 | 268.0 | 4.04× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,690.0 | 1,900.0 | 4.05× faster |
| identity | 2 × 2 | 1,760.5 | 434.0 | 4.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.0 | 350.0 | 4.06× faster |
| rollaxis | 16 × 64 | 832.0 | 205.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| linalg.det | 32 × 32 | 11,284.0 | 2,773.8 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 788.5 | 192.6 | 4.09× faster |
| fliplr | 3 elements | 538.5 | 131.5 | 4.10× faster |
| Output reuse: take | 512 × 3, float64 | 6,205.0 | 1,515.0 | 4.10× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,500.0 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,765.0 | 430.0 | 4.10× faster |
| ix  | 1,024 elements | 2,172.3 | 527.8 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,150.0 | 2,950.0 | 4.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,770.0 | 915.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| cross | 1,024 × 3 | 26,947.5 | 6,496.7 | 4.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| identity | 32 × 32 | 2,332.0 | 561.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 1,500.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 816.3 | 195.9 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 815.7 | 195.4 | 4.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| meshgrid | two 32-element vectors | 13,249.5 | 3,164.0 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 824.6 | 196.9 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 6,450.0 | 1,540.0 | 4.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,700.0 | 6,600.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,450.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| trace | 1 × 3 | 1,350.5 | 319.5 | 4.23× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 750.0 | 4.27× faster |
| 2D vector addition | existing row, tuple as left operand | 763.2 | 178.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,540.0 | 1,755.0 | 4.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,430.0 | 1,495.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 799.0 | 185.2 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 420.0 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,390.0 | 320.0 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as right operand | 796.8 | 183.2 | 4.35× faster |
| integer positive | 1,024 elements, int64 | 918.3 | 210.4 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 320.0 | 4.38× faster |
| degrees | 1,024 elements | 2,076.7 | 474.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 815.0 | 186.0 | 4.38× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,455.0 | 1,700.0 | 4.39× faster |
| ix  | 3 elements | 2,224.7 | 507.2 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 495.0 | 4.42× faster |
| rad2deg | 1,024 elements | 2,102.7 | 474.9 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector addition | existing row, tuple as left operand | 808.7 | 181.4 | 4.46× faster |
| stack | 3 elements | 2,833.7 | 635.3 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| vecdot | 3 elements | 820.5 | 183.0 | 4.48× faster |
| full like | 3 elements | 1,199.5 | 267.5 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,240.0 | 490.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| broadcast to | 1,024 elements | 2,595.5 | 563.5 | 4.61× faster |
| broadcast shapes | 3 elements | 1,472.0 | 319.0 | 4.61× faster |
| Arguments: var correction | 512 × 3, float64 | 29,025.0 | 6,285.0 | 4.62× faster |
| broadcast to | 3 elements | 2,630.0 | 569.0 | 4.62× faster |
| outer | 1,024 elements | 18,367.0 | 3,963.0 | 4.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| fliplr | 1,024 elements | 615.0 | 132.5 | 4.64× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,180.0 | 680.0 | 4.68× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,285.0 | 1,770.0 | 4.68× faster |
| Output reuse: std | 512 × 3, float64 | 29,645.0 | 6,325.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| matmul | 3 elements | 911.5 | 193.8 | 4.70× faster |
| broadcast shapes | 1,024 elements | 1,501.0 | 319.0 | 4.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,435.0 | 730.0 | 4.71× faster |
| integer true divide | 3 elements, int64 | 1,021.5 | 216.9 | 4.71× faster |
| integer divide | 3 elements, int64 | 1,029.1 | 218.3 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,240.0 | 6,390.0 | 4.73× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,350.0 | 6,195.0 | 4.74× faster |
| Output reuse: var | 512 × 3, float64 | 28,870.0 | 6,090.0 | 4.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,550.0 | 5,600.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| Output reuse: prod | 512 × 3, float64 | 6,890.0 | 1,450.0 | 4.75× faster |
| interp.unordered | 3 elements | 938.0 | 197.0 | 4.76× faster |
| Array method: mean | 1,024 elements | 2,647.5 | 554.0 | 4.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,585.0 | 540.0 | 4.79× faster |
| Output reuse: radians | 512 × 3, float64 | 2,685.0 | 560.0 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 750.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 250.0 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 944.4 | 196.4 | 4.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,305.0 | 6,090.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| full like | 1,024 elements | 1,554.5 | 322.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| all | 1,024 elements | 3,471.4 | 715.7 | 4.85× faster |
| std | 1,024 elements | 11,817.0 | 2,436.0 | 4.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,760.0 | 2,005.0 | 4.87× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,285.0 | 6,205.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,350.0 | 1,300.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| expand dims | 3 elements | 1,962.5 | 400.0 | 4.91× faster |
| linspace: dtype=bool | 512 samples | 11,860.0 | 2,415.0 | 4.91× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,640.0 | 1,960.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,000.0 | 405.0 | 4.94× faster |
| Arguments: std correction | 512 × 3, float64 | 30,205.0 | 6,075.0 | 4.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,960.0 | 595.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 400.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,155.0 | 2,025.0 | 5.01× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 31,800.0 | 6,300.0 | 5.05× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,550.0 | 700.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,070.0 | 210.0 | 5.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 5,100.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,250.0 | 5.12× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,960.0 | 1,160.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,660.0 | 710.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| searchsorted | 3 elements | 1,043.5 | 200.5 | 5.20× faster |
| repeat | 3 elements | 1,141.0 | 219.0 | 5.21× faster |
| Arguments: unique equal nan | 512 elements | 14,565.0 | 2,795.0 | 5.21× faster |
| where | 3 elements | 978.8 | 187.8 | 5.21× faster |
| expand dims | 1,024 elements | 1,901.0 | 364.5 | 5.22× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 660.0 | 5.24× faster |
| array | 1,024 elements | 36,737.0 | 6,961.1 | 5.28× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,660.0 | 1,450.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| hstack | 1,024 elements | 2,470.2 | 462.9 | 5.34× faster |
| zeros like | 3 elements | 1,248.3 | 233.3 | 5.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,300.0 | 800.0 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 800.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,140.2 | 210.5 | 5.42× faster |
| fabs | 1,024 elements | 2,873.5 | 530.0 | 5.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,925.0 | 1,090.0 | 5.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,365.0 | 800.0 | 5.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,640.0 | 1,950.0 | 5.46× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 820.0 | 5.54× faster |
| integer operator.matmul | 3 elements, int64 | 943.8 | 169.2 | 5.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,720.0 | 485.0 | 5.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| meshgrid | two 3-element vectors | 11,535.5 | 2,034.5 | 5.67× faster |
| argmax | 3 elements | 1,038.0 | 182.5 | 5.69× faster |
| full | 1,024 elements | 1,408.0 | 246.5 | 5.71× faster |
| Array protocol: repr | 1,024 int64 elements | 39,522.5 | 6,878.8 | 5.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| argmin | 3 elements | 1,100.5 | 190.5 | 5.78× faster |
| repeat | 1,024 elements | 7,501.0 | 1,297.5 | 5.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,310.0 | 570.0 | 5.81× faster |
| sum | 1,024 elements | 1,883.5 | 324.1 | 5.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,360.0 | 750.0 | 5.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,390.0 | 750.0 | 5.85× faster |
| Array method: sum | 3 elements | 677.4 | 115.4 | 5.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,590.0 | 270.0 | 5.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,010.0 | 510.0 | 5.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| nansum | 1,024 elements, finite/NaN | 10,976.0 | 1,842.0 | 5.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,320.0 | 220.0 | 6.00× faster |
| 2D vector cross product | pre-existing rows | 501.0 | 83.4 | 6.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,470.0 | 3,240.0 | 6.01× faster |
| Output reuse: mean | 512 × 3, float64 | 10,765.0 | 1,790.0 | 6.01× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,845.0 | 2,130.0 | 6.03× faster |
| Array method: mean | 3 elements | 2,262.5 | 374.0 | 6.05× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,585.0 | 12,355.0 | 6.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,225.0 | 520.0 | 6.20× faster |
| ravel multi index | 1,024 elements | 6,253.0 | 1,007.5 | 6.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,600.0 | 3,130.0 | 6.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,445.0 | 12,175.0 | 6.28× faster |
| zeros like: dtype=float | 8 elements | 1,325.0 | 210.0 | 6.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,010.0 | 790.0 | 6.34× faster |
| deg2rad | 1,024 elements | 2,124.6 | 333.5 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| around | 3 elements | 1,188.0 | 185.0 | 6.42× faster |
| zeros like: dtype=bool | 512 elements | 1,420.0 | 220.0 | 6.45× faster |
| radians | 1,024 elements | 2,135.5 | 330.7 | 6.46× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| argwhere | 1,024 elements | 7,471.9 | 1,153.2 | 6.48× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,595.0 | 400.0 | 6.49× faster |
| operator.matmul | 3 elements | 913.0 | 140.5 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Array method: any | 1,024 elements | 2,520.5 | 387.0 | 6.51× faster |
| argsort | 3 elements, non-monotonic | 1,427.5 | 219.0 | 6.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,350.0 | 4,500.0 | 6.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,185.0 | 10,430.0 | 6.54× faster |
| zeros like: dtype=float | 512 elements | 1,590.0 | 240.0 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,210.0 | 10,565.0 | 6.65× faster |
| prod | 3 elements | 1,446.0 | 217.5 | 6.65× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,855.0 | 730.0 | 6.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,050.0 | 6.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,130.0 | 1,065.0 | 6.69× faster |
| zeros like: dtype=int | 512 elements | 1,540.0 | 230.0 | 6.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,160.0 | 470.0 | 6.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,045.0 | 5,195.0 | 6.75× faster |
| ones | 1,024 elements | 1,296.9 | 192.2 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 330.0 | 6.76× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| Array method: all | 3 elements | 1,330.8 | 194.6 | 6.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,860.0 | 270.0 | 6.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,380.0 | 200.0 | 6.90× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,090.0 | 300.0 | 6.97× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,420.0 | 920.0 | 6.98× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,500.0 | 4,500.0 | 7.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 270.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,950.0 | 700.0 | 7.07× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 4,455.0 | 630.0 | 7.07× faster |
| Arguments: unique options | 512 elements | 34,560.0 | 4,880.0 | 7.08× faster |
| Output reuse: amax | 8 × 3, float64 | 2,340.0 | 330.0 | 7.09× faster |
| inner | 3 elements | 919.5 | 129.0 | 7.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,700.0 | 2,200.0 | 7.14× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,020.0 | 420.0 | 7.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,150.0 | 2,100.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,230.0 | 720.0 | 7.26× faster |
| Output reuse: prod | 8 × 3, float64 | 1,965.0 | 270.0 | 7.28× faster |
| zeros like | 1,024 elements | 1,545.4 | 211.5 | 7.31× faster |
| ones like | 1,024 elements | 1,789.0 | 242.5 | 7.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,850.0 | 250.0 | 7.40× faster |
| Output reuse: sum | 8 × 3, float64 | 2,090.0 | 280.0 | 7.46× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 328,635.0 | 43,545.0 | 7.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,255.0 | 7,580.0 | 7.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,440.0 | 7,560.0 | 7.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,975.0 | 8,010.0 | 7.61× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,585.0 | 990.0 | 7.66× faster |
| round | 3 elements | 1,086.8 | 141.0 | 7.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,475.0 | 7,835.0 | 7.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,630.0 | 470.0 | 7.72× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,460.0 | 7,790.0 | 7.76× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,180.0 | 280.0 | 7.79× faster |
| ones | 3 elements | 942.4 | 120.8 | 7.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,340.0 | 7,850.0 | 7.81× faster |
| mean | 1,024 elements | 3,249.5 | 409.5 | 7.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,473.0 | 2,702.5 | 7.95× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,245.0 | 7,695.0 | 7.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,780.0 | 600.0 | 7.97× faster |
| indices | 2 × 2 | 2,666.5 | 332.5 | 8.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,111.0 | 3,238.5 | 8.06× faster |
| isneginf | 3 elements | 1,571.5 | 194.0 | 8.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,785.0 | 7,335.0 | 8.15× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,640.0 | 690.0 | 8.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,060.0 | 7,585.0 | 8.18× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,710.0 | 7,530.0 | 8.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,755.0 | 7,395.0 | 8.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,120.0 | 7,420.0 | 8.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,010.0 | 7,020.0 | 8.26× faster |
| Arguments: interp period | 8 elements | 11,240.0 | 1,360.0 | 8.26× faster |
| cumsum | 3 elements | 1,715.5 | 206.0 | 8.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,580.0 | 670.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,790.0 | 210.0 | 8.52× faster |
| tile | 1,024 elements | 3,507.5 | 410.0 | 8.55× faster |
| random.uniform | 3 elements | 2,121.5 | 247.5 | 8.57× faster |
| unique: return index | 8 elements | 5,745.0 | 670.0 | 8.57× faster |
| diagflat | 32 elements | 5,204.0 | 602.5 | 8.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,200.0 | 600.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: all | 8 × 3, float64 | 2,170.0 | 250.0 | 8.68× faster |
| linspace | 1,024 elements | 6,454.2 | 735.9 | 8.77× faster |
| clip | 3 elements | 2,088.4 | 237.8 | 8.78× faster |
| dot | 3 elements | 727.3 | 82.6 | 8.81× faster |
| hstack | 3 elements | 1,745.9 | 197.9 | 8.82× faster |
| outer | 3 elements | 2,379.5 | 269.0 | 8.85× faster |
| ones like | 3 elements | 1,726.0 | 195.0 | 8.85× faster |
| 3D vector dot product | pre-existing rows | 731.1 | 82.3 | 8.88× faster |
| 2D vector dot product | pre-existing rows | 732.4 | 81.4 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,720.0 | 635.0 | 9.01× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,985.0 | 6,315.0 | 9.02× faster |
| linspace: dtype=int64 | 8 samples | 6,815.0 | 755.0 | 9.03× faster |
| ptp | 3 elements | 2,614.0 | 289.5 | 9.03× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,640.0 | 620.0 | 9.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,835.0 | 200.0 | 9.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,950.0 | 9.18× faster |
| any | 3 elements | 2,337.5 | 253.5 | 9.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,240.0 | 240.0 | 9.33× faster |
| diagflat | 3 elements | 4,536.0 | 486.0 | 9.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,690.0 | 180.0 | 9.39× faster |
| interp.periodic | 3 elements | 10,774.0 | 1,144.5 | 9.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,310.0 | 6,040.0 | 9.49× faster |
| linspace: dtype=float64 | 8 samples | 5,550.0 | 580.0 | 9.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,770.0 | 6,240.0 | 9.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,840.0 | 2,160.0 | 9.65× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,160.0 | 220.0 | 9.82× faster |
| cumprod | 3 elements | 1,679.3 | 170.1 | 9.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,800.0 | 9.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,800.0 | 9.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,900.0 | 1,800.0 | 9.94× faster |
| amin | 3 elements | 1,352.0 | 135.8 | 9.96× faster |
| amax | 3 elements | 1,369.4 | 137.0 | 10.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 7,510.0 | 750.0 | 10.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,060.0 | 2,030.0 | 10.37× faster |
| Output reuse: all | 512 × 3, float64 | 9,715.0 | 935.0 | 10.39× faster |
| sum | 3 elements | 1,470.4 | 138.2 | 10.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,510.0 | 420.0 | 10.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,550.0 | 420.0 | 10.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,395.0 | 220.0 | 10.89× faster |
| isposinf | 3 elements | 2,113.5 | 193.0 | 10.95× faster |
| squared length | 3 elements | 797.9 | 70.8 | 11.27× faster |
| linspace: dtype=bool | 8 samples | 6,200.0 | 550.0 | 11.27× faster |
| 3D vector squared length | pre-existing rows | 791.9 | 70.0 | 11.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,775.0 | 240.0 | 11.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,485.0 | 1,510.0 | 11.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,365.0 | 290.0 | 11.60× faster |
| 2D vector squared length | pre-existing rows | 807.7 | 69.5 | 11.62× faster |
| unique: axis=0, return counts | 512 × 2 | 234,990.0 | 20,170.0 | 11.65× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,500.0 | 2,500.0 | 11.80× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,145.0 | 1,960.0 | 11.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.0 | 1,200.0 | 11.92× faster |
| nansum | 3 elements, finite/NaN | 4,430.5 | 371.5 | 11.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,350.0 | 1,200.0 | 11.96× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,550.0 | 290.0 | 12.24× faster |
| mean | 3 elements | 2,798.0 | 228.5 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,100.0 | 1,200.0 | 12.58× faster |
| linspace: retstep=True | 8 samples | 5,245.0 | 410.0 | 12.79× faster |
| unique with inverse indices | 512 elements, float64, reversed | 32,100.0 | 2,500.0 | 12.84× faster |
| unique: axis=0, return index | 512 × 2 | 259,055.0 | 20,105.0 | 12.89× faster |
| linspace: endpoint=False | 8 samples | 4,920.0 | 380.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,900.0 | 1,200.0 | 13.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,000.0 | 1,200.0 | 13.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 284,110.0 | 21,215.0 | 13.39× faster |
| tile | 3 elements | 2,941.5 | 218.0 | 13.49× faster |
| roll | 3 elements | 8,338.0 | 617.5 | 13.50× faster |
| unravel index | 1,024 elements | 15,357.5 | 1,124.0 | 13.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,640.0 | 260.0 | 14.00× faster |
| roll | 1,024 elements | 8,717.5 | 619.0 | 14.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 400.0 | 14.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,150.0 | 1,000.0 | 14.15× faster |
| distance | 3 elements | 2,060.0 | 142.6 | 14.45× faster |
| 3D vector distance | pre-existing rows | 2,041.0 | 140.5 | 14.53× faster |
| squared distance | 3 elements | 1,320.1 | 90.1 | 14.65× faster |
| 2D vector distance | pre-existing rows | 2,025.0 | 137.8 | 14.70× faster |
| 3D vector squared distance | pre-existing rows | 1,324.3 | 89.9 | 14.73× faster |
| linalg.norm | 3 elements | 1,388.9 | 94.1 | 14.76× faster |
| 2D vector squared distance | pre-existing rows | 1,300.7 | 87.3 | 14.90× faster |
| all | 3 elements | 2,156.1 | 144.4 | 14.93× faster |
| argwhere | 3 elements | 2,362.6 | 158.2 | 14.93× faster |
| 2D vector length (norm) | pre-existing rows | 1,402.4 | 92.4 | 15.18× faster |
| 3D vector length (norm) | pre-existing rows | 1,440.5 | 94.6 | 15.23× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,080.0 | 200.0 | 15.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 800.0 | 15.62× faster |
| linalg.det | 3 × 3 | 2,936.8 | 185.1 | 15.87× faster |
| determinant | 3 × 3 | 2,949.2 | 185.7 | 15.88× faster |
| any | 1,024 elements | 4,025.0 | 253.0 | 15.91× faster |
| random.randint | 3 elements | 4,795.5 | 300.5 | 15.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 900.0 | 16.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,550.0 | 280.0 | 16.25× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,740.0 | 225.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| Output reuse: var | 8 × 3, float64 | 10,890.0 | 650.0 | 16.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,085.0 | 950.0 | 16.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 900.0 | 17.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 900.0 | 17.44× faster |
| Output reuse: any | 512 × 3, float64 | 8,645.0 | 490.0 | 17.64× faster |
| normalize | 3 elements | 2,245.2 | 127.0 | 17.68× faster |
| nanmin | 3 elements, finite/NaN | 3,025.5 | 169.5 | 17.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| unique: return counts | 8 elements | 10,770.0 | 590.0 | 18.25× faster |
| 3D vector normalization | pre-existing rows | 2,320.6 | 124.9 | 18.58× faster |
| nanmax | 3 elements, finite/NaN | 2,891.5 | 155.5 | 18.59× faster |
| 2D vector normalization | pre-existing rows | 2,316.1 | 123.3 | 18.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 750.0 | 18.93× faster |
| Output reuse: std | 8 × 3, float64 | 11,655.0 | 610.0 | 19.11× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,595.0 | 280.0 | 19.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,350.0 | 600.0 | 20.58× faster |
| linspace | 3 elements | 5,125.1 | 248.4 | 20.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,110.0 | 970.0 | 20.73× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,850.0 | 230.0 | 21.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,950.0 | 700.0 | 21.36× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,985.0 | 500.0 | 21.97× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,500.0 | 700.0 | 22.14× faster |
| Arguments: unique equal nan | 8 elements | 10,005.0 | 450.0 | 22.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,500.0 | 600.0 | 22.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,000.0 | 700.0 | 22.86× faster |
| Arguments: var correction | 8 × 3, float64 | 11,035.0 | 480.0 | 22.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 500.0 | 23.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,950.0 | 700.0 | 24.21× faster |
| Arguments: unique options | 8 elements | 19,145.0 | 790.0 | 24.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,915.0 | 445.0 | 24.53× faster |
| Array protocol: contains | 3 int64 elements | 2,052.0 | 80.6 | 25.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,525.0 | 450.0 | 25.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,850.0 | 500.0 | 25.70× faster |
| Arguments: std correction | 8 × 3, float64 | 11,780.0 | 430.0 | 27.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,560.0 | 420.0 | 27.52× faster |
| unique | 3 elements | 8,300.0 | 296.4 | 28.00× faster |
| isclose | 3 elements | 14,096.5 | 469.0 | 30.06× faster |
| std | 3 elements | 10,012.0 | 292.5 | 34.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,350.0 | 990.0 | 43.79× faster |
| unique: axis=0, return index | 8 × 2 | 36,095.0 | 710.0 | 50.84× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,955.0 | 920.0 | 55.39× faster |
| unique: axis=0, return counts | 8 × 2 | 40,590.0 | 700.0 | 57.99× faster |
| allclose | 3 elements | 16,635.0 | 266.5 | 62.42× faster |
| cross | 3 elements | 17,444.0 | 137.0 | 127.33× faster |
| 3D vector cross product | pre-existing rows | 18,644.0 | 135.0 | 138.10× faster |
| Array protocol: repr | 3 int64 elements | 24,614.0 | 113.0 | 217.82× faster |
| coplanar | 4 points | 22,681.0 | 71.5 | 317.22× faster |
| coplanar | 1,024 points | 1,405,647.0 | 2,153.0 | 652.88× faster |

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
