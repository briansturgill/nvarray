# nvarray common-path full benchmark (amd64, windows)

**2026-12-14 16:47 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1877/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.56× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,422.0 | 5,644.5 | 3.97× slower |
| minimum **NumPy wins** | 1,024 elements | 843.9 | 3,185.7 | 3.77× slower |
| maximum **NumPy wins** | 1,024 elements | 874.4 | 3,210.7 | 3.67× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 890.0 | 2,920.0 | 3.28× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 890.0 | 2,910.0 | 3.27× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,580.0 | 4,790.0 | 3.03× slower |
| argmax **NumPy wins** | 1,024 elements | 1,511.5 | 4,504.5 | 2.98× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 2,570.0 | 2.95× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 870.0 | 2,540.0 | 2.92× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,650.0 | 4,750.0 | 2.88× slower |
| ceil **NumPy wins** | 1,024 elements | 810.0 | 2,275.8 | 2.81× slower |
| fmin **NumPy wins** | 1,024 elements | 928.0 | 2,522.0 | 2.72× slower |
| floor **NumPy wins** | 1,024 elements | 755.8 | 2,010.2 | 2.66× slower |
| fmin.different **NumPy wins** | 1,024 elements | 897.0 | 2,236.5 | 2.49× slower |
| fmax **NumPy wins** | 1,024 elements | 911.0 | 2,185.5 | 2.40× slower |
| rint **NumPy wins** | 1,024 elements | 838.0 | 1,978.5 | 2.36× slower |
| trunc **NumPy wins** | 1,024 elements | 799.5 | 1,775.5 | 2.22× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,950.0 | 2.15× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,900.0 | 2.13× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,700.0 | 3,350.0 | 1.97× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,550.0 | 3,050.0 | 1.97× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,560.0 | 3,055.0 | 1.96× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,580.0 | 3,070.0 | 1.94× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,630.0 | 3,110.0 | 1.91× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,600.0 | 3,050.0 | 1.91× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 770.0 | 1,370.0 | 1.78× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,065.5 | 5,051.5 | 1.65× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 735.0 | 1,210.0 | 1.65× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,600.0 | 1.57× slower |
| Array method: min **NumPy wins** | 1,024 elements | 920.0 | 1,385.0 | 1.51× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,680.0 | 2,480.0 | 1.48× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,500.0 | 1.46× slower |
| Array method: max **NumPy wins** | 1,024 elements | 916.9 | 1,334.7 | 1.46× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 770.0 | 1,110.0 | 1.44× slower |
| sign **NumPy wins** | 1,024 elements | 1,593.6 | 2,206.4 | 1.38× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 705.0 | 960.0 | 1.36× slower |
| logical and **NumPy wins** | 1,024 elements | 1,616.3 | 2,180.7 | 1.35× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,010.0 | 4,060.0 | 1.35× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,215.7 | 2,987.3 | 1.35× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,639.0 | 4,862.3 | 1.34× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,800.0 | 13,000.0 | 1.33× slower |
| searchsorted **NumPy wins** | 1,024 elements | 16,992.0 | 22,539.0 | 1.33× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,430.0 | 1,820.0 | 1.27× slower |
| not equal **NumPy wins** | 1,024 elements | 728.4 | 924.3 | 1.27× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,700.0 | 28,100.0 | 1.24× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,296.9 | 1,597.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 28,100.0 | 1.22× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,540.0 | 5,535.0 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 7,400.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,300.0 | 28,200.0 | 1.21× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,000.0 | 19,200.0 | 1.20× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,700.0 | 20,000.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 7,000.0 | 1.19× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,850.0 | 5,750.0 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,600.0 | 27,900.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 7,200.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 5,600.0 | 1.17× slower |
| equal **NumPy wins** | 1,024 elements | 772.3 | 892.6 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 7,050.0 | 1.16× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,584.5 | 9,845.0 | 1.15× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 22,901.0 | 26,212.0 | 1.14× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,628.8 | 9,835.0 | 1.14× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 4,300.0 | 1.13× slower |
| around **NumPy wins** | 1,024 elements | 1,838.0 | 2,065.5 | 1.12× slower |
| round **NumPy wins** | 1,024 elements | 1,704.5 | 1,914.1 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 5,500.0 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 5,600.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,900.0 | 25,300.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 25,300.0 | 1.10× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,760.0 | 9,665.0 | 1.10× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,919.5 | 9,825.7 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 4,500.0 | 1.10× slower |
| logical or **NumPy wins** | 1,024 elements | 1,628.7 | 1,783.4 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 1,092.6 | 1,189.8 | 1.09× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,980.0 | 5,410.0 | 1.09× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,135.0 | 10,935.0 | 1.08× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,800.0 | 4,050.0 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,850.0 | 25,400.0 | 1.06× slower |
| sqrt out **NumPy wins** | 512 elements | 780.0 | 830.0 | 1.06× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,250.0 | 16,200.0 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,800.0 | 25,200.0 | 1.06× slower |
| true divide **NumPy wins** | 1,024 elements | 1,152.7 | 1,214.7 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,790.0 | 8,185.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,365.0 | 23,455.0 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,500.0 | 20,400.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 58,500.0 | 61,200.0 | 1.05× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,700.0 | 10,105.0 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 76,155.0 | 79,215.0 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 6,140.0 | 6,359.5 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 14,200.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 59,300.0 | 60,900.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,350.0 | 17,800.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 4,700.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.0 | 98.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 100.0 | 102.0 | 1.02× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 7,030.0 | 7,170.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 29,420.0 | 30,005.0 | 1.02× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,600.0 | 10,800.0 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,000.0 | 16,300.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 54.3 | 55.3 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 77,260.0 | 78,655.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 5,700.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 5,900.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,510.0 | 8,650.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 6,800.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 101.0 | 102.5 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,800.0 | 20,000.0 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 10,200.0 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,800.0 | 16,900.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.7 | 56.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 97.0 | 97.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 19,280.0 | 19,378.0 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,050.0 | 10,100.0 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 20,400.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 20,257.5 | 20,355.5 | 1.00× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 27,500.0 | 27,600.0 | 1.00× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,960.0 | 14,010.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 4,300.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 7,100.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 6,900.0 | same speed |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,600.0 | 21,550.0 | 1.00× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,015.0 | 8,990.0 | 1.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,840.0 | 10,805.0 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,900.0 | 12,850.0 | 1.00× faster |
| divmod | 1,024 elements | 14,540.5 | 14,474.5 | 1.00× faster |
| random.rand | 1,024 elements | 7,975.0 | 7,925.5 | 1.01× faster |
| round.decimals | 1,024 elements | 4,477.0 | 4,447.0 | 1.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,375.0 | 3,350.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,200.0 | 26,000.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,700.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,570.0 | 9,460.0 | 1.01× faster |
| around.decimals | 1,024 elements | 4,453.5 | 4,398.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 28,790.0 | 28,410.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,080.0 | 12,890.0 | 1.01× faster |
| arcsin | 1,024 elements | 7,484.0 | 7,369.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 17,400.0 | 1.02× faster |
| power | 1,024 elements | 19,595.0 | 19,244.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 4,100.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 27,600.0 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 5,750.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,600.0 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 7,000.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 18,500.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 276.3 | 267.3 | 1.03× faster |
| log2 | 1,024 elements | 10,532.5 | 10,161.5 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.0 | 9,550.0 | 1.04× faster |
| log1p | 1,024 elements | 8,335.5 | 8,040.5 | 1.04× faster |
| log10 | 1,024 elements | 6,577.0 | 6,338.0 | 1.04× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 20,160.0 | 19,420.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,000.0 | 26,000.0 | 1.04× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,635.0 | 3,490.0 | 1.04× faster |
| exp | 1,024 elements | 6,267.0 | 6,007.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,650.0 | 16,900.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,400.0 | 9,950.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,820.0 | 1,740.0 | 1.05× faster |
| sinh | 1,024 elements | 9,384.5 | 8,968.0 | 1.05× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 4,200.0 | 1.05× faster |
| sin out | 512 elements | 3,230.0 | 3,080.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,100.0 | 1.05× faster |
| arctan2 | 1,024 elements | 14,237.0 | 13,547.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,865.0 | 19,850.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,900.0 | 1.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,600.0 | 1.06× faster |
| arctan | 1,024 elements | 6,351.5 | 6,012.5 | 1.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,955.0 | 79,305.0 | 1.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,620.0 | 1,530.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,700.0 | 10,100.0 | 1.06× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,600.0 | 78,825.0 | 1.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,030.0 | 970.0 | 1.06× faster |
| isinf | 1,024 elements | 1,013.0 | 952.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,900.0 | 18,700.0 | 1.06× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 930.0 | 1.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,180.0 | 22,675.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 105.9 | 99.1 | 1.07× faster |
| expm1 | 1,024 elements | 6,932.0 | 6,468.5 | 1.07× faster |
| integer divmod | 1,024 elements, int64 | 9,800.0 | 9,132.1 | 1.07× faster |
| Output reuse: sin | 512 × 3, float64 | 5,320.0 | 4,950.0 | 1.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 6,500.0 | 1.08× faster |
| logical not | 1,024 elements | 1,232.2 | 1,141.8 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,050.0 | 5,600.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 4,100.0 | 1.09× faster |
| operator.divmod | 1,024 elements | 9,371.0 | 8,631.8 | 1.09× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 28,065.5 | 25,834.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 365.2 | 335.2 | 1.09× faster |
| greater | 1,024 elements | 739.9 | 676.6 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,200.0 | 20,300.0 | 1.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 6,400.0 | 1.09× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,130.0 | 7,430.0 | 1.09× faster |
| hypot | 1,024 elements | 5,486.7 | 5,005.6 | 1.10× faster |
| Output reuse: greater | 512 × 3, float64 | 1,020.0 | 930.0 | 1.10× faster |
| integer equal | 1,024 elements, int64 | 797.7 | 726.4 | 1.10× faster |
| tan | 1,024 elements | 6,635.0 | 6,019.2 | 1.10× faster |
| Output reuse: less | 512 × 3, float64 | 1,020.0 | 925.0 | 1.10× faster |
| integer negative | 1,024 elements, int64 | 711.8 | 645.3 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,500.0 | 20,300.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 96,197.0 | 86,331.0 | 1.11× faster |
| arccos | 1,024 elements | 7,062.9 | 6,334.8 | 1.11× faster |
| less | 1,024 elements | 765.2 | 683.8 | 1.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,200.0 | 10,000.0 | 1.12× faster |
| sin | 1,024 elements | 4,379.0 | 3,905.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 20,100.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 20,100.0 | 1.12× faster |
| floor divide | 1,024 elements | 15,334.0 | 13,623.0 | 1.13× faster |
| integer not equal | 1,024 elements, int64 | 813.7 | 720.5 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| cos | 1,024 elements | 4,663.6 | 4,109.0 | 1.13× faster |
| Array method: tolist | 3 elements | 144.4 | 127.2 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 83,235.5 | 72,830.5 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 20,200.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,000.0 | 20,100.0 | 1.14× faster |
| isnan | 1,024 elements | 987.0 | 861.5 | 1.15× faster |
| ptp | 1,024 elements | 3,208.0 | 2,800.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,200.0 | 20,050.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,300.0 | 20,000.0 | 1.17× faster |
| vecdot | 1,024 elements | 1,018.0 | 871.5 | 1.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 840.0 | 1.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 990.0 | 840.0 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,890.0 | 62,866.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,175.5 | 50,443.0 | 1.19× faster |
| integer operator.negative | 1,024 elements, int64 | 756.3 | 633.7 | 1.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,325.0 | 5,290.0 | 1.20× faster |
| interp | 1,024 elements | 8,986.0 | 7,493.5 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 4,000.0 | 1.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 4,000.0 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 842.4 | 699.8 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 175.0 | 145.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 841.4 | 697.1 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 5,300.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 189.5 | 1.21× faster |
| integer less | 1,024 elements, int64 | 843.5 | 697.7 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: tolist | 1,024 elements | 18,700.0 | 15,372.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 4,100.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 853.9 | 698.8 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,550.0 | 3,700.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 273.0 | 221.0 | 1.24× faster |
| integer operator.not equal | 1,024 elements, int64 | 872.2 | 703.2 | 1.24× faster |
| isfinite | 1,024 elements | 983.0 | 786.5 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 4,000.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,585.0 | 11,665.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,300.0 | 18,600.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 710.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,700.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.0 | 4,500.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,695.0 | 11,665.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,700.0 | 20,400.0 | 1.26× faster |
| less equal | 1,024 elements | 757.1 | 600.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 18,700.0 | 1.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,700.0 | 5,300.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,450.0 | 19,300.0 | 1.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,735.0 | 5,310.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,700.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,600.0 | 8,300.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 7,800.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 4,600.0 | 1.28× faster |
| random.uniform | 1,024 elements | 10,183.5 | 7,932.0 | 1.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.0 | 14,950.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 140.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 140.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 3,300.0 | 1.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 3,100.0 | 1.29× faster |
| count nonzero | 1,024 elements | 1,082.0 | 838.5 | 1.29× faster |
| amin | 1,024 elements | 1,755.0 | 1,352.8 | 1.30× faster |
| bincount | 1,024 elements | 1,725.0 | 1,327.0 | 1.30× faster |
| clip | 1,024 elements | 3,198.6 | 2,454.8 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,600.0 | 1.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,880.0 | 2,970.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.0 | 18,200.0 | 1.31× faster |
| greater equal | 1,024 elements | 783.4 | 597.8 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,650.0 | 18,800.0 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| integer operator.less | 1,024 elements, int64 | 891.9 | 679.4 | 1.31× faster |
| amax | 1,024 elements | 1,782.1 | 1,356.7 | 1.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,700.0 | 5,100.0 | 1.31× faster |
| integer operator.greater | 1,024 elements, int64 | 985.5 | 749.9 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,500.0 | 8,750.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,800.0 | 18,100.0 | 1.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 3,800.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,000.0 | 19,750.0 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,500.0 | 7,950.0 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 891.6 | 674.7 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 184.0 | 139.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,700.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,600.0 | 8,000.0 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 4,200.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,600.0 | 1.33× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,640.0 | 1,220.0 | 1.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 4,600.0 | 1.35× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,640.0 | 1,210.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.0 | 7,300.0 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,800.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,750.0 | 7,900.0 | 1.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,185.0 | 22,650.0 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 985.5 | 713.8 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 7,800.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 934.8 | 675.1 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 1,330.0 | 960.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 440.0 | 1.39× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 2,090.0 | 1.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,480.0 | 19,730.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,650.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,300.0 | 3,800.0 | 1.39× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,690.0 | 1,210.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,350.0 | 5,250.0 | 1.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,750.0 | 4,815.0 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,800.0 | 14,750.0 | 1.41× faster |
| copysign | 1,024 elements | 2,920.0 | 2,069.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,400.0 | 1.41× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 425.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 4,100.0 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,420.0 | 2,410.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,450.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,100.0 | 14,150.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,195.0 | 5,060.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 227.3 | 159.3 | 1.43× faster |
| Array method: transpose | 3 elements | 320.5 | 224.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,800.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 3,900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,450.0 | 1,700.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,700.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,235.0 | 855.0 | 1.44× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,550.0 | 5,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 3,900.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 3,900.0 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| iterable | 3 elements | 133.0 | 91.0 | 1.46× faster |
| fromiter | 1,024 elements | 19,325.0 | 13,219.5 | 1.46× faster |
| iterable | 1,024 elements | 135.5 | 92.5 | 1.46× faster |
| float64 | scalar 1,024 | 142.5 | 97.0 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,700.0 | 1.47× faster |
| right shift | 1,024 elements | 2,018.0 | 1,367.3 | 1.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,585.0 | 1,750.0 | 1.48× faster |
| float64 | scalar 3 | 143.0 | 96.5 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,900.0 | 3,300.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,641.9 | 5,777.5 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 4,000.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,600.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,450.0 | 15,600.0 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 9,600.0 | 6,380.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 910.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,550.0 | 14,300.0 | 1.51× faster |
| random.seed | seed value | 1,503.0 | 997.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,530.0 | 4,320.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 3,900.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 390.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| power | 3 elements | 511.7 | 337.7 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,200.0 | 15,300.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,700.0 | 14,300.0 | 1.52× faster |
| integer minimum | 1,024 elements, int64 | 824.5 | 543.2 | 1.52× faster |
| operator.floordiv | 1,024 elements | 8,265.2 | 5,443.5 | 1.52× faster |
| random.randint | 1,024 elements | 13,455.0 | 8,830.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 4,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| pow | 3 elements | 518.3 | 338.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,450.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,250.0 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 836.0 | 542.2 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 3,300.0 | 1.55× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,260.0 | 810.0 | 1.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,050.0 | 18,000.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,420.0 | 1,550.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,580.0 | 1,010.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 4,600.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 4,900.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,500.0 | 1.57× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,415.0 | 900.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,400.0 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 890.0 | 560.0 | 1.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,410.0 | 885.0 | 1.59× faster |
| bitwise not | 1,024 elements | 1,104.7 | 690.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,250.0 | 3,900.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,250.0 | 2,650.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 4,050.0 | 1.60× faster |
| operator.right shift | 1,024 elements | 2,000.0 | 1,245.4 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 3,600.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,800.0 | 6,700.0 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,600.0 | 1.62× faster |
| Array method: reshape | 3 elements | 229.6 | 142.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 316.5 | 195.5 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,400.0 | 16,900.0 | 1.62× faster |
| Array method: ravel | 3 elements | 158.8 | 97.9 | 1.62× faster |
| arange | 1,024 elements | 855.0 | 526.9 | 1.62× faster |
| invert | 1,024 elements | 1,056.8 | 651.1 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,350.0 | 15,000.0 | 1.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 461.8 | 284.4 | 1.62× faster |
| atleast 1d | 3 elements | 317.5 | 195.5 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,450.0 | 16,900.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,400.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 286.0 | 176.0 | 1.62× faster |
| diagonal | 1 × 3 | 747.0 | 459.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,680.0 | 1,030.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,600.0 | 16,900.0 | 1.63× faster |
| bitwise invert | 1,024 elements | 1,114.5 | 681.4 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,200.0 | 1.64× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,930.0 | 1,790.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,650.0 | 18,100.0 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 159.2 | 97.0 | 1.64× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,400.0 | 17,250.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,500.0 | 15,450.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,400.0 | 16,600.0 | 1.65× faster |
| negative | 1,024 elements | 701.0 | 423.8 | 1.65× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,395.0 | 3,260.0 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 1,175.0 | 710.0 | 1.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,270.0 | 2,580.0 | 1.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 30,050.0 | 18,100.0 | 1.66× faster |
| frombuffer.writable | 3 elements | 286.5 | 172.5 | 1.66× faster |
| remainder | 3 elements | 497.7 | 299.6 | 1.66× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,780.0 | 1,070.0 | 1.66× faster |
| subtract | 3 elements | 455.6 | 273.4 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| Array method: prod | 1,024 elements | 2,073.5 | 1,243.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 485.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| add | 3 elements | 434.0 | 258.7 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,530.0 | 16,370.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,200.0 | 1.68× faster |
| mod | 3 elements | 495.8 | 294.6 | 1.68× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,196.5 | 4,275.8 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 14,200.0 | 1.68× faster |
| diagonal | 32 × 32 | 776.0 | 460.5 | 1.69× faster |
| Output reuse: trunc | 8 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,900.0 | 12,350.0 | 1.69× faster |
| flip | 1,024 elements | 492.5 | 291.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 14,000.0 | 1.69× faster |
| frombuffer | 1,024 elements | 299.0 | 176.5 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| unique | 1,024 elements | 13,869.0 | 8,170.6 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,900.0 | 12,900.0 | 1.70× faster |
| signbit | 1,024 elements | 1,178.5 | 691.0 | 1.71× faster |
| flip | 3 elements | 494.0 | 289.5 | 1.71× faster |
| multiply | 3 elements | 469.4 | 274.9 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,700.0 | 15,000.0 | 1.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,765.0 | 16,205.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 3,500.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 1,105.9 | 643.4 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,900.0 | 2,850.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.0 | 5,000.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 11,800.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,105.4 | 641.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,850.0 | 14,400.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 11,700.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| integer true divide | 1,024 elements, int64 | 2,818.9 | 1,631.3 | 1.73× faster |
| subtract | 1,024 elements | 860.4 | 496.6 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,181.9 | 680.2 | 1.74× faster |
| integer divide | 1,024 elements, int64 | 2,924.3 | 1,679.0 | 1.74× faster |
| trunc | 3 elements | 435.5 | 250.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,950.0 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 501.8 | 287.3 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 492.1 | 281.7 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,500.0 | 16,310.0 | 1.75× faster |
| empty | 3 elements | 193.8 | 110.9 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 3,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,600.0 | 4,900.0 | 1.76× faster |
| fromiter | 3 elements | 647.0 | 368.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 3,300.0 | 1.76× faster |
| integer operator.invert | 1,024 elements, int64 | 1,108.6 | 630.0 | 1.76× faster |
| bitwise or | 1,024 elements | 1,209.0 | 686.7 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| frombuffer | 3 elements | 300.5 | 170.5 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,458.1 | 2,527.5 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| squeeze | 1 × 3 | 386.0 | 217.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,100.0 | 4,000.0 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 2,000.0 | 1.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,113.0 | 626.1 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,120.0 | 630.0 | 1.78× faster |
| nvarray | 3 elements | 197.8 | 111.1 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,300.0 | 4,100.0 | 1.78× faster |
| Arguments: transpose axes | 512 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,905.3 | 1,629.5 | 1.78× faster |
| linalg.norm | 1,024 elements | 1,603.1 | 897.7 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,300.0 | 13,600.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,300.0 | 13,600.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: sin | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 2,700.0 | 1.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,700.0 | 15,400.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 450.0 | 250.0 | 1.80× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| floor divide | 3 elements | 478.6 | 264.5 | 1.81× faster |
| zeros | 1,024 elements | 336.1 | 185.7 | 1.81× faster |
| absolute | 1,024 elements | 774.6 | 427.8 | 1.81× faster |
| Arguments: transpose axes | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,550.0 | 3,600.0 | 1.82× faster |
| multiply | 1,024 elements | 859.3 | 471.6 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,300.0 | 6,200.0 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 875.0 | 480.0 | 1.82× faster |
| divide | 3 elements | 420.6 | 230.5 | 1.82× faster |
| var | 1,024 elements | 13,475.0 | 7,352.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,050.0 | 3,300.0 | 1.83× faster |
| add | 1,024 elements | 808.8 | 441.0 | 1.83× faster |
| interp.periodic | 1,024 elements | 54,580.5 | 29,751.5 | 1.83× faster |
| zeros | 3 elements | 196.9 | 107.3 | 1.84× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 450.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,600.0 | 1.85× faster |
| ndim | 1,024 elements | 219.0 | 118.5 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,000.0 | 2,700.0 | 1.85× faster |
| copysign | 3 elements | 470.0 | 253.5 | 1.85× faster |
| fabs | 3 elements | 426.0 | 229.5 | 1.86× faster |
| concatenate | 3 elements | 809.5 | 436.0 | 1.86× faster |
| in-place power | 1,024 elements | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,990.0 | 1,070.0 | 1.86× faster |
| true divide | 3 elements | 460.4 | 247.4 | 1.86× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,260.0 | 1,750.0 | 1.86× faster |
| normalize | 1,024 elements | 3,134.1 | 1,678.8 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,665.0 | 7,305.0 | 1.87× faster |
| ndim | 3 elements | 221.0 | 118.0 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,330.0 | 710.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| abs | 1,024 elements | 756.0 | 402.2 | 1.88× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,300.0 | 6,000.0 | 1.88× faster |
| array equal | 1,024 elements | 2,223.5 | 1,179.5 | 1.89× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 830.0 | 440.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.0 | 990.0 | 1.89× faster |
| Output reuse: floor | 8 × 3, float64 | 455.0 | 240.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 2,500.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,000.0 | 1.90× faster |
| integer multiply | 1,024 elements, int64 | 1,070.5 | 562.2 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| size | 3 elements | 259.5 | 136.0 | 1.91× faster |
| size | 1,024 elements | 259.5 | 136.0 | 1.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,530.0 | 2,895.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,805.6 | 1,990.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,900.0 | 5,700.0 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 765.0 | 400.0 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| Output reuse: stack | 512 × 3, float64 | 7,910.0 | 4,130.0 | 1.92× faster |
| in-place right shift | 1,024 elements | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| isscalar | 1,024 elements | 699.0 | 363.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,700.0 | 1.93× faster |
| fmax | 3 elements | 497.0 | 258.0 | 1.93× faster |
| empty like | 3 elements | 348.0 | 180.5 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| fmin | 3 elements | 501.5 | 260.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 487.9 | 252.9 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,950.0 | 3,600.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,325.0 | 1,204.1 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| square | 3 elements | 437.5 | 225.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 494.1 | 253.8 | 1.95× faster |
| arcsinh | 3 elements | 474.5 | 243.5 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,035.0 | 530.0 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 860.0 | 440.0 | 1.95× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 680.0 | 1.96× faster |
| Output reuse: rint | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 492.2 | 251.2 | 1.96× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,630.0 | 7,450.0 | 1.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,700.0 | 14,100.0 | 1.96× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,810.0 | 12,115.0 | 1.97× faster |
| array | 3 elements | 390.9 | 198.8 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 2,000.0 | 1.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,725.0 | 15,050.0 | 1.98× faster |
| nvarray | 1,024 elements | 339.5 | 171.5 | 1.98× faster |
| 3D vector addition | pre-existing rows | 506.2 | 255.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,750.0 | 2,900.0 | 1.98× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,450.0 | 15,350.0 | 1.98× faster |
| array equiv | 1,024 elements | 2,661.0 | 1,341.0 | 1.98× faster |
| remainder | 1,024 elements | 15,805.5 | 7,962.8 | 1.98× faster |
| isscalar | 3 elements | 665.5 | 334.5 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 2,327.4 | 1,166.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 950.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| sin out | 8 elements | 480.0 | 240.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,740.0 | 1,370.0 | 2.00× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,340.0 | 1,670.0 | 2.00× faster |
| bitwise and | 1,024 elements | 1,152.1 | 574.8 | 2.00× faster |
| left shift | 1,024 elements | 1,705.2 | 850.4 | 2.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,915.0 | 1,950.0 | 2.01× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 550.0 | 2.02× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 550.0 | 2.02× faster |
| 3D vector component-wise division | pre-existing rows | 512.5 | 253.3 | 2.02× faster |
| atleast 2d | 1,024 elements | 578.0 | 285.5 | 2.02× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,400.0 | 3,650.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,400.0 | 2.03× faster |
| atleast 2d | 3 elements | 579.5 | 285.5 | 2.03× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 550.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 260.0 | 2.04× faster |
| mod | 1,024 elements | 15,823.0 | 7,751.9 | 2.04× faster |
| log10 | 3 elements | 465.5 | 228.0 | 2.04× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| expm1 | 3 elements | 468.0 | 228.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 2,388.3 | 1,162.4 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| bitwise xor | 1,024 elements | 1,182.7 | 574.1 | 2.06× faster |
| arcsin | 3 elements | 464.0 | 224.5 | 2.07× faster |
| arctan | 3 elements | 442.5 | 214.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,710.0 | 2,760.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,750.0 | 2.07× faster |
| empty | 1,024 elements | 244.0 | 117.7 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 270.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 2,000.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 3,800.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,550.0 | 1,700.0 | 2.09× faster |
| exp | 3 elements | 455.5 | 218.0 | 2.09× faster |
| var | 3 elements | 11,571.0 | 5,537.0 | 2.09× faster |
| rint | 3 elements | 442.0 | 211.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,065.0 | 2,900.0 | 2.09× faster |
| degrees | 3 elements | 402.8 | 192.6 | 2.09× faster |
| fmin.different | 3 elements | 449.0 | 214.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,150.0 | 9,600.0 | 2.10× faster |
| log | 3 elements | 444.0 | 211.5 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,950.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,100.0 | 3,850.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| sinh | 3 elements | 466.5 | 221.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,900.0 | 3,750.0 | 2.11× faster |
| logical or | 3 elements | 450.5 | 213.4 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| operator.xor | 1,024 elements | 1,188.1 | 561.8 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,950.0 | 9,900.0 | 2.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,720.0 | 810.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| bincount | 3 elements | 466.0 | 219.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 3,700.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,900.0 | 3,700.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,550.0 | 4,000.0 | 2.14× faster |
| operator.left shift | 1,024 elements | 1,705.0 | 797.6 | 2.14× faster |
| logical xor | 3 elements | 453.2 | 212.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 3,600.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 466.0 | 217.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 210.0 | 2.14× faster |
| Array method: flatten | 3 elements | 297.9 | 139.0 | 2.14× faster |
| log2 | 3 elements | 480.5 | 223.5 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,750.0 | 3,600.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,750.0 | 3,600.0 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| square | 1,024 elements | 824.0 | 382.5 | 2.15× faster |
| integer remainder | 3 elements, int64 | 467.2 | 216.8 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 3,750.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 3,700.0 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| Array method: copy | 3 elements | 285.2 | 131.2 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 499.3 | 229.5 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 29,050.0 | 13,350.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 8,800.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,150.0 | 1,900.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,250.0 | 8,800.0 | 2.19× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,257.5 | 574.8 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,650.0 | 13,550.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,700.0 | 13,100.0 | 2.19× faster |
| rad2deg | 3 elements | 411.0 | 187.5 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,500.0 | 13,000.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,800.0 | 3,100.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 471.1 | 214.6 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,272.9 | 2,855.1 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 750.0 | 2.20× faster |
| prod | 1,024 elements | 2,752.0 | 1,249.5 | 2.20× faster |
| log1p | 3 elements | 509.0 | 231.0 | 2.20× faster |
| matmul | 1,024 elements | 1,058.0 | 479.6 | 2.21× faster |
| deg2rad | 3 elements | 413.5 | 187.2 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,400.0 | 12,400.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| isneginf | 1,024 elements | 2,682.5 | 1,209.5 | 2.22× faster |
| radians | 3 elements | 409.4 | 184.4 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| arctan2 | 3 elements | 470.2 | 211.4 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 650.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,900.0 | 13,400.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,225.1 | 542.7 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,700.0 | 2.26× faster |
| isinf | 3 elements | 448.0 | 198.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,900.0 | 2,600.0 | 2.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 840.0 | 370.0 | 2.27× faster |
| Output reuse: negative | 8 × 3, float64 | 455.0 | 200.0 | 2.27× faster |
| less equal | 3 elements | 451.6 | 198.3 | 2.28× faster |
| integer pow | 3 elements, int64 | 446.6 | 195.9 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,400.0 | 12,000.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| not equal | 3 elements | 468.7 | 204.3 | 2.29× faster |
| integer not equal | 3 elements, int64 | 451.8 | 196.7 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,800.0 | 12,100.0 | 2.30× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| signbit | 3 elements | 435.0 | 189.0 | 2.30× faster |
| dot | 1,024 elements | 872.0 | 377.9 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,600.0 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| cumprod | 1,024 elements | 5,139.6 | 2,218.4 | 2.32× faster |
| where(condition): 1d | 512 elements | 2,110.0 | 910.0 | 2.32× faster |
| empty like | 1,024 elements | 404.0 | 174.0 | 2.32× faster |
| less | 3 elements | 465.0 | 199.5 | 2.33× faster |
| integer equal | 3 elements, int64 | 449.6 | 192.8 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| bitwise and | 3 elements | 436.4 | 186.9 | 2.33× faster |
| integer power | 3 elements, int64 | 441.2 | 188.9 | 2.34× faster |
| integer greater | 3 elements, int64 | 444.6 | 190.1 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 460.7 | 196.6 | 2.34× faster |
| left shift | 3 elements | 461.4 | 195.9 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| integer less | 3 elements, int64 | 444.7 | 188.6 | 2.36× faster |
| bitwise xor | 3 elements | 439.7 | 186.2 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,150.0 | 2,600.0 | 2.37× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,845.0 | 780.0 | 2.37× faster |
| Arguments: bincount weights | 8 elements | 710.0 | 300.0 | 2.37× faster |
| isnan | 3 elements | 447.5 | 189.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| integer add | 3 elements, int64 | 431.8 | 182.3 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 880.0 | 370.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,050.0 | 1,700.0 | 2.38× faster |
| right shift | 3 elements | 454.3 | 190.1 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 3,050.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,950.0 | 1,650.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 750.0 | 2.40× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| isfinite | 3 elements | 444.0 | 185.0 | 2.40× faster |
| integer less equal | 3 elements, int64 | 456.4 | 190.1 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,105.0 | 460.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,600.0 | 2.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,540.0 | 640.0 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 770.0 | 320.0 | 2.41× faster |
| column stack | 1,024 elements | 3,792.5 | 1,574.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| greater | 3 elements | 465.3 | 192.9 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| where(condition): 2d | 512 × 2 | 6,995.0 | 2,890.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| greater equal | 3 elements | 469.3 | 193.4 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| logical and | 3 elements | 438.6 | 180.4 | 2.43× faster |
| array split | 3 elements | 6,412.0 | 2,633.5 | 2.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,070.0 | 13,170.0 | 2.44× faster |
| equal | 3 elements | 470.3 | 192.9 | 2.44× faster |
| sqrt out | 8 elements | 440.0 | 180.0 | 2.44× faster |
| copy | 3 elements | 540.5 | 221.0 | 2.45× faster |
| concatenate | 1,024 elements | 1,615.0 | 659.0 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| integer multiply | 3 elements, int64 | 455.9 | 185.2 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| bitwise or | 3 elements | 453.7 | 183.6 | 2.47× faster |
| minimum | 3 elements | 473.8 | 191.6 | 2.47× faster |
| integer subtract | 3 elements, int64 | 446.6 | 180.4 | 2.48× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 402.5 | 162.0 | 2.48× faster |
| arange | 3 elements | 470.3 | 189.2 | 2.49× faster |
| hypot | 3 elements | 453.5 | 182.4 | 2.49× faster |
| array split | 1,024 elements | 7,572.5 | 3,041.0 | 2.49× faster |
| Array method: astype | 1,024 elements | 1,142.2 | 457.6 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,020.0 | 1,610.0 | 2.50× faster |
| squared length | 1,024 elements | 884.6 | 353.9 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| round.decimals | 3 elements | 2,933.0 | 1,169.5 | 2.51× faster |
| Output reuse: round | 8 × 3, float64 | 1,180.0 | 470.0 | 2.51× faster |
| Output reuse: minimum | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| floor | 3 elements | 433.4 | 171.9 | 2.52× faster |
| operator.divmod | 3 elements | 1,151.3 | 456.4 | 2.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 2,800.0 | 2.54× faster |
| around.decimals | 3 elements | 2,891.0 | 1,140.0 | 2.54× faster |
| linspace: dtype=int64 | 512 samples | 8,525.0 | 3,360.0 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 5,000.0 | 2.54× faster |
| ceil | 3 elements | 449.2 | 176.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,650.0 | 2.55× faster |
| nanmin | 1,024 elements, finite/NaN | 3,625.0 | 1,423.5 | 2.55× faster |
| split | 1,024 elements | 8,199.5 | 3,209.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,150.0 | 2.56× faster |
| inner | 1,024 elements | 1,118.5 | 437.0 | 2.56× faster |
| nonzero | 3 elements | 613.5 | 239.5 | 2.56× faster |
| Arguments: searchsorted right | 512 elements | 1,180.0 | 460.0 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,850.0 | 1,890.0 | 2.57× faster |
| nanmax | 1,024 elements, finite/NaN | 3,630.5 | 1,414.0 | 2.57× faster |
| isposinf | 1,024 elements | 3,231.5 | 1,257.0 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.0 | 330.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 2,900.0 | 2.59× faster |
| Output reuse: amin | 512 × 3, float64 | 16,430.0 | 6,350.0 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,200.0 | 2.59× faster |
| operator.matmul | 1,024 elements | 1,144.0 | 441.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| in-place mod | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| Array method: copy | 1,024 elements | 531.4 | 204.0 | 2.60× faster |
| Arguments: interp period | 512 elements | 22,390.0 | 8,595.0 | 2.61× faster |
| maximum | 3 elements | 479.7 | 184.1 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,850.0 | 3,000.0 | 2.62× faster |
| transpose | 16 × 64 | 428.0 | 163.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 2,700.0 | 2.63× faster |
| Array method: flatten | 1,024 elements | 566.9 | 215.5 | 2.63× faster |
| integer operator.remainder | 3 elements, int64 | 512.8 | 194.6 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| integer divmod | 3 elements, int64 | 1,174.6 | 444.3 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| operator.floordiv | 3 elements | 502.1 | 189.3 | 2.65× faster |
| 2D vector absolute value | pre-existing rows | 416.6 | 156.6 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| transpose | 1 × 3 | 444.0 | 166.5 | 2.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,230.0 | 460.0 | 2.67× faster |
| cos | 3 elements | 417.8 | 155.9 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 504.3 | 188.0 | 2.68× faster |
| squared distance | 1,024 elements | 1,984.1 | 737.1 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 650.0 | 2.69× faster |
| Output reuse: amax | 512 × 3, float64 | 16,460.0 | 6,110.0 | 2.69× faster |
| arccos | 3 elements | 436.0 | 161.8 | 2.69× faster |
| invert | 3 elements | 408.9 | 151.7 | 2.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| linspace: dtype=float64 | 512 samples | 6,750.0 | 2,500.0 | 2.70× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,250.0 | 4,900.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 265.0 | 2.72× faster |
| Array method: astype | 3 elements | 425.3 | 156.3 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 486.2 | 178.6 | 2.72× faster |
| shape | 3 elements | 250.5 | 92.0 | 2.72× faster |
| shape | 1,024 elements | 249.5 | 91.5 | 2.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| bitwise invert | 3 elements | 428.5 | 157.0 | 2.73× faster |
| integer operator.power | 3 elements, int64 | 486.6 | 177.6 | 2.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 480.0 | 175.0 | 2.74× faster |
| result type | 3 elements | 222.0 | 80.8 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| bitwise not | 3 elements | 430.3 | 156.3 | 2.75× faster |
| operator.right shift | 3 elements | 479.7 | 173.9 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| positive | 3 elements | 411.1 | 148.8 | 2.76× faster |
| integer positive | 3 elements, int64 | 411.6 | 148.9 | 2.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| unravel index | 3 elements | 966.0 | 348.5 | 2.77× faster |
| sin | 3 elements | 401.1 | 144.2 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 504.7 | 181.2 | 2.79× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,470.7 | 526.9 | 2.79× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 469.5 | 168.0 | 2.79× faster |
| split | 3 elements | 7,241.5 | 2,591.0 | 2.79× faster |
| operator.xor | 3 elements | 481.1 | 172.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,600.0 | 2,000.0 | 2.80× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| integer operator.greater | 3 elements, int64 | 505.7 | 180.6 | 2.80× faster |
| Output reuse: multiply | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| operator.left shift | 3 elements | 486.7 | 173.1 | 2.81× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,979.0 | 12,075.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,800.0 | 4,900.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,650.0 | 2,000.0 | 2.83× faster |
| logical not | 3 elements | 421.1 | 148.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,050.0 | 4,600.0 | 2.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,400.0 | 1,900.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 6,400.0 | 2.84× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,850.0 | 650.0 | 2.85× faster |
| Output reuse: subtract | 8 × 3, float64 | 740.0 | 260.0 | 2.85× faster |
| tan | 3 elements | 416.4 | 146.0 | 2.85× faster |
| count nonzero | 3 elements | 328.0 | 115.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,450.0 | 4,700.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,120.0 | 390.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| reshape | 1,024 elements | 766.0 | 265.5 | 2.89× faster |
| Array protocol: iter | 1,024 int64 elements | 34,865.5 | 12,082.5 | 2.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,165.0 | 750.0 | 2.89× faster |
| sign | 3 elements | 417.7 | 144.6 | 2.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 520.0 | 180.0 | 2.89× faster |
| integer absolute | 3 elements, int64 | 413.5 | 143.0 | 2.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.0 | 1,030.0 | 2.89× faster |
| integer negative | 3 elements, int64 | 422.4 | 145.8 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 510.0 | 174.7 | 2.92× faster |
| Output reuse: fmin | 8 × 3, float64 | 760.0 | 260.0 | 2.92× faster |
| Output reuse: copysign | 8 × 3, float64 | 760.0 | 260.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 502.3 | 171.7 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| interp.unordered | 1,024 elements | 46,400.0 | 15,842.5 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,250.0 | 1,450.0 | 2.93× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,300.0 | 5,900.0 | 2.93× faster |
| integer maximum | 3 elements, int64 | 463.3 | 158.0 | 2.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.0 | 2,300.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,200.0 | 6,200.0 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 484.1 | 164.6 | 2.94× faster |
| integer abs | 3 elements, int64 | 419.4 | 142.5 | 2.94× faster |
| Array protocol: contains | 1,024 int64 elements | 2,437.3 | 827.4 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 518.6 | 175.6 | 2.95× faster |
| integer operator.bitwise and | 3 elements, int64 | 519.7 | 175.9 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,300.0 | 2.96× faster |
| result type | 1,024 elements | 240.1 | 81.2 | 2.96× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,145.0 | 1,400.0 | 2.96× faster |
| indices | 32 × 32 | 4,153.0 | 1,391.5 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 491.3 | 164.1 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,800.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| Array method: prod | 3 elements | 781.5 | 260.0 | 3.01× faster |
| nonzero | 1,024 elements | 4,843.0 | 1,607.0 | 3.01× faster |
| Arguments: index range | 512 × 3, float64 | 30,245.0 | 10,035.0 | 3.01× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,180.0 | 390.0 | 3.03× faster |
| integer minimum | 3 elements, int64 | 467.1 | 153.9 | 3.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,086.2 | 357.4 | 3.04× faster |
| integer add | 1,024 elements, int64 | 1,193.3 | 390.1 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 3D vector absolute value | pre-existing rows | 418.9 | 136.6 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| sqrt | 3 elements | 404.5 | 131.7 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,000.0 | 2,600.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,000.0 | 2,600.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| where | 1,024 elements | 2,238.6 | 725.0 | 3.09× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 550.0 | 3.09× faster |
| abs | 3 elements | 423.6 | 137.0 | 3.09× faster |
| integer operator.subtract | 3 elements, int64 | 514.8 | 166.4 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 909.0 | 293.4 | 3.10× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,300.0 | 740.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| integer subtract | 1,024 elements, int64 | 1,184.9 | 380.8 | 3.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,090.0 | 350.0 | 3.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| diag | 32 elements | 1,596.5 | 511.5 | 3.12× faster |
| absolute | 3 elements | 435.7 | 139.4 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| copy | 1,024 elements | 913.5 | 291.0 | 3.14× faster |
| reshape | 3 elements | 782.5 | 249.0 | 3.14× faster |
| linspace: dtype=bool | 512 samples | 7,840.0 | 2,490.0 | 3.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,940.0 | 1,250.0 | 3.15× faster |
| 3D vector unary plus | pre-existing rows | 441.8 | 139.9 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 950.0 | 300.0 | 3.17× faster |
| integer operator.negative | 3 elements, int64 | 435.6 | 137.4 | 3.17× faster |
| negative | 3 elements | 417.0 | 131.4 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 550.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,170.0 | 680.0 | 3.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,395.0 | 2,310.0 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 2,340.0 | 730.0 | 3.21× faster |
| array equal | 3 elements | 1,569.0 | 488.5 | 3.21× faster |
| bool | scalar 1,024 | 292.5 | 91.0 | 3.21× faster |
| frombuffer.offset | 3 elements | 630.5 | 196.0 | 3.22× faster |
| take | 1,024 elements | 4,801.0 | 1,492.0 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| sort | 3 elements, non-monotonic | 996.0 | 309.0 | 3.22× faster |
| linspace: endpoint=False | 512 samples | 5,580.0 | 1,730.0 | 3.23× faster |
| rollaxis | 1 × 3 | 743.5 | 230.5 | 3.23× faster |
| flatnonzero | 1,024 elements | 5,466.5 | 1,692.5 | 3.23× faster |
| fliplr | 3 elements | 425.0 | 131.5 | 3.23× faster |
| bool | scalar 3 | 292.5 | 90.5 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| linspace: retstep=True | 512 samples | 6,350.0 | 1,950.0 | 3.26× faster |
| unique: return counts | 512 elements | 14,720.0 | 4,520.0 | 3.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,615.0 | 5,090.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,200.0 | 4,350.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,555.0 | 3,230.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,700.0 | 4,800.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,400.0 | 4,400.0 | 3.27× faster |
| Array method: min | 3 elements | 675.5 | 206.3 | 3.27× faster |
| fliplr | 1,024 elements | 422.5 | 129.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,490.0 | 760.0 | 3.28× faster |
| diag | 3 elements | 1,240.5 | 378.5 | 3.28× faster |
| integer operator.invert | 3 elements, int64 | 447.6 | 136.4 | 3.28× faster |
| Array method: all | 1,024 elements | 2,599.7 | 792.1 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,100.0 | 3.29× faster |
| 3D vector negation | pre-existing rows | 461.3 | 140.0 | 3.29× faster |
| frombuffer.offset | 1,024 elements | 643.0 | 195.0 | 3.30× faster |
| broadcast arrays | 1,024 elements | 1,337.5 | 405.5 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.0 | 1,500.0 | 3.30× faster |
| Output reuse: equal | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| Output reuse: greater | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,980.0 | 2,110.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,900.0 | 4,500.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,300.0 | 4,300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,800.0 | 4,450.0 | 3.33× faster |
| integer operator.positive | 3 elements, int64 | 452.6 | 135.8 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 3 elements | 1,346.5 | 403.5 | 3.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| vstack | 3 elements | 2,442.0 | 728.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,500.0 | 4,600.0 | 3.37× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 775.0 | 230.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,750.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D vector unary plus | pre-existing rows | 445.7 | 131.3 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,345.0 | 2,160.0 | 3.40× faster |
| 2D vector negation | pre-existing rows | 455.3 | 133.8 | 3.40× faster |
| eye | 32 × 32 | 1,706.0 | 501.0 | 3.41× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,765.0 | 810.0 | 3.41× faster |
| diff | 3 elements | 2,064.5 | 604.0 | 3.42× faster |
| Array method: sum | 1,024 elements | 1,001.5 | 292.7 | 3.42× faster |
| array equiv | 3 elements | 2,096.0 | 612.5 | 3.42× faster |
| Array method: max | 3 elements | 700.9 | 204.8 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,513.0 | 732.5 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,780.0 | 810.0 | 3.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,305.0 | 960.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 2,200.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| column stack | 3 elements | 2,311.0 | 668.0 | 3.46× faster |
| Output reuse: sum | 512 × 3, float64 | 7,695.0 | 2,220.0 | 3.47× faster |
| vstack | 1,024 elements | 3,531.5 | 1,017.5 | 3.47× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,030.0 | 870.0 | 3.48× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,275.6 | 364.9 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,350.0 | 4,100.0 | 3.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 500.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 4,050.0 | 3.51× faster |
| integer operator.add | 1,024 elements, int64 | 1,285.0 | 366.2 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 4,100.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,700.0 | 3.51× faster |
| integer operator.absolute | 3 elements, int64 | 457.0 | 129.4 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,150.0 | 4,000.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,700.0 | 3.54× faster |
| isclose | 1,024 elements | 22,188.5 | 6,252.0 | 3.55× faster |
| intp | scalar 1,024 | 330.5 | 93.0 | 3.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 1,500.0 | 3.57× faster |
| intp | scalar 3 | 331.0 | 92.5 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,011.7 | 281.7 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index range | 8 × 3, float64 | 2,610.0 | 725.0 | 3.60× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 396.0 | 110.0 | 3.60× faster |
| distance | 1,024 elements | 2,981.0 | 827.4 | 3.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 660.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,950.0 | 4,400.0 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,600.0 | 3.62× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,155.0 | 870.0 | 3.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,415.0 | 390.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,700.0 | 4,600.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,700.0 | 4,600.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,000.0 | 4,400.0 | 3.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,400.0 | 3.64× faster |
| cumsum | 1,024 elements | 4,301.5 | 1,179.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,075.7 | 294.8 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,013.2 | 277.5 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,123.8 | 306.1 | 3.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,990.0 | 540.0 | 3.69× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,770.0 | 480.0 | 3.69× faster |
| diff | 1,024 elements | 2,990.5 | 808.0 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 620.0 | 167.4 | 3.70× faster |
| divmod | 3 elements | 1,173.2 | 316.1 | 3.71× faster |
| full like | 3 elements | 1,208.0 | 324.5 | 3.72× faster |
| flatnonzero | 3 elements | 1,159.5 | 311.0 | 3.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| int64 | scalar 3 | 331.0 | 88.5 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: stack | 8 × 3, float64 | 2,850.0 | 760.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,900.0 | 770.0 | 3.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 1,500.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,500.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,059.9 | 280.7 | 3.78× faster |
| unique: return index | 512 elements | 17,465.0 | 4,620.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,063.1 | 281.2 | 3.78× faster |
| rollaxis | 16 × 64 | 742.5 | 196.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,099.4 | 290.0 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,795.0 | 1,000.0 | 3.79× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,840.0 | 1,010.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,250.0 | 4,000.0 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,000.0 | 3.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,150.0 | 300.0 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,095.5 | 285.5 | 3.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,675.0 | 2,000.0 | 3.84× faster |
| random.rand | 3 elements | 776.5 | 201.5 | 3.85× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,850.0 | 480.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| stack | 1,024 elements | 3,111.6 | 806.0 | 3.86× faster |
| Output reuse: take | 512 × 3, float64 | 6,300.0 | 1,630.0 | 3.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| allclose | 1,024 elements | 24,999.5 | 6,454.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,550.0 | 400.0 | 3.88× faster |
| Array method: any | 3 elements | 1,565.0 | 403.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 1,800.0 | 3.89× faster |
| moveaxis | 16 × 64 | 2,848.0 | 729.5 | 3.90× faster |
| expand dims | 3 elements | 1,524.0 | 388.5 | 3.92× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,115.0 | 3,590.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,160.4 | 294.4 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| trace | 32 × 32 | 1,326.5 | 334.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 3,900.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,950.0 | 3,500.0 | 3.99× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,135.3 | 284.8 | 3.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,750.0 | 1,190.0 | 3.99× faster |
| eye | 2 × 2 | 1,528.0 | 382.5 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.0 | 1,900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 1,240.0 | 310.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,157.1 | 288.6 | 4.01× faster |
| take | 3 elements | 1,111.5 | 276.5 | 4.02× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,950.0 | 485.0 | 4.02× faster |
| ravel multi index | 3 elements | 1,121.0 | 278.0 | 4.03× faster |
| positive | 1,024 elements | 866.3 | 214.4 | 4.04× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,900.0 | 470.0 | 4.04× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,099.1 | 271.4 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,159.5 | 286.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,800.0 | 4.06× faster |
| expand dims | 1,024 elements | 1,581.0 | 389.5 | 4.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 750.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 750.0 | 4.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,700.0 | 6,800.0 | 4.07× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,570.0 | 630.0 | 4.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,980.0 | 1,220.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,520.0 | 370.0 | 4.11× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,890.0 | 460.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,100.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,860.0 | 1,170.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| ix  | 1,024 elements | 2,232.9 | 530.3 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| broadcast to | 3 elements | 2,503.5 | 594.0 | 4.21× faster |
| identity | 32 × 32 | 2,336.5 | 552.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,550.0 | 4.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,620.0 | 380.0 | 4.26× faster |
| cross | 1,024 × 3 | 30,144.0 | 7,070.7 | 4.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| rad2deg | 1,024 elements | 2,130.0 | 493.8 | 4.31× faster |
| identity | 2 × 2 | 1,845.5 | 427.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 1,700.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 750.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,850.0 | 1,350.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| ix  | 3 elements | 2,229.3 | 514.4 | 4.33× faster |
| Arguments: take clip | 512 × 3, float64 | 6,980.0 | 1,610.0 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,610.0 | 370.0 | 4.35× faster |
| broadcast to | 1,024 elements | 2,579.0 | 592.0 | 4.36× faster |
| linalg.det | 32 × 32 | 11,401.5 | 2,615.2 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 842.9 | 193.3 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 855.1 | 195.8 | 4.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,630.0 | 830.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,325.0 | 760.0 | 4.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,239.4 | 283.1 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,040.0 | 1,150.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| meshgrid | two 32-element vectors | 14,323.5 | 3,263.5 | 4.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,670.0 | 380.0 | 4.39× faster |
| determinant | 32 × 32 | 11,549.0 | 2,626.1 | 4.40× faster |
| integer positive | 1,024 elements, int64 | 939.9 | 213.1 | 4.41× faster |
| integer divide | 3 elements, int64 | 1,023.0 | 231.9 | 4.41× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,250.0 | 510.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 819.0 | 184.8 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 1,500.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| trace | 1 × 3 | 1,344.0 | 302.0 | 4.45× faster |
| Output reuse: mean | 512 × 3, float64 | 11,025.0 | 2,475.0 | 4.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 878.6 | 196.9 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,250.0 | 4.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,290.0 | 510.0 | 4.49× faster |
| 2D vector addition | existing row, tuple as left operand | 823.0 | 183.2 | 4.49× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,145.0 | 1,590.0 | 4.49× faster |
| full | 3 elements | 906.5 | 201.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,700.0 | 6,150.0 | 4.50× faster |
| degrees | 1,024 elements | 2,223.3 | 493.6 | 4.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,865.0 | 1,745.0 | 4.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,040.0 | 1,780.0 | 4.52× faster |
| integer true divide | 3 elements, int64 | 1,077.0 | 237.8 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as right operand | 859.1 | 187.5 | 4.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 888.9 | 193.5 | 4.59× faster |
| 3D vector subtraction | existing row, tuple as right operand | 919.3 | 199.8 | 4.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 880.3 | 191.2 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 29,685.0 | 6,445.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,400.0 | 5,700.0 | 4.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,341.9 | 289.6 | 4.63× faster |
| interp.unordered | 3 elements | 1,127.5 | 243.0 | 4.64× faster |
| stack | 3 elements | 2,405.0 | 517.8 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,050.0 | 1,300.0 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 833.3 | 178.6 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,695.0 | 1,860.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,330.0 | 710.0 | 4.69× faster |
| broadcast shapes | 3 elements | 1,407.0 | 299.5 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,650.0 | 1,200.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| broadcast shapes | 1,024 elements | 1,422.0 | 301.0 | 4.72× faster |
| 3D vector addition | existing row, tuple as left operand | 879.9 | 186.2 | 4.73× faster |
| interp | 3 elements | 1,113.5 | 235.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| Output reuse: std | 512 × 3, float64 | 30,555.0 | 6,430.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,640.0 | 760.0 | 4.79× faster |
| Output reuse: radians | 512 × 3, float64 | 2,860.0 | 595.0 | 4.81× faster |
| all | 1,024 elements | 3,592.0 | 744.4 | 4.83× faster |
| matmul | 3 elements | 924.5 | 191.4 | 4.83× faster |
| outer | 1,024 elements | 18,331.0 | 3,793.5 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: var correction | 512 × 3, float64 | 29,975.0 | 6,195.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| vecdot | 3 elements | 884.5 | 182.0 | 4.86× faster |
| int64 | scalar 1,024 | 435.5 | 89.5 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 925.5 | 190.0 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 1,021.6 | 209.7 | 4.87× faster |
| full like | 1,024 elements | 1,556.0 | 318.0 | 4.89× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,470.0 | 1,730.0 | 4.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| full | 1,024 elements | 1,239.0 | 250.5 | 4.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,375.0 | 2,090.0 | 4.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,080.0 | 2,030.0 | 4.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,430.0 | 690.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 912.3 | 183.5 | 4.97× faster |
| 3D vector addition | existing row, tuple as right operand | 941.5 | 189.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| hstack | 1,024 elements | 2,423.6 | 478.8 | 5.06× faster |
| where | 3 elements | 959.4 | 189.3 | 5.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,555.0 | 700.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,185.0 | 625.0 | 5.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,625.0 | 710.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| searchsorted | 3 elements | 1,146.0 | 223.0 | 5.14× faster |
| Arguments: std correction | 512 × 3, float64 | 31,105.0 | 6,050.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,640.0 | 6,120.0 | 5.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 4,900.0 | 5.18× faster |
| integer operator.true divide | 3 elements, int64 | 1,084.8 | 208.5 | 5.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,835.0 | 1,890.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 3,004.5 | 577.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,750.0 | 1,100.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,055.0 | 6,090.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,270.0 | 430.0 | 5.28× faster |
| repeat | 3 elements | 1,098.0 | 207.5 | 5.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,055.0 | 6,055.0 | 5.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 220.0 | 5.32× faster |
| fabs | 1,024 elements | 2,742.0 | 514.5 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 845.0 | 5.37× faster |
| Arguments: std dtype | 512 × 3, float64 | 32,930.0 | 6,120.0 | 5.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,350.0 | 5.41× faster |
| array | 1,024 elements | 39,034.0 | 7,172.5 | 5.44× faster |
| 3D vector subtraction | existing row, tuple as left operand | 1,044.2 | 191.8 | 5.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,660.0 | 850.0 | 5.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Array protocol: repr | 1,024 int64 elements | 36,183.0 | 6,577.0 | 5.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,425.0 | 800.0 | 5.53× faster |
| Arguments: unique equal nan | 512 elements | 16,525.0 | 2,970.0 | 5.56× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,400.0 | 1,150.0 | 5.57× faster |
| Array method: sum | 3 elements | 684.8 | 122.7 | 5.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,055.0 | 2,330.0 | 5.60× faster |
| 2D vector cross product | pre-existing rows | 521.3 | 92.8 | 5.62× faster |
| argmax | 3 elements | 1,147.0 | 203.5 | 5.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 1,400.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| meshgrid | two 3-element vectors | 12,838.0 | 2,257.0 | 5.69× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,520.0 | 2,020.0 | 5.70× faster |
| argmin | 3 elements | 1,152.5 | 199.5 | 5.78× faster |
| argsort | 3 elements, non-monotonic | 1,344.5 | 231.5 | 5.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| std | 1,024 elements | 13,746.0 | 2,351.5 | 5.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,730.0 | 1,150.0 | 5.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 700.0 | 5.86× faster |
| integer operator.matmul | 3 elements, int64 | 993.6 | 169.6 | 5.86× faster |
| sum | 1,024 elements | 1,797.4 | 305.1 | 5.89× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 76,410.0 | 12,950.0 | 5.90× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,550.0 | 600.0 | 5.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 1,300.0 | 5.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,380.0 | 9,590.0 | 5.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 700.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,215.0 | 12,860.0 | 6.00× faster |
| nansum | 1,024 elements, finite/NaN | 11,184.0 | 1,859.5 | 6.01× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,375.0 | 560.0 | 6.03× faster |
| zeros like: dtype=bool | 8 elements | 1,330.0 | 220.0 | 6.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,795.0 | 9,520.0 | 6.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,740.0 | 780.0 | 6.08× faster |
| repeat | 1,024 elements | 7,476.0 | 1,227.0 | 6.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,120.0 | 510.0 | 6.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,855.0 | 11,230.0 | 6.13× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,060.0 | 1,150.0 | 6.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,195.0 | 9,715.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=int | 8 elements | 1,310.0 | 210.0 | 6.24× faster |
| around | 3 elements | 1,236.0 | 198.0 | 6.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,200.0 | 6.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,865.0 | 9,705.0 | 6.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,890.0 | 9,540.0 | 6.28× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,760.0 | 9,670.0 | 6.28× faster |
| ravel multi index | 1,024 elements | 6,783.5 | 1,079.5 | 6.28× faster |
| 2D vector addition | existing row, tuple as right operand | 1,177.2 | 186.8 | 6.30× faster |
| zeros like: dtype=bool | 512 elements | 1,390.0 | 220.0 | 6.32× faster |
| zeros like: dtype=int | 512 elements | 1,520.0 | 240.0 | 6.33× faster |
| zeros like: dtype=float | 8 elements | 1,330.0 | 210.0 | 6.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,440.0 | 9,625.0 | 6.38× faster |
| deg2rad | 1,024 elements | 2,130.3 | 331.6 | 6.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,025.0 | 780.0 | 6.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,670.0 | 9,555.0 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,380.0 | 3,130.0 | 6.51× faster |
| Array method: all | 3 elements | 1,384.9 | 212.5 | 6.52× faster |
| zeros like: dtype=float | 512 elements | 1,570.0 | 240.0 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,640.0 | 555.0 | 6.56× faster |
| Output reuse: prod | 512 × 3, float64 | 6,840.0 | 1,040.0 | 6.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| Output reuse: amax | 8 × 3, float64 | 2,385.0 | 360.0 | 6.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,850.0 | 430.0 | 6.63× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,250.0 | 4,100.0 | 6.65× faster |
| radians | 1,024 elements | 2,205.7 | 330.8 | 6.67× faster |
| Array method: mean | 3 elements | 2,545.0 | 380.5 | 6.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| ones | 1,024 elements | 1,261.4 | 187.7 | 6.72× faster |
| argwhere | 1,024 elements | 7,937.1 | 1,180.2 | 6.73× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,060.0 | 750.0 | 6.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,430.0 | 5,220.0 | 6.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,445.0 | 360.0 | 6.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,140.0 | 750.0 | 6.85× faster |
| operator.matmul | 3 elements | 1,005.0 | 146.5 | 6.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,195.0 | 10,370.0 | 6.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,470.0 | 2,980.0 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 400.0 | 6.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,900.0 | 2,300.0 | 6.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,025.0 | 290.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| Array method: any | 1,024 elements | 2,824.5 | 402.0 | 7.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,585.0 | 510.0 | 7.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,170.0 | 735.0 | 7.03× faster |
| inner | 3 elements | 964.5 | 137.0 | 7.04× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,060.0 | 290.0 | 7.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,200.0 | 8,590.0 | 7.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,120.0 | 8,550.0 | 7.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,580.0 | 220.0 | 7.18× faster |
| Output reuse: sum | 8 × 3, float64 | 2,170.0 | 300.0 | 7.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,750.0 | 1,070.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,405.0 | 330.0 | 7.29× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,950.0 | 4,100.0 | 7.30× faster |
| Arguments: unique options | 512 elements | 36,205.0 | 4,950.0 | 7.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,365.0 | 460.0 | 7.32× faster |
| ones like | 3 elements | 1,429.0 | 195.0 | 7.33× faster |
| ones like | 1,024 elements | 1,793.5 | 244.0 | 7.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,445.0 | 8,495.0 | 7.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,285.0 | 990.0 | 7.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,415.0 | 8,450.0 | 7.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,850.0 | 250.0 | 7.40× faster |
| prod | 3 elements | 1,486.5 | 200.0 | 7.43× faster |
| Output reuse: prod | 8 × 3, float64 | 2,090.0 | 280.0 | 7.46× faster |
| zeros like | 1,024 elements | 1,418.8 | 190.0 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 2,100.0 | 7.52× faster |
| indices | 2 × 2 | 2,729.5 | 356.5 | 7.66× faster |
| round | 3 elements | 1,136.1 | 148.3 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,620.0 | 470.0 | 7.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,360.0 | 300.0 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,770.0 | 730.0 | 7.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,980.0 | 7,295.0 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,010.0 | 250.0 | 8.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,840.0 | 720.0 | 8.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,300.0 | 650.0 | 8.15× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,205.0 | 7,015.0 | 8.15× faster |
| ones | 3 elements | 977.2 | 119.6 | 8.17× faster |
| cumsum | 3 elements | 1,626.0 | 198.5 | 8.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,730.0 | 6,990.0 | 8.26× faster |
| isneginf | 3 elements | 1,536.5 | 186.0 | 8.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 351,000.0 | 42,220.0 | 8.31× faster |
| Arguments: interp period | 8 elements | 12,410.0 | 1,490.0 | 8.33× faster |
| linspace | 1,024 elements | 6,288.0 | 751.9 | 8.36× faster |
| mean | 1,024 elements | 3,478.0 | 412.5 | 8.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,805.0 | 685.0 | 8.47× faster |
| random.uniform | 3 elements | 2,182.5 | 256.0 | 8.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,800.0 | 210.0 | 8.57× faster |
| clip | 3 elements | 2,247.8 | 257.7 | 8.72× faster |
| unique: return index | 8 elements | 5,940.0 | 680.0 | 8.74× faster |
| hstack | 3 elements | 1,716.2 | 196.0 | 8.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,880.0 | 6,720.0 | 8.76× faster |
| outer | 3 elements | 2,303.0 | 262.5 | 8.77× faster |
| Output reuse: all | 8 × 3, float64 | 2,370.0 | 270.0 | 8.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,920.0 | 670.0 | 8.84× faster |
| 3D vector dot product | pre-existing rows | 758.4 | 85.8 | 8.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 350.0 | 8.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 350.0 | 8.86× faster |
| zeros like | 3 elements | 1,119.5 | 125.5 | 8.92× faster |
| linspace: dtype=int64 | 8 samples | 6,975.0 | 780.0 | 8.94× faster |
| 2D vector dot product | pre-existing rows | 767.9 | 85.0 | 9.03× faster |
| dot | 3 elements | 740.9 | 81.3 | 9.11× faster |
| diagflat | 32 elements | 5,408.0 | 587.0 | 9.21× faster |
| Output reuse: any | 8 × 3, float64 | 2,410.0 | 260.0 | 9.27× faster |
| tile | 1,024 elements | 3,560.0 | 381.0 | 9.34× faster |
| interp.periodic | 3 elements | 12,109.5 | 1,294.5 | 9.35× faster |
| any | 3 elements | 2,358.5 | 251.5 | 9.38× faster |
| amax | 3 elements | 1,396.1 | 147.7 | 9.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,995.0 | 210.0 | 9.50× faster |
| ptp | 3 elements | 2,616.0 | 273.5 | 9.56× faster |
| linspace: dtype=float64 | 8 samples | 5,990.0 | 620.0 | 9.66× faster |
| diagflat | 3 elements | 4,442.5 | 458.5 | 9.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,900.0 | 9.74× faster |
| amin | 3 elements | 1,415.2 | 144.5 | 9.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,265.0 | 230.0 | 9.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,710.0 | 2,265.0 | 10.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,710.0 | 2,150.0 | 10.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,920.0 | 190.0 | 10.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,945.0 | 2,160.0 | 10.16× faster |
| linspace: dtype=bool | 8 samples | 6,410.0 | 630.0 | 10.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,400.0 | 1,800.0 | 10.22× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,360.0 | 230.0 | 10.26× faster |
| cumprod | 3 elements | 1,500.0 | 145.0 | 10.34× faster |
| Output reuse: all | 512 × 3, float64 | 10,315.0 | 985.0 | 10.47× faster |
| sum | 3 elements | 1,418.2 | 134.1 | 10.58× faster |
| unique: axis=0, return counts | 512 × 2 | 238,225.0 | 22,390.0 | 10.64× faster |
| isposinf | 3 elements | 2,013.0 | 186.5 | 10.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,535.0 | 420.0 | 10.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,485.0 | 410.0 | 10.94× faster |
| squared length | 3 elements | 783.7 | 70.6 | 11.10× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,570.0 | 1,670.0 | 11.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,720.0 | 240.0 | 11.33× faster |
| linspace: endpoint=False | 8 samples | 4,715.0 | 410.0 | 11.50× faster |
| 3D vector squared length | pre-existing rows | 853.2 | 73.8 | 11.56× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,680.0 | 310.0 | 11.87× faster |
| mean | 3 elements | 2,755.0 | 232.0 | 11.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,690.0 | 310.0 | 11.90× faster |
| unique: axis=0, return index | 512 × 2 | 266,910.0 | 22,385.0 | 11.92× faster |
| nansum | 3 elements, finite/NaN | 4,561.5 | 381.0 | 11.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 500.0 | 12.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,650.0 | 1,200.0 | 12.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,650.0 | 1,200.0 | 12.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,600.0 | 1,500.0 | 12.40× faster |
| linspace: retstep=True | 8 samples | 5,460.0 | 440.0 | 12.41× faster |
| 2D vector squared length | pre-existing rows | 906.2 | 72.7 | 12.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,500.0 | 12.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,300.0 | 1,200.0 | 12.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,350.0 | 1,200.0 | 12.79× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 292,900.0 | 22,875.0 | 12.80× faster |
| tile | 3 elements | 2,775.5 | 205.5 | 13.51× faster |
| roll | 1,024 elements | 8,332.0 | 605.0 | 13.77× faster |
| 3D vector length (norm) | pre-existing rows | 1,453.9 | 104.8 | 13.87× faster |
| 3D vector distance | pre-existing rows | 2,170.0 | 152.9 | 14.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| unravel index | 1,024 elements | 16,889.0 | 1,180.5 | 14.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,050.0 | 1,100.0 | 14.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,090.0 | 210.0 | 14.71× faster |
| squared distance | 3 elements | 1,325.4 | 89.8 | 14.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,300.0 | 1,100.0 | 14.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,400.0 | 1,100.0 | 14.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,400.0 | 1,100.0 | 14.91× faster |
| any | 1,024 elements | 4,073.5 | 273.0 | 14.92× faster |
| 2D vector distance | pre-existing rows | 2,275.6 | 152.2 | 14.95× faster |
| 3D vector squared distance | pre-existing rows | 1,393.0 | 92.6 | 15.04× faster |
| distance | 3 elements | 2,283.9 | 151.6 | 15.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,235.0 | 280.0 | 15.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,005.0 | 1,120.0 | 15.18× faster |
| linalg.norm | 3 elements | 1,443.7 | 94.5 | 15.28× faster |
| 2D vector length (norm) | pre-existing rows | 1,488.9 | 97.2 | 15.32× faster |
| 2D vector squared distance | pre-existing rows | 1,418.9 | 90.6 | 15.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 900.0 | 15.78× faster |
| Output reuse: mean | 8 × 3, float64 | 4,765.0 | 300.0 | 15.88× faster |
| all | 3 elements | 2,329.2 | 146.2 | 15.93× faster |
| 3D vector normalization | pre-existing rows | 2,356.1 | 147.6 | 15.96× faster |
| random.randint | 3 elements | 5,130.5 | 319.5 | 16.06× faster |
| argwhere | 3 elements | 2,529.1 | 157.2 | 16.09× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,805.0 | 230.0 | 16.54× faster |
| roll | 3 elements | 7,961.0 | 478.0 | 16.65× faster |
| determinant | 3 × 3 | 3,202.6 | 190.7 | 16.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| 2D vector normalization | pre-existing rows | 2,359.1 | 135.5 | 17.41× faster |
| linalg.det | 3 × 3 | 3,207.0 | 183.2 | 17.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| unique: return counts | 8 elements | 10,570.0 | 590.0 | 17.92× faster |
| normalize | 3 elements | 2,270.2 | 126.3 | 17.97× faster |
| nanmax | 3 elements, finite/NaN | 3,108.5 | 171.5 | 18.13× faster |
| nanmin | 3 elements, finite/NaN | 3,133.5 | 172.0 | 18.22× faster |
| Output reuse: std | 8 × 3, float64 | 12,190.0 | 665.0 | 18.33× faster |
| Output reuse: var | 8 × 3, float64 | 11,770.0 | 640.0 | 18.39× faster |
| Output reuse: any | 512 × 3, float64 | 9,750.0 | 520.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 800.0 | 19.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,250.0 | 800.0 | 19.06× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,890.0 | 300.0 | 19.63× faster |
| linspace | 3 elements | 4,989.1 | 253.8 | 19.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,245.0 | 950.0 | 21.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,575.0 | 260.0 | 21.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,200.0 | 700.0 | 21.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,050.0 | 600.0 | 21.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,200.0 | 650.0 | 21.85× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,400.0 | 700.0 | 22.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,900.0 | 600.0 | 23.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,000.0 | 600.0 | 23.33× faster |
| Arguments: unique equal nan | 8 elements | 11,245.0 | 480.0 | 23.43× faster |
| Arguments: var correction | 8 × 3, float64 | 12,505.0 | 525.0 | 23.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,680.0 | 520.0 | 24.38× faster |
| Array protocol: contains | 3 int64 elements | 1,773.4 | 70.8 | 25.05× faster |
| Arguments: unique options | 8 elements | 21,690.0 | 850.0 | 25.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,385.0 | 490.0 | 27.32× faster |
| unique | 3 elements | 7,500.0 | 272.7 | 27.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,730.0 | 460.0 | 27.67× faster |
| Arguments: std correction | 8 × 3, float64 | 13,195.0 | 460.0 | 28.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,210.0 | 450.0 | 29.36× faster |
| isclose | 3 elements | 16,677.0 | 492.5 | 33.86× faster |
| std | 3 elements | 11,665.0 | 326.0 | 35.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 49,935.0 | 1,040.0 | 48.01× faster |
| unique: axis=0, return index | 8 × 2 | 35,230.0 | 710.0 | 49.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,745.0 | 1,010.0 | 54.20× faster |
| unique: axis=0, return counts | 8 × 2 | 42,660.0 | 710.0 | 60.08× faster |
| allclose | 3 elements | 19,748.0 | 295.0 | 66.94× faster |
| cross | 3 elements | 19,672.0 | 147.4 | 133.46× faster |
| 3D vector cross product | pre-existing rows | 20,306.0 | 150.6 | 134.83× faster |
| Array protocol: repr | 3 int64 elements | 23,731.5 | 106.9 | 222.00× faster |
| coplanar | 4 points | 24,954.0 | 72.5 | 344.19× faster |
| coplanar | 1,024 points | 1,493,962.0 | 2,296.5 | 650.54× faster |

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
