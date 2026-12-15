# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 13:08 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1884/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.55× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,296.0 | 4,826.0 | 3.72× slower |
| minimum **NumPy wins** | 1,024 elements | 792.6 | 2,889.1 | 3.65× slower |
| maximum **NumPy wins** | 1,024 elements | 829.5 | 2,817.0 | 3.40× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 830.0 | 2,660.0 | 3.20× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 2,710.0 | 3.11× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 840.0 | 2,610.0 | 3.11× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 2,650.0 | 3.08× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,460.0 | 4,370.0 | 2.99× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,480.0 | 4,340.0 | 2.93× slower |
| floor **NumPy wins** | 1,024 elements | 701.2 | 1,997.0 | 2.85× slower |
| argmax **NumPy wins** | 1,024 elements | 1,258.5 | 3,559.5 | 2.83× slower |
| ceil **NumPy wins** | 1,024 elements | 715.1 | 1,802.9 | 2.52× slower |
| fmin.different **NumPy wins** | 1,024 elements | 803.5 | 1,986.0 | 2.47× slower |
| trunc **NumPy wins** | 1,024 elements | 767.5 | 1,838.5 | 2.40× slower |
| fmax **NumPy wins** | 1,024 elements | 858.5 | 1,983.0 | 2.31× slower |
| fmin **NumPy wins** | 1,024 elements | 881.0 | 1,993.0 | 2.26× slower |
| rint **NumPy wins** | 1,024 elements | 759.0 | 1,602.5 | 2.11× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,525.0 | 3,020.0 | 1.98× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,410.0 | 2,790.0 | 1.98× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,100.0 | 1.95× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,440.0 | 2,790.0 | 1.94× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,500.0 | 2,820.0 | 1.88× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,520.0 | 2,825.0 | 1.86× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,000.0 | 1.82× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 730.0 | 1,260.0 | 1.73× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,590.0 | 2,680.0 | 1.69× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,600.0 | 1.64× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 690.0 | 1,120.0 | 1.62× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,686.0 | 4,225.5 | 1.57× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,500.0 | 1.52× slower |
| Array method: min **NumPy wins** | 1,024 elements | 880.2 | 1,309.5 | 1.49× slower |
| Array method: max **NumPy wins** | 1,024 elements | 867.1 | 1,267.2 | 1.46× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,210.5 | 3,206.5 | 1.45× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,650.0 | 2,270.0 | 1.38× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,745.0 | 6,480.0 | 1.37× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,830.0 | 3,860.0 | 1.36× slower |
| logical and **NumPy wins** | 1,024 elements | 1,611.5 | 2,138.7 | 1.33× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 740.0 | 980.0 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,294.7 | 4,304.2 | 1.31× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,250.0 | 6,750.0 | 1.29× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 680.0 | 860.0 | 1.26× slower |
| equal **NumPy wins** | 1,024 elements | 733.1 | 926.2 | 1.26× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 7,050.0 | 1.26× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,180.5 | 18,958.5 | 1.25× slower |
| isinf **NumPy wins** | 1,024 elements | 753.5 | 941.0 | 1.25× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,800.0 | 12,100.0 | 1.23× slower |
| not equal **NumPy wins** | 1,024 elements | 684.4 | 840.9 | 1.23× slower |
| sign **NumPy wins** | 1,024 elements | 1,586.3 | 1,934.2 | 1.22× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,639.0 | 25,119.0 | 1.22× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 6,200.0 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,360.0 | 1,650.0 | 1.21× slower |
| log1p **NumPy wins** | 1,024 elements | 7,442.0 | 8,986.0 | 1.21× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,610.0 | 12,770.0 | 1.20× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,970.0 | 11,890.0 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,300.0 | 1.19× slower |
| logical or **NumPy wins** | 1,024 elements | 1,622.4 | 1,917.0 | 1.18× slower |
| isnan **NumPy wins** | 1,024 elements | 732.5 | 863.5 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,250.0 | 23,650.0 | 1.17× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,540.0 | 9,965.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 6,050.0 | 1.16× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,135.0 | 4,810.0 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 5,000.0 | 1.16× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,750.0 | 5,500.0 | 1.16× slower |
| true divide **NumPy wins** | 1,024 elements | 981.8 | 1,123.4 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 5,600.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 24,100.0 | 1.14× slower |
| arctan **NumPy wins** | 1,024 elements | 5,865.0 | 6,458.0 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| round **NumPy wins** | 1,024 elements | 1,511.6 | 1,652.4 | 1.09× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 4,800.0 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 1,026.9 | 1,114.2 | 1.09× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,283.1 | 1,389.9 | 1.08× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 4,000.0 | 1.08× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,570.0 | 7,080.0 | 1.08× slower |
| sqrt out **NumPy wins** | 512 elements | 790.0 | 850.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,050.0 | 23,700.0 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 23,400.0 | 1.07× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,450.0 | 10,130.0 | 1.07× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,875.0 | 19,010.0 | 1.06× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 7,968.5 | 8,468.6 | 1.06× slower |
| log **NumPy wins** | 1,024 elements | 5,445.0 | 5,785.0 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,700.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,900.0 | 1.05× slower |
| isfinite **NumPy wins** | 1,024 elements | 757.5 | 793.5 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,600.0 | 9,000.0 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 4,300.0 | 4,500.0 | 1.05× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,110.9 | 8,485.1 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,370.0 | 21,290.0 | 1.05× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,170.0 | 8,510.0 | 1.04× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 7,955.6 | 8,277.4 | 1.04× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,010.0 | 3,115.0 | 1.03× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,310.0 | 23,085.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 90.5 | 93.5 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 7,000.0 | 1.03× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,575.0 | 6,735.0 | 1.02× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,450.0 | 8,650.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 9,500.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 5,600.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.5 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,300.0 | 1.02× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,774.0 | 7,874.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 14,526.0 | 14,654.0 | 1.01× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 72,280.0 | 72,815.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.6 | 1.00× slower |
| around **NumPy wins** | 1,024 elements | 1,711.0 | 1,713.5 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 6,007.5 | 6,011.5 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,700.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 5,000.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 6,200.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Output reuse: right shift | 512 × 3, int64 | 1,670.0 | 1,660.0 | 1.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,240.0 | 73,550.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 6,900.0 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 5,000.0 | 1.02× faster |
| Output reuse: equal | 512 × 3, float64 | 975.0 | 955.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,900.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 3,800.0 | 1.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,072.0 | 24,380.5 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 19,600.0 | 1.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,350.0 | 3,250.0 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 53.5 | 51.7 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,950.0 | 8,600.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 9,000.0 | 1.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 4,400.0 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,400.0 | 19,500.0 | 1.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 1,405.0 | 1.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 19,600.0 | 1.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,900.0 | 1.05× faster |
| integer negative | 1,024 elements, int64 | 647.0 | 614.8 | 1.05× faster |
| signbit | 1,024 elements | 662.5 | 624.5 | 1.06× faster |
| Array method: tolist | 3 elements | 130.5 | 122.7 | 1.06× faster |
| Array method: tobytes | 3 elements | 100.2 | 93.8 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 5,200.0 | 1.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 6,500.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 327.9 | 304.4 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,800.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 19,400.0 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,356.1 | 8,631.9 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,500.0 | 1.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,500.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 18,950.0 | 1.09× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 890.0 | 1.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 6,400.0 | 1.09× faster |
| integer divmod | 1,024 elements, int64 | 9,056.8 | 8,255.2 | 1.10× faster |
| ptp | 1,024 elements | 2,911.5 | 2,651.5 | 1.10× faster |
| round.decimals | 1,024 elements | 4,214.5 | 3,833.5 | 1.10× faster |
| greater | 1,024 elements | 727.7 | 661.1 | 1.10× faster |
| hypot | 1,024 elements | 5,451.6 | 4,950.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 19,150.0 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 4,900.0 | 1.10× faster |
| less | 1,024 elements | 732.2 | 663.5 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 19,200.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,210.0 | 72,170.0 | 1.11× faster |
| bincount | 1,024 elements | 1,581.0 | 1,419.0 | 1.11× faster |
| integer equal | 1,024 elements, int64 | 734.1 | 658.8 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,250.0 | 19,000.0 | 1.12× faster |
| Output reuse: greater | 512 × 3, float64 | 955.0 | 850.0 | 1.12× faster |
| logical not | 1,024 elements | 1,196.6 | 1,064.9 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,277.5 | 77,564.5 | 1.13× faster |
| around.decimals | 1,024 elements | 4,162.5 | 3,695.0 | 1.13× faster |
| exp | 1,024 elements | 5,432.0 | 4,820.0 | 1.13× faster |
| interp | 1,024 elements | 7,739.0 | 6,844.5 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 7,740.0 | 6,830.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 16,651.0 | 14,689.0 | 1.13× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 800.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,638.5 | 59,426.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 259.7 | 227.2 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,720.0 | 66,030.0 | 1.15× faster |
| arctan2 | 1,024 elements | 13,561.5 | 11,824.0 | 1.15× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,290.0 | 73,350.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 770.0 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 765.1 | 654.1 | 1.17× faster |
| integer operator.negative | 1,024 elements, int64 | 703.7 | 601.5 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 450.0 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,710.0 | 6,490.0 | 1.19× faster |
| integer less | 1,024 elements, int64 | 777.2 | 651.3 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 786.8 | 659.3 | 1.19× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 3,300.0 | 1.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 910.0 | 760.0 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,530.0 | 11,260.0 | 1.20× faster |
| integer less equal | 1,024 elements, int64 | 796.4 | 658.5 | 1.21× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,950.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,700.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.0 | 166.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,600.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,690.0 | 11,240.0 | 1.22× faster |
| expm1 | 1,024 elements | 6,291.0 | 5,146.5 | 1.22× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,325.0 | 19,895.0 | 1.22× faster |
| vecdot | 1,024 elements | 943.5 | 770.0 | 1.23× faster |
| integer greater equal | 1,024 elements, int64 | 795.9 | 649.5 | 1.23× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,335.0 | 2,720.0 | 1.23× faster |
| integer operator.not equal | 1,024 elements, int64 | 770.6 | 628.3 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,077.0 | 49,480.5 | 1.23× faster |
| less equal | 1,024 elements | 720.2 | 582.7 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,900.0 | 7,200.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 246.5 | 198.5 | 1.24× faster |
| Array method: transpose | 3 elements | 248.5 | 200.0 | 1.24× faster |
| greater equal | 1,024 elements | 727.2 | 584.6 | 1.24× faster |
| floor divide | 1,024 elements | 15,102.0 | 12,120.0 | 1.25× faster |
| sin out | 512 elements | 3,020.0 | 2,420.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,750.0 | 18,200.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 4,400.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Output reuse: power | 512 × 3, float64 | 28,130.0 | 22,450.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 3,500.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,950.0 | 17,400.0 | 1.26× faster |
| clip | 1,024 elements | 2,671.5 | 2,116.4 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,750.0 | 18,000.0 | 1.26× faster |
| random.uniform | 1,024 elements | 10,050.0 | 7,949.0 | 1.26× faster |
| amin | 1,024 elements | 1,588.5 | 1,256.4 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,400.0 | 1.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,500.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 4,400.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| pow | 1,024 elements | 17,503.0 | 13,675.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,200.0 | 17,300.0 | 1.28× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,340.0 | 7,270.0 | 1.28× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 1,730.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,800.0 | 16,900.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,100.0 | 1.29× faster |
| power | 1,024 elements | 17,533.0 | 13,583.0 | 1.29× faster |
| amax | 1,024 elements | 1,593.9 | 1,234.5 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 17,500.0 | 1.30× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,610.0 | 2,010.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,100.0 | 17,700.0 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 845.1 | 647.1 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,100.0 | 16,900.0 | 1.31× faster |
| integer floor divide | 1,024 elements, int64 | 7,878.1 | 6,024.2 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 7,100.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 7,100.0 | 1.31× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 870.0 | 1.31× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 380.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 849.8 | 645.8 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,500.0 | 7,200.0 | 1.32× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,200.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,850.0 | 6,700.0 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,800.0 | 1.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,505.0 | 21,435.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,300.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 4,800.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 168.0 | 125.5 | 1.34× faster |
| operator.floordiv | 1,024 elements | 7,905.1 | 5,872.3 | 1.35× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,760.0 | 9,460.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,700.0 | 1.35× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 370.0 | 1.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,050.0 | 4,470.0 | 1.35× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,200.0 | 7,500.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 6,900.0 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,400.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 7,400.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,500.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,200.0 | 1.38× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,475.0 | 18,445.0 | 1.38× faster |
| sinh | 1,024 elements | 8,670.0 | 6,275.5 | 1.38× faster |
| integer operator.greater equal | 1,024 elements, int64 | 874.1 | 632.5 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 890.8 | 644.4 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,100.0 | 1.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 12,100.0 | 1.40× faster |
| integer operator.greater | 1,024 elements, int64 | 880.0 | 629.0 | 1.40× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 370.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 8,600.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 13,200.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 340.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 13,200.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,530.0 | 4,590.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,750.0 | 12,450.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 4,600.0 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 12,400.0 | 1.44× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 8,700.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 14,150.0 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,610.0 | 1,810.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 3,500.0 | 1.44× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 14,600.0 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| count nonzero | 1,024 elements | 1,028.0 | 705.0 | 1.46× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 850.0 | 1.46× faster |
| power | 3 elements | 470.7 | 322.4 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 6,300.0 | 1.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 14,650.0 | 1.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,700.0 | 3,900.0 | 1.46× faster |
| copysign | 1,024 elements | 2,770.0 | 1,894.5 | 1.46× faster |
| pow | 3 elements | 472.0 | 322.6 | 1.46× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,660.0 | 4,550.0 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| float64 | scalar 1,024 | 133.5 | 91.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,700.0 | 14,100.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 10,200.0 | 1.47× faster |
| float64 | scalar 3 | 134.0 | 91.0 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,470.0 | 4,390.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| Array method: reshape | 1,024 elements | 219.1 | 147.5 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,800.0 | 13,300.0 | 1.49× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 960.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,900.0 | 13,300.0 | 1.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.0 | 15,100.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,450.0 | 4,300.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,800.0 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 555.0 | 370.0 | 1.50× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,900.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 14,750.0 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,265.0 | 830.0 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 850.0 | 1.53× faster |
| random.seed | seed value | 1,594.5 | 1,042.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 4,300.0 | 1.53× faster |
| integer maximum | 1,024 elements, int64 | 789.0 | 513.5 | 1.54× faster |
| right shift | 1,024 elements | 1,880.0 | 1,223.0 | 1.54× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 10,200.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,850.0 | 2,500.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,500.0 | 1.54× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,580.0 | 1,670.0 | 1.54× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,860.0 | 1,850.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 4,700.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,750.0 | 3,700.0 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| log2 | 1,024 elements | 8,867.5 | 5,692.5 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,400.0 | 1.56× faster |
| fromiter | 1,024 elements | 19,051.0 | 12,220.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 11,500.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,490.0 | 950.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,200.0 | 14,150.0 | 1.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 430.5 | 273.2 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 930.0 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,350.0 | 1.58× faster |
| Arguments: fromiter count | 512 Python integers | 8,840.0 | 5,575.0 | 1.59× faster |
| iterable | 1,024 elements | 137.5 | 86.5 | 1.59× faster |
| Array method: ravel | 3 elements | 148.7 | 93.4 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,005.0 | 3,770.0 | 1.59× faster |
| iterable | 3 elements | 137.0 | 86.0 | 1.59× faster |
| mod | 3 elements | 457.6 | 287.2 | 1.59× faster |
| operator.right shift | 1,024 elements | 1,983.1 | 1,243.2 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,350.0 | 2,100.0 | 1.60× faster |
| empty | 3 elements | 183.2 | 114.8 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| integer minimum | 1,024 elements, int64 | 807.0 | 503.9 | 1.60× faster |
| Array method: ravel | 1,024 elements | 149.1 | 92.9 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,650.0 | 6,000.0 | 1.61× faster |
| arange | 1,024 elements | 768.0 | 477.4 | 1.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 8,800.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,600.0 | 14,000.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,774.0 | 1,097.0 | 1.62× faster |
| atleast 1d | 3 elements | 302.5 | 187.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 16,000.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,800.0 | 4,200.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 301.5 | 186.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.0 | 16,100.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 2,800.0 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 12,300.0 | 1.63× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,942.1 | 2,424.2 | 1.63× faster |
| random.randint | 1,024 elements | 13,526.5 | 8,309.5 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,205.0 | 740.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.0 | 16,250.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 410.0 | 250.0 | 1.64× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,620.0 | 8,290.0 | 1.64× faster |
| invert | 1,024 elements | 1,018.8 | 619.8 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,950.0 | 13,300.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,450.0 | 3,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,200.0 | 15,850.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,600.0 | 1.65× faster |
| bitwise not | 1,024 elements | 1,020.0 | 616.1 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 3,050.0 | 1.66× faster |
| subtract | 1,024 elements | 759.6 | 458.7 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,900.0 | 13,200.0 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 8,800.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,400.0 | 15,300.0 | 1.66× faster |
| bitwise invert | 1,024 elements | 1,022.5 | 615.7 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 2,800.0 | 1.66× faster |
| multiply | 3 elements | 418.6 | 251.6 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 15,250.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 11,500.0 | 1.67× faster |
| subtract | 3 elements | 419.6 | 250.9 | 1.67× faster |
| Output reuse: stack | 512 × 3, float64 | 7,610.0 | 4,550.0 | 1.67× faster |
| remainder | 3 elements | 461.9 | 276.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,590.0 | 950.0 | 1.67× faster |
| sin | 1,024 elements | 4,200.3 | 2,502.6 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 13,450.0 | 1.68× faster |
| Array method: reshape | 3 elements | 221.3 | 131.7 | 1.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,000.0 | 2,380.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,650.0 | 15,250.0 | 1.68× faster |
| integer operator.invert | 1,024 elements, int64 | 1,058.6 | 629.1 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 15,300.0 | 1.69× faster |
| diagonal | 32 × 32 | 720.5 | 427.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 845.0 | 500.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 710.0 | 420.0 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 12,000.0 | 1.69× faster |
| add | 3 elements | 426.3 | 251.8 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,690.4 | 3,948.3 | 1.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,545.0 | 15,075.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 4,600.0 | 1.70× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,600.0 | 3,300.0 | 1.70× faster |
| negative | 1,024 elements | 653.2 | 384.8 | 1.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,375.0 | 810.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,300.0 | 4,300.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 13,400.0 | 1.70× faster |
| bitwise and | 1,024 elements | 1,111.7 | 652.7 | 1.70× faster |
| flip | 3 elements | 460.0 | 270.0 | 1.70× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,690.0 | 990.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| multiply | 1,024 elements | 789.5 | 461.9 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 620.0 | 1.71× faster |
| flip | 1,024 elements | 474.0 | 277.0 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,645.0 | 960.0 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,626.5 | 949.2 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,400.0 | 1.71× faster |
| diagonal | 1 × 3 | 713.5 | 415.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,800.0 | 5,700.0 | 1.72× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,345.0 | 14,730.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,050.0 | 12,800.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,650.0 | 11,400.0 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| var | 1,024 elements | 10,944.5 | 6,321.5 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,950.0 | 10,900.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,300.0 | 1.74× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 3,559.5 | 2,045.2 | 1.74× faster |
| Arguments: transpose axes | 512 × 3, float64 | 505.0 | 290.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 12,800.0 | 1.74× faster |
| nvarray | 3 elements | 187.0 | 107.3 | 1.74× faster |
| unique | 1,024 elements | 13,973.0 | 8,013.0 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 3,350.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| bitwise or | 1,024 elements | 1,200.5 | 685.5 | 1.75× faster |
| frombuffer.writable | 3 elements | 279.5 | 159.5 | 1.75× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 590.0 | 1.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,780.0 | 2,710.0 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 285.0 | 161.5 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| zeros | 3 elements | 181.6 | 102.5 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,850.0 | 3,300.0 | 1.77× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 530.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,550.0 | 2,000.0 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,200.0 | 1.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,150.0 | 14,100.0 | 1.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,530.0 | 14,860.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| sin out | 8 elements | 420.0 | 235.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,700.0 | 10,450.0 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 950.0 | 1.79× faster |
| squeeze | 1 × 3 | 357.5 | 199.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,500.0 | 5,300.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 255.0 | 1.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 1,800.0 | 1.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,550.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,557.9 | 1,415.8 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,600.0 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,561.8 | 1,416.3 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| frombuffer | 3 elements | 287.5 | 158.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 5,400.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| floor divide | 3 elements | 471.4 | 259.7 | 1.82× faster |
| fmin | 3 elements | 469.5 | 258.5 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 450.0 | 1.82× faster |
| zeros | 1,024 elements | 319.7 | 175.4 | 1.82× faster |
| ndim | 3 elements | 204.5 | 112.0 | 1.83× faster |
| frombuffer | 1,024 elements | 283.5 | 155.0 | 1.83× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 410.0 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 410.0 | 1.83× faster |
| ndim | 1,024 elements | 204.0 | 111.5 | 1.83× faster |
| add | 1,024 elements | 777.2 | 424.7 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,004.2 | 547.9 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 300.0 | 1.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,616.6 | 1,424.9 | 1.84× faster |
| abs | 1,024 elements | 712.5 | 387.7 | 1.84× faster |
| fabs | 3 elements | 386.0 | 210.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| trunc | 3 elements | 399.0 | 215.5 | 1.85× faster |
| normalize | 1,024 elements | 3,256.2 | 1,757.7 | 1.85× faster |
| absolute | 1,024 elements | 712.2 | 384.3 | 1.85× faster |
| size | 1,024 elements | 240.0 | 129.5 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| expm1 | 3 elements | 401.5 | 216.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,150.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,050.0 | 5,400.0 | 1.86× faster |
| Arguments: transpose axes | 8 × 3, float64 | 540.0 | 290.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,500.0 | 5,100.0 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,570.0 | 14,795.0 | 1.86× faster |
| divide | 3 elements | 422.9 | 226.8 | 1.86× faster |
| interp.periodic | 1,024 elements | 50,763.0 | 27,182.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| fmax | 3 elements | 458.5 | 243.5 | 1.88× faster |
| size | 3 elements | 243.0 | 129.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 370.0 | 1.89× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,237.3 | 652.3 | 1.90× faster |
| copysign | 3 elements | 437.5 | 230.5 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,025.0 | 6,860.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 205.0 | 1.90× faster |
| integer absolute | 1,024 elements, int64 | 1,107.2 | 581.9 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,100.0 | 1.90× faster |
| true divide | 3 elements | 410.5 | 215.5 | 1.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 1,590.0 | 1.91× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,270.0 | 1,190.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 3,800.0 | 1.91× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,950.0 | 3,100.0 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| empty like | 3 elements | 334.0 | 173.0 | 1.93× faster |
| fromiter | 3 elements | 688.5 | 356.5 | 1.93× faster |
| cos | 1,024 elements | 4,221.4 | 2,179.9 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| square | 3 elements | 402.5 | 207.0 | 1.94× faster |
| sinh | 3 elements | 404.0 | 207.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| nvarray | 1,024 elements | 324.7 | 166.2 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 467.7 | 239.1 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,400.0 | 1.96× faster |
| isscalar | 1,024 elements | 629.0 | 320.5 | 1.96× faster |
| var | 3 elements | 9,562.5 | 4,872.0 | 1.96× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,300.0 | 13,900.0 | 1.96× faster |
| Array protocol: pickle | 3 int64 elements | 5,528.6 | 2,809.2 | 1.97× faster |
| isscalar | 3 elements | 634.5 | 321.5 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 1,050.0 | 530.0 | 1.98× faster |
| concatenate | 3 elements | 795.0 | 399.0 | 1.99× faster |
| array equal | 1,024 elements | 2,270.5 | 1,138.5 | 1.99× faster |
| 3D vector addition | pre-existing rows | 467.0 | 233.9 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| left shift | 1,024 elements | 1,642.7 | 819.8 | 2.00× faster |
| empty | 1,024 elements | 236.8 | 118.1 | 2.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,950.0 | 7,450.0 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 464.5 | 230.2 | 2.02× faster |
| bitwise xor | 1,024 elements | 1,125.6 | 557.4 | 2.02× faster |
| 2D vector addition | pre-existing rows | 473.1 | 233.6 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,600.0 | 2.03× faster |
| arctan | 3 elements | 401.5 | 198.0 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,000.0 | 2.03× faster |
| remainder | 1,024 elements | 14,550.0 | 7,171.8 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,100.0 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 481.2 | 236.7 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 7,800.0 | 2.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 7,800.0 | 2.04× faster |
| arcsin | 3 elements | 414.0 | 203.0 | 2.04× faster |
| atleast 2d | 3 elements | 559.0 | 274.0 | 2.04× faster |
| array | 3 elements | 370.9 | 181.8 | 2.04× faster |
| mod | 1,024 elements | 14,619.0 | 7,159.3 | 2.04× faster |
| degrees | 3 elements | 380.3 | 186.1 | 2.04× faster |
| log | 3 elements | 412.0 | 201.5 | 2.04× faster |
| atleast 2d | 1,024 elements | 559.5 | 273.5 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| log10 | 3 elements | 403.5 | 197.0 | 2.05× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,815.0 | 1,860.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,950.0 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,115.0 | 6,390.0 | 2.05× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,080.5 | 526.3 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 800.0 | 2.06× faster |
| Arguments: take clip | 8 × 3, float64 | 1,260.0 | 610.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,400.0 | 8,900.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| exp | 3 elements | 404.5 | 195.5 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,630.0 | 2,720.0 | 2.07× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,520.0 | 2,180.0 | 2.07× faster |
| 2D vector subtraction | pre-existing rows | 479.2 | 231.1 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,700.0 | 2.07× faster |
| bincount | 3 elements | 426.5 | 205.5 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,650.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,400.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,105.0 | 530.0 | 2.08× faster |
| log2 | 3 elements | 413.0 | 198.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| rint | 3 elements | 400.5 | 191.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,320.0 | 630.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,100.0 | 2.10× faster |
| Array method: copy | 3 elements | 283.9 | 135.2 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,800.0 | 2.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,850.0 | 880.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 2,850.0 | 2.11× faster |
| sqrt out | 8 elements | 390.0 | 185.0 | 2.11× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 780.0 | 370.0 | 2.11× faster |
| concatenate | 1,024 elements | 1,292.0 | 612.5 | 2.11× faster |
| rad2deg | 3 elements | 384.7 | 182.3 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| square | 1,024 elements | 742.5 | 350.5 | 2.12× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| integer multiply | 1,024 elements, int64 | 1,185.4 | 557.4 | 2.13× faster |
| fmin.different | 3 elements | 423.5 | 199.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| deg2rad | 3 elements | 384.1 | 180.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,950.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| logical xor | 3 elements | 447.3 | 208.8 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| matmul | 1,024 elements | 994.8 | 464.1 | 2.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| prod | 1,024 elements | 2,547.0 | 1,183.5 | 2.15× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,450.0 | 2,530.0 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,935.0 | 2,290.0 | 2.16× faster |
| radians | 3 elements | 384.4 | 178.3 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| operator.left shift | 1,024 elements | 1,724.3 | 798.8 | 2.16× faster |
| where(condition): 1d | 512 elements | 1,890.0 | 875.0 | 2.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,920.0 | 1,350.0 | 2.16× faster |
| maximum | 3 elements | 448.4 | 207.3 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,200.0 | 8,400.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 12,100.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| log1p | 3 elements | 439.5 | 202.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,200.0 | 12,000.0 | 2.18× faster |
| arcsinh | 3 elements | 436.5 | 199.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,150.0 | 2.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,570.0 | 11,215.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,200.0 | 2.20× faster |
| array equiv | 1,024 elements | 2,763.0 | 1,257.5 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 434.0 | 197.4 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 440.3 | 198.5 | 2.22× faster |
| array split | 1,024 elements | 6,603.0 | 2,975.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,200.0 | 11,800.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| Array method: flatten | 3 elements | 285.4 | 128.1 | 2.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,630.0 | 730.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,150.0 | 11,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 340.0 | 2.24× faster |
| logical or | 3 elements | 463.0 | 206.9 | 2.24× faster |
| Array method: astype | 1,024 elements | 1,035.1 | 462.2 | 2.24× faster |
| cumprod | 1,024 elements | 5,585.8 | 2,486.4 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 2,600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,665.0 | 740.0 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 5,000.0 | 2.26× faster |
| integer mod | 3 elements, int64 | 449.1 | 198.7 | 2.26× faster |
| dot | 1,024 elements | 800.1 | 353.6 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 300.0 | 2.27× faster |
| empty like | 1,024 elements | 378.5 | 166.5 | 2.27× faster |
| isneginf | 1,024 elements | 2,371.0 | 1,042.5 | 2.27× faster |
| isnan | 3 elements | 442.5 | 194.5 | 2.28× faster |
| left shift | 3 elements | 429.3 | 188.6 | 2.28× faster |
| operator.xor | 1,024 elements | 1,246.3 | 547.4 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 980.0 | 430.0 | 2.28× faster |
| logical and | 3 elements | 456.3 | 199.7 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| isinf | 3 elements | 439.0 | 191.5 | 2.29× faster |
| bitwise xor | 3 elements | 427.8 | 186.6 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 340.0 | 2.29× faster |
| integer power | 3 elements, int64 | 410.7 | 179.0 | 2.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,228.7 | 535.5 | 2.29× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 11,100.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,500.0 | 11,100.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,500.0 | 11,100.0 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 645.0 | 280.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,800.0 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,650.0 | 11,100.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 412.9 | 178.6 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| isfinite | 3 elements | 444.5 | 192.0 | 2.32× faster |
| integer less | 3 elements, int64 | 415.3 | 179.3 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,150.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,350.0 | 3,600.0 | 2.32× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,730.0 | 1,605.0 | 2.32× faster |
| split | 1,024 elements | 7,192.0 | 3,091.5 | 2.33× faster |
| tan | 3 elements | 392.0 | 168.5 | 2.33× faster |
| integer greater | 3 elements, int64 | 418.6 | 179.8 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 418.7 | 179.3 | 2.34× faster |
| integer not equal | 3 elements, int64 | 421.1 | 180.2 | 2.34× faster |
| integer equal | 3 elements, int64 | 421.1 | 179.8 | 2.34× faster |
| right shift | 3 elements | 418.1 | 178.5 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 1,600.0 | 2.34× faster |
| nanmax | 1,024 elements, finite/NaN | 3,271.5 | 1,395.0 | 2.35× faster |
| integer less equal | 3 elements, int64 | 420.6 | 179.2 | 2.35× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 700.0 | 2.36× faster |
| less equal | 3 elements | 455.7 | 192.8 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,117.1 | 895.6 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 467.6 | 196.5 | 2.38× faster |
| integer add | 3 elements, int64 | 407.9 | 171.3 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 7,300.0 | 2.38× faster |
| arctan2 | 3 elements | 470.6 | 197.3 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 180.0 | 2.39× faster |
| Array method: astype | 3 elements | 384.3 | 160.8 | 2.39× faster |
| signbit | 3 elements | 403.5 | 168.5 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,137.1 | 891.8 | 2.40× faster |
| sin | 3 elements | 395.1 | 164.8 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| not equal | 3 elements | 436.2 | 181.1 | 2.41× faster |
| greater | 3 elements | 455.4 | 189.0 | 2.41× faster |
| equal | 3 elements | 460.2 | 190.5 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 3,100.0 | 2.42× faster |
| column stack | 1,024 elements | 3,457.0 | 1,428.0 | 2.42× faster |
| cos | 3 elements | 390.1 | 161.1 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| less | 3 elements | 460.7 | 189.7 | 2.43× faster |
| Output reuse: concatenate | 8 × 3, float64 | 950.0 | 390.0 | 2.44× faster |
| bitwise and | 3 elements | 432.7 | 177.5 | 2.44× faster |
| operator.divmod | 3 elements | 1,189.3 | 487.5 | 2.44× faster |
| greater equal | 3 elements | 460.8 | 188.3 | 2.45× faster |
| integer multiply | 3 elements, int64 | 426.2 | 173.9 | 2.45× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,232.7 | 502.7 | 2.45× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,375.0 | 560.0 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 473.2 | 192.5 | 2.46× faster |
| count nonzero | 3 elements | 302.5 | 123.0 | 2.46× faster |
| bitwise or | 3 elements | 446.9 | 181.6 | 2.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| hypot | 3 elements | 440.1 | 178.1 | 2.47× faster |
| linspace: dtype=int64 | 512 samples | 7,890.0 | 3,190.0 | 2.47× faster |
| round.decimals | 3 elements | 2,713.5 | 1,096.0 | 2.48× faster |
| copy | 3 elements | 502.0 | 202.5 | 2.48× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 7,500.0 | 2.48× faster |
| tan | 1,024 elements | 6,017.8 | 2,424.8 | 2.48× faster |
| integer divmod | 3 elements, int64 | 1,073.3 | 432.3 | 2.48× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 7,000.0 | 2.49× faster |
| array split | 3 elements | 5,710.0 | 2,294.5 | 2.49× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 265.0 | 2.49× faster |
| floor | 3 elements | 395.3 | 158.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| minimum | 3 elements | 427.4 | 170.9 | 2.50× faster |
| operator.matmul | 1,024 elements | 1,034.5 | 413.0 | 2.50× faster |
| integer subtract | 3 elements, int64 | 430.2 | 170.8 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| squeeze | 1 × 16 × 64 | 358.5 | 142.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,050.0 | 2,000.0 | 2.52× faster |
| transpose | 1 × 3 | 392.0 | 155.0 | 2.53× faster |
| ceil | 3 elements | 401.0 | 158.4 | 2.53× faster |
| split | 3 elements | 6,349.0 | 2,505.5 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,050.0 | 2.54× faster |
| arccos | 3 elements | 402.6 | 158.7 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,600.0 | 2.54× faster |
| integer operator.power | 1,024 elements, int64 | 2,231.8 | 878.7 | 2.54× faster |
| indices | 32 × 32 | 3,915.5 | 1,539.0 | 2.54× faster |
| Array method: flatten | 1,024 elements | 513.9 | 201.9 | 2.55× faster |
| arange | 3 elements | 449.8 | 176.3 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,680.0 | 1,440.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 8,950.0 | 3,500.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,700.0 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| squared distance | 1,024 elements | 1,822.4 | 711.4 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| around.decimals | 3 elements | 2,817.5 | 1,097.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| nonzero | 1,024 elements | 4,476.5 | 1,733.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| inner | 1,024 elements | 1,045.0 | 404.5 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 3,211.0 | 1,222.5 | 2.63× faster |
| squared length | 1,024 elements | 896.8 | 341.2 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 6,450.0 | 2,450.0 | 2.63× faster |
| shape | 1,024 elements | 228.0 | 86.5 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 7,200.0 | 2.64× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: astype dtype | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| shape | 3 elements | 228.5 | 86.0 | 2.66× faster |
| flatnonzero | 1,024 elements | 4,829.5 | 1,817.5 | 2.66× faster |
| Output reuse: round | 8 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 4,400.0 | 2.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| integer absolute | 3 elements, int64 | 378.2 | 141.5 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,100.0 | 410.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.remainder | 3 elements, int64 | 489.7 | 181.9 | 2.69× faster |
| isposinf | 1,024 elements | 3,035.5 | 1,127.5 | 2.69× faster |
| operator.xor | 3 elements | 471.6 | 175.1 | 2.69× faster |
| nonzero | 3 elements | 574.0 | 212.5 | 2.70× faster |
| result type | 3 elements | 211.6 | 78.3 | 2.70× faster |
| operator.right shift | 3 elements | 484.9 | 179.4 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| result type | 1,024 elements | 211.6 | 77.8 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: interp period | 512 elements | 20,545.0 | 7,530.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| invert | 3 elements | 382.0 | 139.6 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 434.0 | 158.5 | 2.74× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| bitwise not | 3 elements | 381.4 | 139.2 | 2.74× faster |
| linspace: dtype=float64 | 512 samples | 6,180.0 | 2,250.0 | 2.75× faster |
| bitwise invert | 3 elements | 382.1 | 139.1 | 2.75× faster |
| integer operator.power | 3 elements, int64 | 453.6 | 165.1 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| arcsinh | 1,024 elements | 18,036.0 | 6,542.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,372.5 | 12,076.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 381.4 | 138.0 | 2.76× faster |
| integer negative | 3 elements, int64 | 387.7 | 140.2 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,050.0 | 2.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| operator.left shift | 3 elements | 482.8 | 173.6 | 2.78× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,400.0 | 8,400.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| unravel index | 3 elements | 896.5 | 320.0 | 2.80× faster |
| positive | 3 elements | 389.5 | 139.0 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 467.7 | 166.8 | 2.80× faster |
| operator.floordiv | 3 elements | 502.0 | 178.9 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| integer operator.bitwise and | 3 elements, int64 | 470.7 | 167.4 | 2.81× faster |
| integer abs | 3 elements, int64 | 379.9 | 135.0 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 460.3 | 163.4 | 2.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| reshape | 1,024 elements | 714.0 | 252.5 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 4,100.0 | 2.83× faster |
| sign | 3 elements | 418.2 | 147.7 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 370.0 | 2.84× faster |
| Array protocol: iter | 1,024 int64 elements | 32,919.0 | 11,583.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,220.0 | 780.0 | 2.85× faster |
| interp.unordered | 1,024 elements | 37,300.0 | 13,105.0 | 2.85× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 730.0 | 2.85× faster |
| transpose | 16 × 64 | 452.0 | 158.5 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 469.6 | 164.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,410.6 | 491.1 | 2.87× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,850.0 | 9,680.0 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 472.7 | 164.1 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 471.2 | 163.3 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 471.2 | 163.3 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 478.0 | 165.6 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer maximum | 3 elements, int64 | 423.0 | 146.0 | 2.90× faster |
| logical not | 3 elements | 392.7 | 135.5 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 4,500.0 | 1,550.0 | 2.90× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 550.0 | 2.91× faster |
| Array method: copy | 1,024 elements | 535.0 | 183.7 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,150.0 | 8,600.0 | 2.92× faster |
| integer minimum | 3 elements, int64 | 424.4 | 145.1 | 2.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,575.0 | 880.0 | 2.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,055.0 | 360.0 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,610.0 | 11,000.0 | 2.96× faster |
| Output reuse: copysign | 8 × 3, float64 | 685.0 | 230.0 | 2.98× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 670.0 | 2.99× faster |
| absolute | 3 elements | 396.6 | 132.4 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 401.8 | 133.7 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 398.0 | 131.8 | 3.02× faster |
| arccos | 1,024 elements | 6,515.1 | 2,141.5 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 3,350.0 | 1,100.0 | 3.05× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,135.0 | 4,635.0 | 3.05× faster |
| integer operator.add | 3 elements, int64 | 471.2 | 153.9 | 3.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 4,200.0 | 3.07× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,550.0 | 830.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,000.0 | 5,200.0 | 3.08× faster |
| integer add | 1,024 elements, int64 | 1,107.3 | 359.8 | 3.08× faster |
| abs | 3 elements | 404.5 | 131.4 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,400.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,050.0 | 5,200.0 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 858.2 | 277.5 | 3.09× faster |
| integer operator.multiply | 3 elements, int64 | 475.9 | 153.8 | 3.09× faster |
| reshape | 3 elements | 730.5 | 236.0 | 3.10× faster |
| negative | 3 elements | 400.9 | 129.4 | 3.10× faster |
| Arguments: index range | 512 × 3, float64 | 29,015.0 | 9,350.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,450.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,400.0 | 3.11× faster |
| vstack | 1,024 elements | 3,069.5 | 987.5 | 3.11× faster |
| diag | 3 elements | 1,096.5 | 352.5 | 3.11× faster |
| array equiv | 3 elements | 1,847.5 | 592.0 | 3.12× faster |
| sqrt | 3 elements | 395.9 | 126.8 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Array method: prod | 3 elements | 664.5 | 212.5 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,900.0 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,700.0 | 5,000.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,400.0 | 2,350.0 | 3.15× faster |
| fliplr | 1,024 elements | 394.0 | 125.0 | 3.15× faster |
| integer operator.invert | 3 elements, int64 | 411.4 | 130.5 | 3.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,970.0 | 940.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,550.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.subtract | 3 elements, int64 | 485.1 | 153.1 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 4,100.0 | 3.17× faster |
| random.rand | 3 elements | 724.0 | 228.0 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| integer subtract | 1,024 elements, int64 | 1,165.7 | 365.9 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,800.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 272.0 | 85.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 914.0 | 285.0 | 3.21× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| bool | scalar 3 | 272.5 | 84.0 | 3.24× faster |
| linspace: endpoint=False | 512 samples | 5,100.0 | 1,570.0 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| diff | 3 elements | 1,894.0 | 582.5 | 3.25× faster |
| unique: return counts | 512 elements | 13,400.0 | 4,120.0 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 2,115.0 | 650.0 | 3.25× faster |
| array equal | 3 elements | 1,418.5 | 435.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,400.0 | 3,800.0 | 3.26× faster |
| linspace: dtype=bool | 512 samples | 7,345.0 | 2,250.0 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,385.0 | 730.0 | 3.27× faster |
| vstack | 3 elements | 2,357.5 | 721.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,750.0 | 4,200.0 | 3.27× faster |
| Array method: all | 1,024 elements | 2,653.6 | 810.3 | 3.27× faster |
| linspace: retstep=True | 512 samples | 5,770.0 | 1,760.0 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| integer operator.negative | 3 elements, int64 | 417.3 | 127.0 | 3.29× faster |
| 2D vector unary plus | pre-existing rows | 418.2 | 127.1 | 3.29× faster |
| Output reuse: amax | 512 × 3, float64 | 16,135.0 | 4,900.0 | 3.29× faster |
| frombuffer.offset | 1,024 elements | 598.5 | 181.5 | 3.30× faster |
| copy | 1,024 elements | 890.5 | 270.0 | 3.30× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,300.0 | 3.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 360.0 | 3.31× faster |
| integer operator.add | 1,024 elements, int64 | 1,141.7 | 345.1 | 3.31× faster |
| frombuffer.offset | 3 elements | 594.0 | 179.5 | 3.31× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 290.0 | 3.31× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 305.0 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,400.0 | 3.32× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,185.0 | 2,765.0 | 3.32× faster |
| distance | 1,024 elements | 2,859.3 | 860.5 | 3.32× faster |
| broadcast arrays | 1,024 elements | 1,272.0 | 382.5 | 3.33× faster |
| integer operator.positive | 3 elements, int64 | 413.1 | 124.1 | 3.33× faster |
| take | 1,024 elements | 4,409.5 | 1,324.5 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| where | 1,024 elements | 2,246.6 | 672.3 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,800.0 | 3.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,710.0 | 510.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| eye | 32 × 32 | 1,620.5 | 482.5 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,450.0 | 4,000.0 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 300.0 | 3.37× faster |
| Output reuse: amin | 512 × 3, float64 | 16,280.0 | 4,835.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,190.0 | 650.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,000.0 | 3.38× faster |
| broadcast arrays | 3 elements | 1,259.5 | 373.0 | 3.38× faster |
| diag | 32 elements | 1,530.0 | 452.5 | 3.38× faster |
| 3D vector unary plus | pre-existing rows | 429.6 | 127.0 | 3.38× faster |
| Array method: min | 3 elements | 657.5 | 194.1 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| isclose | 1,024 elements | 19,000.0 | 5,591.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,600.0 | 3,400.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,340.5 | 686.0 | 3.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,715.0 | 1,080.0 | 3.44× faster |
| Array method: max | 3 elements | 650.5 | 189.1 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,550.0 | 4,200.0 | 3.46× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,650.0 | 7,400.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,280.0 | 655.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,900.0 | 3,700.0 | 3.49× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 7,400.0 | 3.49× faster |
| integer operator.absolute | 3 elements, int64 | 414.9 | 118.8 | 3.49× faster |
| fliplr | 3 elements | 424.5 | 121.5 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,550.0 | 3,300.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| column stack | 3 elements | 2,221.0 | 633.0 | 3.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,600.0 | 3,300.0 | 3.52× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.0 | 106.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,650.0 | 3.52× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,224.8 | 347.8 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,650.0 | 4,150.0 | 3.53× faster |
| Arguments: take clip | 512 × 3, float64 | 6,110.0 | 1,730.0 | 3.53× faster |
| divmod | 3 elements | 1,190.9 | 336.7 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,415.0 | 965.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 917.8 | 259.3 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,550.0 | 4,100.0 | 3.55× faster |
| Array method: sum | 1,024 elements | 949.5 | 267.4 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,050.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,750.0 | 3,300.0 | 3.56× faster |
| moveaxis | 16 × 64 | 2,393.5 | 671.5 | 3.56× faster |
| take | 3 elements | 1,016.0 | 285.0 | 3.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| stack | 1,024 elements | 3,126.7 | 875.2 | 3.57× faster |
| flatnonzero | 3 elements | 1,112.5 | 311.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,530.0 | 1,820.0 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| int64 | scalar 1,024 | 310.0 | 86.0 | 3.60× faster |
| int64 | scalar 3 | 311.0 | 86.0 | 3.62× faster |
| Output reuse: sum | 512 × 3, float64 | 7,305.0 | 2,020.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,600.0 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,740.0 | 480.0 | 3.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,870.0 | 790.0 | 3.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 200.0 | 3.65× faster |
| cumsum | 1,024 elements | 4,286.0 | 1,173.5 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,530.0 | 1,240.0 | 3.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,380.0 | 925.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 987.7 | 269.9 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 991.4 | 270.8 | 3.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.0 | 1,220.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 3,600.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 986.6 | 268.8 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 973.0 | 264.1 | 3.68× faster |
| Output reuse: stack | 8 × 3, float64 | 2,730.0 | 740.0 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 988.0 | 267.8 | 3.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,280.0 | 1,700.0 | 3.69× faster |
| rollaxis | 1 × 3 | 721.0 | 194.5 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 988.1 | 266.2 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,375.0 | 370.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 955.6 | 257.0 | 3.72× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,630.0 | 705.0 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,800.0 | 750.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,018.6 | 272.5 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,230.0 | 3.74× faster |
| ix  | 1,024 elements | 2,171.7 | 580.5 | 3.74× faster |
| 3D vector negation | pre-existing rows | 436.6 | 116.7 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 986.2 | 263.5 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,850.0 | 3,700.0 | 3.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,021.6 | 272.3 | 3.75× faster |
| diff | 1,024 elements | 2,750.5 | 733.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,300.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 993.9 | 264.3 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,014.3 | 269.7 | 3.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,620.0 | 430.0 | 3.77× faster |
| intp | scalar 1,024 | 313.0 | 83.0 | 3.77× faster |
| intp | scalar 3 | 311.5 | 82.5 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,700.0 | 450.0 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 603.2 | 159.5 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,000.0 | 3,700.0 | 3.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,290.0 | 340.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,023.9 | 269.4 | 3.80× faster |
| 2D vector negation | pre-existing rows | 443.3 | 116.3 | 3.81× faster |
| meshgrid | two 32-element vectors | 13,128.0 | 3,437.0 | 3.82× faster |
| expand dims | 3 elements | 1,427.0 | 373.5 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,046.6 | 273.9 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,016.3 | 265.8 | 3.82× faster |
| rollaxis | 16 × 64 | 733.0 | 191.5 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| unique: return index | 512 elements | 16,480.0 | 4,270.0 | 3.86× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,700.0 | 440.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,150.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,000.0 | 3,600.0 | 3.89× faster |
| expand dims | 1,024 elements | 1,446.0 | 371.5 | 3.89× faster |
| eye | 2 × 2 | 1,432.0 | 367.5 | 3.90× faster |
| allclose | 1,024 elements | 20,878.5 | 5,355.5 | 3.90× faster |
| trace | 32 × 32 | 1,219.0 | 311.0 | 3.92× faster |
| positive | 1,024 elements | 815.0 | 207.6 | 3.93× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,710.0 | 435.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,235.0 | 1,830.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,250.0 | 3,600.0 | 3.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,850.0 | 1,980.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,770.0 | 2,450.0 | 3.99× faster |
| Output reuse: take | 512 × 3, float64 | 6,110.0 | 1,530.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,100.0 | 770.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,340.0 | 580.0 | 4.03× faster |
| broadcast to | 1,024 elements | 2,287.0 | 565.0 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| Array method: any | 3 elements | 1,341.5 | 329.5 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| broadcast to | 3 elements | 2,236.0 | 548.5 | 4.08× faster |
| Array protocol: contains | 1,024 int64 elements | 2,188.4 | 535.6 | 4.09× faster |
| identity | 2 × 2 | 1,658.5 | 405.5 | 4.09× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,315.0 | 3,250.0 | 4.10× faster |
| determinant | 32 × 32 | 10,602.0 | 2,580.3 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| ravel multi index | 3 elements | 1,115.5 | 270.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| cross | 1,024 × 3 | 25,735.5 | 6,204.2 | 4.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,405.0 | 1,785.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,650.0 | 2,800.0 | 4.16× faster |
| trace | 1 × 3 | 1,189.5 | 285.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,500.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector addition | existing row, tuple as left operand | 759.6 | 182.2 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 2,850.0 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 762.5 | 182.4 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as left operand | 765.6 | 182.4 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| identity | 32 × 32 | 2,202.0 | 520.5 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| linalg.det | 32 × 32 | 10,894.0 | 2,569.7 | 4.24× faster |
| full | 3 elements | 823.0 | 194.0 | 4.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,670.0 | 865.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: searchsorted right | 8 elements | 1,160.0 | 270.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 764.3 | 177.7 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 758.0 | 175.7 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 804.3 | 186.2 | 4.32× faster |
| 3D vector addition | existing row, tuple as left operand | 797.9 | 184.7 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 755.4 | 174.8 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 803.0 | 185.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,300.0 | 2,140.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| integer positive | 1,024 elements, int64 | 884.1 | 202.9 | 4.36× faster |
| degrees | 1,024 elements | 2,007.6 | 459.5 | 4.37× faster |
| 2D vector addition | existing row, tuple as right operand | 776.0 | 177.1 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 799.8 | 182.0 | 4.39× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,700.0 | 6,300.0 | 4.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| stack | 3 elements | 2,373.2 | 538.5 | 4.41× faster |
| rad2deg | 1,024 elements | 2,017.3 | 457.3 | 4.41× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,620.0 | 590.0 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 754.7 | 169.9 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 798.2 | 179.4 | 4.45× faster |
| 3D vector addition | existing row, tuple as right operand | 794.9 | 178.6 | 4.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,300.0 | 5,900.0 | 4.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,000.0 | 5,600.0 | 4.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 720.0 | 4.49× faster |
| full like | 3 elements | 1,151.0 | 256.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| where | 3 elements | 962.7 | 213.4 | 4.51× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 809.6 | 179.0 | 4.52× faster |
| integer true divide | 3 elements, int64 | 957.3 | 211.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 793.8 | 174.4 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,925.0 | 1,740.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| integer divide | 3 elements, int64 | 1,016.9 | 221.0 | 4.60× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,120.0 | 460.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,335.0 | 720.0 | 4.63× faster |
| ix  | 3 elements | 2,329.7 | 502.1 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,200.0 | 5,200.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,150.0 | 460.0 | 4.67× faster |
| all | 1,024 elements | 3,377.7 | 722.0 | 4.68× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,515.0 | 1,600.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| interp.unordered | 3 elements | 943.0 | 198.5 | 4.75× faster |
| broadcast shapes | 3 elements | 1,318.5 | 276.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 1,100.0 | 4.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,100.0 | 2,320.0 | 4.78× faster |
| full | 1,024 elements | 1,152.5 | 240.5 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 10,800.0 | 2,250.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| integer operator.positive | 1,024 elements, int64 | 937.4 | 193.9 | 4.83× faster |
| Output reuse: var | 512 × 3, float64 | 28,860.0 | 5,940.0 | 4.86× faster |
| interp | 3 elements | 1,067.0 | 219.0 | 4.87× faster |
| Arguments: var correction | 512 × 3, float64 | 27,785.0 | 5,685.0 | 4.89× faster |
| full like | 1,024 elements | 1,498.0 | 306.5 | 4.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,970.0 | 400.0 | 4.92× faster |
| broadcast shapes | 1,024 elements | 1,354.5 | 275.0 | 4.93× faster |
| vecdot | 3 elements | 804.0 | 163.0 | 4.93× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,700.0 | 5,795.0 | 4.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,750.0 | 555.0 | 4.95× faster |
| outer | 1,024 elements | 16,122.5 | 3,242.0 | 4.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,190.0 | 640.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,760.0 | 5,540.0 | 5.01× faster |
| Arguments: unique equal nan | 512 elements | 13,885.0 | 2,770.0 | 5.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 580.0 | 5.02× faster |
| Output reuse: std | 512 × 3, float64 | 29,985.0 | 5,910.0 | 5.07× faster |
| Array method: mean | 1,024 elements | 2,639.5 | 519.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,800.0 | 1,520.0 | 5.13× faster |
| array | 1,024 elements | 35,772.5 | 6,968.0 | 5.13× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,195.0 | 5,675.0 | 5.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,170.0 | 5,665.0 | 5.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,305.0 | 640.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,470.0 | 670.0 | 5.18× faster |
| meshgrid | two 3-element vectors | 11,515.0 | 2,217.0 | 5.19× faster |
| Array protocol: repr | 1,024 int64 elements | 31,368.0 | 6,033.3 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| repeat | 3 elements | 1,017.0 | 193.5 | 5.26× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| Arguments: std correction | 512 × 3, float64 | 29,265.0 | 5,515.0 | 5.31× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,500.0 | 470.0 | 5.32× faster |
| integer operator.true divide | 3 elements, int64 | 1,019.7 | 191.4 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| searchsorted | 3 elements | 989.5 | 185.5 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,450.0 | 1,200.0 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| hstack | 1,024 elements | 2,693.1 | 497.6 | 5.41× faster |
| integer operator.matmul | 3 elements, int64 | 897.6 | 165.8 | 5.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 780.0 | 5.44× faster |
| matmul | 3 elements | 1,018.8 | 185.8 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 200.0 | 5.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 770.0 | 5.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 270.0 | 5.59× faster |
| argmax | 3 elements | 1,035.0 | 185.0 | 5.59× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| argmin | 3 elements | 1,039.5 | 185.0 | 5.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 740.0 | 5.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,865.0 | 1,745.0 | 5.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,820.0 | 1,020.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| std | 1,024 elements | 11,562.5 | 2,020.0 | 5.72× faster |
| fabs | 1,024 elements | 2,509.5 | 435.5 | 5.76× faster |
| Array method: sum | 3 elements | 625.2 | 107.9 | 5.79× faster |
| 2D vector cross product | pre-existing rows | 475.9 | 82.1 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| nansum | 1,024 elements, finite/NaN | 10,239.5 | 1,764.5 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,200.0 | 545.0 | 5.87× faster |
| sum | 1,024 elements | 1,698.1 | 287.4 | 5.91× faster |
| Array method: mean | 3 elements | 2,122.0 | 357.0 | 5.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,415.0 | 9,650.0 | 5.95× faster |
| zeros like: dtype=bool | 8 elements | 1,190.0 | 200.0 | 5.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,920.0 | 490.0 | 5.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 710.0 | 6.01× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,660.0 | 770.0 | 6.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,600.0 | 6.06× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,455.0 | 11,950.0 | 6.06× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,925.0 | 2,130.0 | 6.07× faster |
| repeat | 1,024 elements | 6,779.0 | 1,114.5 | 6.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,170.0 | 1,170.0 | 6.13× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,430.0 | 12,445.0 | 6.14× faster |
| zeros like: dtype=float | 8 elements | 1,170.0 | 190.0 | 6.16× faster |
| argsort | 3 elements, non-monotonic | 1,295.0 | 210.0 | 6.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 1,189.0 | 189.5 | 6.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,400.0 | 380.0 | 6.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,395.0 | 9,720.0 | 6.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,915.0 | 460.0 | 6.34× faster |
| zeros like: dtype=bool | 512 elements | 1,270.0 | 200.0 | 6.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,615.0 | 8,910.0 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,410.0 | 1,000.0 | 6.41× faster |
| radians | 1,024 elements | 1,996.6 | 309.9 | 6.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 450.0 | 6.44× faster |
| deg2rad | 1,024 elements | 2,007.4 | 311.4 | 6.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,265.0 | 10,115.0 | 6.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=int | 8 elements | 1,235.0 | 190.0 | 6.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,815.0 | 3,035.0 | 6.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,000.0 | 9,035.0 | 6.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,880.0 | 9,015.0 | 6.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,710.0 | 8,970.0 | 6.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,570.0 | 10,415.0 | 6.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,670.0 | 8,890.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,000.0 | 6.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 650.0 | 6.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 650.0 | 6.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,705.0 | 710.0 | 6.63× faster |
| argwhere | 1,024 elements | 7,216.8 | 1,088.7 | 6.63× faster |
| operator.matmul | 3 elements | 919.5 | 138.5 | 6.64× faster |
| Array method: any | 1,024 elements | 2,222.5 | 334.0 | 6.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,810.0 | 4,780.0 | 6.65× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 450.0 | 6.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,100.0 | 7,800.0 | 6.68× faster |
| ravel multi index | 1,024 elements | 6,106.5 | 909.5 | 6.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,690.0 | 990.0 | 6.76× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 210.0 | 6.76× faster |
| ones | 1,024 elements | 1,199.2 | 177.2 | 6.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Arguments: unique options | 512 elements | 32,745.0 | 4,810.0 | 6.81× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,065.0 | 890.0 | 6.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,450.0 | 8,705.0 | 6.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,000.0 | 7,900.0 | 6.84× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 210.0 | 6.86× faster |
| Array method: all | 3 elements | 1,410.9 | 205.5 | 6.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,900.0 | 3,600.0 | 6.92× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,940.0 | 280.0 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 600.0 | 7.00× faster |
| inner | 3 elements | 879.0 | 125.5 | 7.00× faster |
| ones like | 1,024 elements | 1,657.5 | 234.5 | 7.07× faster |
| Output reuse: prod | 512 × 3, float64 | 6,690.0 | 940.0 | 7.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 350.0 | 7.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,790.0 | 670.0 | 7.15× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,860.0 | 400.0 | 7.15× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,870.0 | 260.0 | 7.19× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,680.0 | 2,735.0 | 7.20× faster |
| Output reuse: amin | 8 × 3, float64 | 2,235.0 | 310.0 | 7.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,660.0 | 230.0 | 7.22× faster |
| ones like | 3 elements | 1,333.0 | 184.5 | 7.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| zeros like | 1,024 elements | 1,345.2 | 183.2 | 7.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 307,185.0 | 41,795.0 | 7.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,865.0 | 8,370.0 | 7.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,225.0 | 700.0 | 7.46× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,270.0 | 7,935.0 | 7.47× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,025.0 | 7,850.0 | 7.52× faster |
| prod | 3 elements | 1,394.0 | 185.0 | 7.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,765.0 | 1,030.0 | 7.54× faster |
| hstack | 3 elements | 1,642.1 | 217.3 | 7.56× faster |
| Output reuse: amax | 8 × 3, float64 | 2,270.0 | 300.0 | 7.57× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 190.0 | 7.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,300.0 | 3,600.0 | 7.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,205.0 | 7,800.0 | 7.59× faster |
| indices | 2 × 2 | 2,555.5 | 336.0 | 7.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,980.0 | 260.0 | 7.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,840.0 | 630.0 | 7.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,460.0 | 450.0 | 7.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,900.0 | 7.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,940.0 | 250.0 | 7.76× faster |
| Output reuse: prod | 8 × 3, float64 | 1,940.0 | 250.0 | 7.76× faster |
| round | 3 elements | 1,069.8 | 137.3 | 7.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,195.0 | 7,210.0 | 7.79× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,240.0 | 280.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,800.0 | 8.06× faster |
| ones | 3 elements | 943.5 | 115.6 | 8.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 300.0 | 8.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,420.0 | 660.0 | 8.21× faster |
| diagflat | 32 elements | 4,691.0 | 568.0 | 8.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,210.0 | 630.0 | 8.27× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,970.0 | 600.0 | 8.28× faster |
| cumsum | 3 elements | 1,599.0 | 193.0 | 8.28× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,720.0 | 690.0 | 8.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,600.0 | 190.0 | 8.42× faster |
| mean | 1,024 elements | 3,301.5 | 391.5 | 8.43× faster |
| linspace: dtype=int64 | 8 samples | 6,330.0 | 750.0 | 8.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,190.0 | 6,465.0 | 8.54× faster |
| Arguments: interp period | 8 elements | 11,680.0 | 1,365.0 | 8.56× faster |
| any | 3 elements | 2,189.5 | 255.5 | 8.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,045.0 | 6,635.0 | 8.60× faster |
| random.uniform | 3 elements | 2,372.0 | 274.0 | 8.66× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,940.0 | 6,550.0 | 8.69× faster |
| linspace | 1,024 elements | 6,961.3 | 791.0 | 8.80× faster |
| 3D vector dot product | pre-existing rows | 703.8 | 79.9 | 8.81× faster |
| interp.periodic | 3 elements | 10,476.5 | 1,186.5 | 8.83× faster |
| 2D vector dot product | pre-existing rows | 699.3 | 78.9 | 8.86× faster |
| clip | 3 elements | 2,039.6 | 230.1 | 8.86× faster |
| unique: return index | 8 elements | 5,710.0 | 640.0 | 8.92× faster |
| isneginf | 3 elements | 1,398.0 | 155.5 | 8.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| tile | 1,024 elements | 3,239.5 | 352.5 | 9.19× faster |
| zeros like | 3 elements | 1,128.5 | 122.5 | 9.21× faster |
| Output reuse: all | 8 × 3, float64 | 2,220.0 | 240.0 | 9.25× faster |
| outer | 3 elements | 2,188.0 | 236.5 | 9.25× faster |
| ptp | 3 elements | 2,415.5 | 256.0 | 9.44× faster |
| dot | 3 elements | 735.9 | 77.8 | 9.46× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 170.0 | 9.53× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,010.0 | 210.0 | 9.57× faster |
| diagflat | 3 elements | 4,087.0 | 427.0 | 9.57× faster |
| Output reuse: any | 8 × 3, float64 | 2,240.0 | 230.0 | 9.74× faster |
| amin | 3 elements | 1,294.9 | 132.3 | 9.79× faster |
| cumprod | 3 elements | 1,431.9 | 146.2 | 9.79× faster |
| linspace: dtype=float64 | 8 samples | 5,495.0 | 560.0 | 9.81× faster |
| amax | 3 elements | 1,324.2 | 134.7 | 9.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,920.0 | 190.0 | 10.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,080.0 | 2,070.0 | 10.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,125.0 | 1,950.0 | 10.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,910.0 | 1,630.0 | 10.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,435.0 | 1,960.0 | 10.43× faster |
| sum | 3 elements | 1,349.3 | 128.8 | 10.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,025.0 | 380.0 | 10.59× faster |
| isposinf | 3 elements | 1,758.5 | 166.0 | 10.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,950.0 | 1,600.0 | 10.59× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,175.0 | 390.0 | 10.71× faster |
| linspace: dtype=bool | 8 samples | 5,955.0 | 550.0 | 10.83× faster |
| unique: axis=0, return counts | 512 × 2 | 222,000.0 | 20,135.0 | 11.03× faster |
| 3D vector squared length | pre-existing rows | 771.0 | 69.9 | 11.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,550.0 | 11.10× faster |
| squared length | 3 elements | 779.5 | 70.1 | 11.12× faster |
| Output reuse: all | 512 × 3, float64 | 10,275.0 | 920.0 | 11.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,540.0 | 220.0 | 11.55× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,315.0 | 200.0 | 11.58× faster |
| linspace: endpoint=False | 8 samples | 4,420.0 | 380.0 | 11.63× faster |
| 2D vector squared length | pre-existing rows | 819.3 | 69.2 | 11.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 1,100.0 | 11.91× faster |
| linspace: retstep=True | 8 samples | 4,910.0 | 410.0 | 11.98× faster |
| unique: axis=0, return index | 512 × 2 | 242,220.0 | 20,155.0 | 12.02× faster |
| nansum | 3 elements, finite/NaN | 4,336.5 | 359.5 | 12.06× faster |
| mean | 3 elements | 2,777.0 | 229.5 | 12.10× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,400.0 | 280.0 | 12.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,400.0 | 12.43× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,380.0 | 270.0 | 12.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,950.0 | 1,100.0 | 12.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 264,870.0 | 20,815.0 | 12.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,050.0 | 12.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,200.0 | 1,300.0 | 13.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 400.0 | 13.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 1,000.0 | 13.40× faster |
| tile | 3 elements | 2,644.0 | 193.5 | 13.66× faster |
| unravel index | 1,024 elements | 14,711.5 | 1,068.0 | 13.77× faster |
| roll | 1,024 elements | 8,322.0 | 599.0 | 13.89× faster |
| 3D vector distance | pre-existing rows | 1,984.3 | 140.0 | 14.17× faster |
| distance | 3 elements | 2,020.3 | 142.2 | 14.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,250.0 | 1,000.0 | 14.25× faster |
| 2D vector distance | pre-existing rows | 1,968.7 | 137.9 | 14.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,745.0 | 260.0 | 14.40× faster |
| any | 1,024 elements | 3,631.5 | 252.0 | 14.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 1,000.0 | 14.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,550.0 | 1,000.0 | 14.55× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,410.0 | 1,050.0 | 14.68× faster |
| 3D vector length (norm) | pre-existing rows | 1,351.6 | 92.0 | 14.69× faster |
| 2D vector length (norm) | pre-existing rows | 1,334.3 | 90.7 | 14.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 1,000.0 | 14.80× faster |
| squared distance | 3 elements | 1,279.0 | 86.0 | 14.87× faster |
| all | 3 elements | 2,067.0 | 138.9 | 14.88× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,830.0 | 190.0 | 14.89× faster |
| linalg.norm | 3 elements | 1,483.9 | 99.4 | 14.93× faster |
| argwhere | 3 elements | 2,293.9 | 150.9 | 15.20× faster |
| 3D vector squared distance | pre-existing rows | 1,342.9 | 86.5 | 15.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,475.0 | 220.0 | 15.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,650.0 | 800.0 | 15.81× faster |
| linalg.det | 3 × 3 | 2,847.2 | 179.7 | 15.84× faster |
| determinant | 3 × 3 | 2,863.5 | 179.8 | 15.93× faster |
| 2D vector squared distance | pre-existing rows | 1,353.6 | 84.8 | 15.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 800.0 | 16.00× faster |
| random.randint | 3 elements | 5,397.0 | 334.0 | 16.16× faster |
| Output reuse: mean | 8 × 3, float64 | 4,400.0 | 270.0 | 16.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| normalize | 3 elements | 2,167.9 | 126.5 | 17.14× faster |
| unique: return counts | 8 elements | 9,755.0 | 550.0 | 17.74× faster |
| nanmin | 3 elements, finite/NaN | 2,751.5 | 153.0 | 17.98× faster |
| roll | 3 elements | 7,511.5 | 416.5 | 18.03× faster |
| nanmax | 3 elements, finite/NaN | 2,744.5 | 152.0 | 18.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 700.0 | 18.14× faster |
| 2D vector normalization | pre-existing rows | 2,206.4 | 120.7 | 18.28× faster |
| Output reuse: var | 8 × 3, float64 | 10,975.0 | 600.0 | 18.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,850.0 | 700.0 | 18.36× faster |
| 3D vector normalization | pre-existing rows | 2,329.7 | 123.6 | 18.85× faster |
| Output reuse: std | 8 × 3, float64 | 11,560.0 | 610.0 | 18.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,800.0 | 700.0 | 19.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,850.0 | 700.0 | 19.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 700.0 | 19.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| Output reuse: any | 512 × 3, float64 | 9,900.0 | 480.0 | 20.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,820.0 | 230.0 | 20.96× faster |
| linspace | 3 elements | 5,545.9 | 263.2 | 21.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,590.0 | 265.0 | 21.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,800.0 | 600.0 | 21.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,745.0 | 830.0 | 21.38× faster |
| Arguments: unique equal nan | 8 elements | 9,670.0 | 450.0 | 21.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,900.0 | 600.0 | 21.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,400.0 | 500.0 | 22.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,500.0 | 500.0 | 23.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,150.0 | 600.0 | 23.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 500.0 | 23.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,300.0 | 600.0 | 23.83× faster |
| Array protocol: contains | 3 int64 elements | 1,645.7 | 68.0 | 24.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,710.0 | 480.0 | 24.40× faster |
| Arguments: var correction | 8 × 3, float64 | 10,550.0 | 430.0 | 24.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,335.0 | 410.0 | 25.21× faster |
| Arguments: unique options | 8 elements | 20,000.0 | 750.0 | 26.67× faster |
| unique | 3 elements | 7,300.0 | 273.6 | 26.68× faster |
| Arguments: std correction | 8 × 3, float64 | 11,140.0 | 410.0 | 27.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,310.0 | 450.0 | 27.36× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,055.0 | 400.0 | 27.64× faster |
| isclose | 3 elements | 14,706.5 | 431.0 | 34.12× faster |
| std | 3 elements | 9,670.0 | 283.0 | 34.17× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,770.0 | 935.0 | 43.60× faster |
| unique: axis=0, return index | 8 × 2 | 32,400.0 | 640.0 | 50.62× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,850.0 | 910.0 | 55.88× faster |
| unique: axis=0, return counts | 8 × 2 | 38,895.0 | 640.0 | 60.77× faster |
| allclose | 3 elements | 16,719.5 | 252.0 | 66.35× faster |
| cross | 3 elements | 16,846.0 | 133.4 | 126.28× faster |
| 3D vector cross product | pre-existing rows | 18,302.0 | 136.0 | 134.57× faster |
| Array protocol: repr | 3 int64 elements | 22,809.0 | 104.9 | 217.44× faster |
| coplanar | 4 points | 25,017.0 | 64.0 | 390.89× faster |
| coplanar | 1,024 points | 1,366,435.0 | 2,189.5 | 624.09× faster |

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
