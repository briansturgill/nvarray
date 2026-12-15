# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 12:29 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1873/1997**
Median nvarray vs NumPy: **2.56× faster** · Average nvarray vs NumPy: **4.46× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,314.0 | 5,271.0 | 4.01× slower |
| minimum **NumPy wins** | 1,024 elements | 815.2 | 2,965.5 | 3.64× slower |
| maximum **NumPy wins** | 1,024 elements | 875.3 | 3,088.4 | 3.53× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 930.0 | 3,100.0 | 3.33× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 930.0 | 3,070.0 | 3.30× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 930.0 | 3,070.0 | 3.30× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 960.0 | 3,070.0 | 3.20× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,640.0 | 5,030.0 | 3.07× slower |
| argmax **NumPy wins** | 1,024 elements | 1,245.5 | 3,725.0 | 2.99× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,670.0 | 4,990.0 | 2.99× slower |
| floor **NumPy wins** | 1,024 elements | 798.2 | 2,328.1 | 2.92× slower |
| ceil **NumPy wins** | 1,024 elements | 736.8 | 1,846.0 | 2.51× slower |
| trunc **NumPy wins** | 1,024 elements | 766.5 | 1,920.0 | 2.50× slower |
| fmin.different **NumPy wins** | 1,024 elements | 862.0 | 1,960.0 | 2.27× slower |
| fmin **NumPy wins** | 1,024 elements | 881.5 | 2,002.5 | 2.27× slower |
| fmax **NumPy wins** | 1,024 elements | 902.5 | 1,968.0 | 2.18× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,500.0 | 3,200.0 | 2.13× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,540.0 | 3,210.0 | 2.08× slower |
| rint **NumPy wins** | 1,024 elements | 788.0 | 1,641.5 | 2.08× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,710.0 | 3,440.0 | 2.01× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,000.0 | 1.90× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,200.0 | 24,200.0 | 1.83× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,000.0 | 1.82× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 810.0 | 1,440.0 | 1.78× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,820.0 | 3,190.0 | 1.75× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,400.0 | 21,700.0 | 1.75× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 760.0 | 1,275.0 | 1.68× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 3,500.0 | 1.67× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,100.0 | 14,900.0 | 1.64× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,684.1 | 4,383.5 | 1.63× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,700.0 | 15,300.0 | 1.58× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,330.0 | 8,390.0 | 1.57× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,095.0 | 8,010.0 | 1.57× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,100.0 | 15,700.0 | 1.55× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,150.0 | 3,300.0 | 1.53× slower |
| Array method: min **NumPy wins** | 1,024 elements | 926.1 | 1,367.0 | 1.48× slower |
| Array method: max **NumPy wins** | 1,024 elements | 930.3 | 1,369.6 | 1.47× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,250.0 | 16,350.0 | 1.45× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 810.0 | 1,170.0 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,141.0 | 3,063.0 | 1.43× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,140.0 | 4,335.0 | 1.38× slower |
| logical and **NumPy wins** | 1,024 elements | 1,601.7 | 2,174.3 | 1.36× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 750.0 | 1,010.0 | 1.35× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,354.4 | 4,500.6 | 1.34× slower |
| sign **NumPy wins** | 1,024 elements | 1,589.8 | 2,112.9 | 1.33× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,910.0 | 1.27× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 6,700.0 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 7,200.0 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 1,000.0 | 1.25× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,300.0 | 11,550.0 | 1.24× slower |
| equal **NumPy wins** | 1,024 elements | 721.7 | 895.8 | 1.24× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,415.0 | 5,480.0 | 1.24× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,339.5 | 18,967.0 | 1.24× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 5,800.0 | 1.23× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 21,111.0 | 25,741.0 | 1.22× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,655.0 | 12,910.0 | 1.21× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,203.9 | 1,455.2 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 6,600.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,300.0 | 1.19× slower |
| logical or **NumPy wins** | 1,024 elements | 1,590.4 | 1,886.2 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 5,400.0 | 1.15× slower |
| sin **NumPy wins** | 1,024 elements | 4,404.9 | 5,052.0 | 1.15× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,580.0 | 9,730.0 | 1.13× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,700.0 | 21,180.0 | 1.13× slower |
| not equal **NumPy wins** | 1,024 elements | 737.1 | 831.4 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 24,050.0 | 1.12× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 9,300.0 | 10,380.0 | 1.12× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,160.0 | 3,520.0 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,400.0 | 19,300.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,800.0 | 24,000.0 | 1.10× slower |
| bincount **NumPy wins** | 1,024 elements | 1,461.5 | 1,604.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,650.0 | 23,700.0 | 1.09× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 10,210.0 | 11,175.0 | 1.09× slower |
| cos **NumPy wins** | 1,024 elements | 4,283.2 | 4,685.9 | 1.09× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,549.6 | 9,316.2 | 1.09× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,350.0 | 5,800.0 | 1.08× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 2,980.0 | 3,230.0 | 1.08× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 30,240.0 | 32,715.0 | 1.08× slower |
| sqrt out **NumPy wins** | 512 elements | 810.0 | 870.0 | 1.07× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 3,010.0 | 3,230.0 | 1.07× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,550.0 | 3,800.0 | 1.07× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,199.3 | 8,757.1 | 1.07× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,400.0 | 19,600.0 | 1.07× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 6,700.0 | 1.06× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,225.2 | 8,699.1 | 1.06× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 244.2 | 258.2 | 1.06× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,700.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,900.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 4,000.0 | 1.05× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 9,120.0 | 9,600.0 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 1,047.4 | 1,102.1 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 7,100.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 23,600.0 | 1.05× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 5,400.0 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 9,700.0 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 5,618.0 | 5,843.0 | 1.04× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 9,650.0 | 1.04× slower |
| arctan **NumPy wins** | 1,024 elements | 6,060.5 | 6,285.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,600.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 95.5 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 4,100.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 95.0 | 1.02× slower |
| log10 **NumPy wins** | 1,024 elements | 6,042.5 | 6,142.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,500.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 11,390.0 | 11,550.0 | 1.01× slower |
| around **NumPy wins** | 1,024 elements | 1,701.0 | 1,724.5 | 1.01× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 76,600.0 | 77,495.0 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 9,800.0 | 1.01× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,045.0 | 75,685.0 | 1.01× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 23,450.0 | 23,615.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 17,906.0 | 17,948.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.9 | 53.0 | 1.00× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,114.5 | 7,115.5 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 3,900.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 5,500.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 5,000.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 6,300.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 4,500.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| Array protocol: len | 3 int64 elements | 52.8 | 52.8 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| ascontiguousarray | 1,024 elements | 93.0 | 93.0 | same speed |
| power | 1,024 elements | 17,950.5 | 17,912.5 | 1.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 17,350.0 | 1.00× faster |
| round | 1,024 elements | 1,669.1 | 1,658.3 | 1.01× faster |
| Output reuse: sqrt | 512 × 3, float64 | 2,645.0 | 2,610.0 | 1.01× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,264.0 | 24,886.5 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 20,550.0 | 1.02× faster |
| divmod | 1,024 elements | 14,172.0 | 13,915.0 | 1.02× faster |
| arcsin | 1,024 elements | 6,746.5 | 6,618.5 | 1.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 73,750.0 | 72,175.0 | 1.02× faster |
| divide | 1,024 elements | 1,058.6 | 1,033.6 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 15,650.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,500.0 | 9,200.0 | 1.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 4,500.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 100.8 | 96.8 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,550.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 15,800.0 | 1.04× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,650.0 | 3,490.0 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 20,050.0 | 1.05× faster |
| Output reuse: less | 512 × 3, float64 | 1,070.0 | 1,020.0 | 1.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,640.0 | 1,560.0 | 1.05× faster |
| integer divmod | 1,024 elements, int64 | 9,293.1 | 8,809.3 | 1.05× faster |
| logical not | 1,024 elements | 1,275.2 | 1,203.9 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 24,350.0 | 22,960.0 | 1.06× faster |
| log1p | 1,024 elements | 7,699.0 | 7,253.5 | 1.06× faster |
| round.decimals | 1,024 elements | 4,180.5 | 3,929.0 | 1.06× faster |
| sin out | 512 elements | 2,940.0 | 2,760.0 | 1.07× faster |
| Output reuse: greater | 512 × 3, float64 | 1,045.0 | 980.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 3,600.0 | 1.07× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,920.0 | 1,790.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 19,100.0 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 13,500.0 | 1.07× faster |
| around.decimals | 1,024 elements | 4,263.0 | 3,969.0 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,150.0 | 19,600.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 19,550.0 | 1.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 6,000.0 | 1.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,240.0 | 73,980.0 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 16,500.0 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,466.0 | 8,722.2 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,900.0 | 17,400.0 | 1.09× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,515.0 | 7,830.0 | 1.09× faster |
| ptp | 1,024 elements | 2,949.5 | 2,696.0 | 1.09× faster |
| hypot | 1,024 elements | 5,372.8 | 4,891.6 | 1.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 6,000.0 | 1.10× faster |
| isinf | 1,024 elements | 1,036.0 | 937.5 | 1.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,700.0 | 1.11× faster |
| greater | 1,024 elements | 718.3 | 647.6 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| integer negative | 1,024 elements, int64 | 721.1 | 647.0 | 1.11× faster |
| Array method: tolist | 3 elements | 140.0 | 125.4 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 13,950.0 | 1.12× faster |
| integer equal | 1,024 elements, int64 | 769.9 | 686.5 | 1.12× faster |
| Array method: tolist | 1,024 elements | 17,667.0 | 15,750.5 | 1.12× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 1,050.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 12,250.0 | 10,900.0 | 1.12× faster |
| less | 1,024 elements | 720.5 | 640.6 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 19,550.0 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 9,885.0 | 8,780.0 | 1.13× faster |
| arctan2 | 1,024 elements | 14,182.0 | 12,591.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 19,100.0 | 1.13× faster |
| vecdot | 1,024 elements | 911.5 | 806.0 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 8,180.0 | 7,210.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 19,450.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 342.4 | 301.3 | 1.14× faster |
| interp | 1,024 elements | 8,037.0 | 7,034.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 16,600.0 | 1.14× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,020.0 | 890.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,425.5 | 78,708.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,615.0 | 3,130.0 | 1.15× faster |
| exp | 1,024 elements | 5,485.5 | 4,725.0 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 4,800.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,600.0 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,367.5 | 67,031.0 | 1.17× faster |
| Output reuse: floor divide | 512 × 3, float64 | 25,235.0 | 21,530.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,464.0 | 58,268.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 238.0 | 202.0 | 1.18× faster |
| integer not equal | 1,024 elements, int64 | 805.3 | 681.2 | 1.18× faster |
| isnan | 1,024 elements | 1,012.5 | 856.0 | 1.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 3,700.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 3,700.0 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 806.6 | 677.4 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 4,700.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,860.0 | 46,037.5 | 1.19× faster |
| integer operator.negative | 1,024 elements, int64 | 751.2 | 628.2 | 1.20× faster |
| tan | 1,024 elements | 6,455.7 | 5,385.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,400.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 7,600.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| integer greater equal | 1,024 elements, int64 | 825.3 | 677.4 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 827.2 | 678.9 | 1.22× faster |
| less equal | 1,024 elements | 716.0 | 587.6 | 1.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,750.0 | 8,000.0 | 1.22× faster |
| integer less | 1,024 elements, int64 | 827.5 | 677.6 | 1.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,240.0 | 1,015.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 10,060.0 | 8,230.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 4,000.0 | 1.22× faster |
| Array method: transpose | 3 elements | 264.0 | 215.5 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,050.0 | 3,300.0 | 1.23× faster |
| arccos | 1,024 elements | 6,545.5 | 5,316.8 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,795.0 | 11,205.0 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,100.0 | 890.0 | 1.24× faster |
| normalize | 1,024 elements | 3,137.0 | 2,537.6 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 7,600.0 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,875.0 | 11,175.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 4,500.0 | 1.24× faster |
| random.uniform | 1,024 elements | 9,168.0 | 7,364.5 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,250.0 | 17,800.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,000.0 | 18,400.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| amin | 1,024 elements | 1,590.7 | 1,271.7 | 1.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,605.0 | 5,265.0 | 1.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,500.0 | 1.26× faster |
| integer floor divide | 1,024 elements, int64 | 8,169.5 | 6,495.5 | 1.26× faster |
| amax | 1,024 elements | 1,597.9 | 1,269.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 17,700.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.0 | 18,250.0 | 1.26× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,210.0 | 1,750.0 | 1.26× faster |
| greater equal | 1,024 elements | 719.8 | 567.7 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,400.0 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.0 | 167.5 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,835.0 | 5,310.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,100.0 | 1.29× faster |
| floor divide | 1,024 elements | 15,274.0 | 11,829.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 3,400.0 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 858.6 | 663.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,950.0 | 17,700.0 | 1.30× faster |
| clip | 1,024 elements | 2,763.2 | 2,127.9 | 1.30× faster |
| operator.floordiv | 1,024 elements | 8,288.4 | 6,379.9 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,150.0 | 17,700.0 | 1.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,660.0 | 2,030.0 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 866.6 | 659.6 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,500.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,600.0 | 7,300.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 17,000.0 | 1.32× faster |
| copysign | 1,024 elements | 2,658.0 | 2,009.0 | 1.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,470.0 | 21,515.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 17,200.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| integer operator.less | 1,024 elements, int64 | 882.4 | 660.6 | 1.34× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 15,700.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,050.0 | 7,500.0 | 1.34× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,010.0 | 5,230.0 | 1.34× faster |
| expm1 | 1,024 elements | 6,469.0 | 4,818.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,500.0 | 1.34× faster |
| isfinite | 1,024 elements | 1,060.5 | 788.0 | 1.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,645.0 | 18,900.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 7,500.0 | 1.36× faster |
| float64 | scalar 1,024 | 133.0 | 97.5 | 1.36× faster |
| Arguments: transpose axes | 8 × 3, float64 | 505.0 | 370.0 | 1.36× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| integer operator.less equal | 1,024 elements, int64 | 907.5 | 661.8 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 7,000.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,300.0 | 1.37× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,400.0 | 16,250.0 | 1.38× faster |
| sinh | 1,024 elements | 8,520.0 | 6,180.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 911.3 | 660.6 | 1.38× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 170.0 | 123.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 4,700.0 | 1.38× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 440.0 | 1.39× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,650.0 | 13,400.0 | 1.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 920.4 | 661.0 | 1.39× faster |
| float64 | scalar 3 | 133.0 | 95.5 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,520.0 | 1,090.0 | 1.39× faster |
| Output reuse: sin | 8 × 3, float64 | 530.0 | 380.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,700.0 | 7,650.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 400.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 3,600.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,700.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,095.0 | 5,040.0 | 1.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 17,900.0 | 1.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 15,200.0 | 1.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 17,400.0 | 1.41× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,760.0 | 9,770.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,750.0 | 13,300.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,050.0 | 12,700.0 | 1.42× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 15,750.0 | 1.42× faster |
| Output reuse: invert | 512 × 3, int64 | 1,370.0 | 960.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,035.0 | 2,120.0 | 1.43× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,850.0 | 1,990.0 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 12,700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| count nonzero | 1,024 elements | 1,030.0 | 714.5 | 1.44× faster |
| Array method: reshape | 1,024 elements | 224.0 | 154.2 | 1.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,370.0 | 940.0 | 1.46× faster |
| iterable | 1,024 elements | 128.5 | 88.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,150.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 14,200.0 | 1.46× faster |
| iterable | 3 elements | 129.0 | 88.0 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 9,280.0 | 6,330.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 4,500.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,850.0 | 14,200.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,200.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 7,500.0 | 5,100.0 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,355.0 | 920.0 | 1.47× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 575.0 | 390.0 | 1.47× faster |
| signbit | 1,024 elements | 1,013.0 | 687.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 4,400.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,800.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,750.0 | 3,200.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,150.0 | 13,550.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,185.0 | 4,125.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,190.0 | 790.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,350.0 | 13,500.0 | 1.51× faster |
| Output reuse: arcsin | 8 × 3, float64 | 605.0 | 400.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,900.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,300.0 | 1.52× faster |
| power | 3 elements | 474.9 | 311.5 | 1.52× faster |
| pow | 3 elements | 471.7 | 309.2 | 1.53× faster |
| random.seed | seed value | 1,414.5 | 924.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,290.0 | 840.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,900.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| log2 | 1,024 elements | 9,034.5 | 5,796.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,400.0 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,780.0 | 1,140.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,740.0 | 1,750.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| random.randint | 1,024 elements | 12,083.5 | 7,692.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,300.0 | 1.58× faster |
| fromiter | 1,024 elements | 17,758.0 | 11,268.0 | 1.58× faster |
| Array method: reshape | 3 elements | 223.5 | 141.2 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,000.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 1,680.0 | 1,060.0 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,750.0 | 1.60× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,870.0 | 1,159.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 15,070.0 | 9,340.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 16,500.0 | 1.62× faster |
| arange | 1,024 elements | 785.2 | 484.9 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 869.0 | 533.7 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,500.0 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.0 | 184.5 | 1.63× faster |
| invert | 1,024 elements | 1,057.2 | 647.6 | 1.63× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,030.0 | 630.0 | 1.63× faster |
| atleast 1d | 3 elements | 301.0 | 184.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| Array method: ravel | 3 elements | 153.2 | 93.6 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.0 | 2,900.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 3,600.0 | 1.64× faster |
| bitwise not | 1,024 elements | 1,035.3 | 631.4 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,900.0 | 16,400.0 | 1.64× faster |
| right shift | 1,024 elements | 2,056.9 | 1,253.8 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 390.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,000.0 | 14,000.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 920.0 | 560.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,000.0 | 15,800.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 14,150.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,850.0 | 16,300.0 | 1.65× faster |
| bitwise invert | 1,024 elements | 1,043.2 | 632.2 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,700.0 | 1,030.0 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 11,800.0 | 1.65× faster |
| remainder | 3 elements | 459.2 | 277.4 | 1.66× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 730.0 | 1.66× faster |
| mod | 3 elements | 458.7 | 276.7 | 1.66× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 470.0 | 1.66× faster |
| Array method: ravel | 1,024 elements | 155.3 | 93.5 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,250.0 | 15,800.0 | 1.66× faster |
| unique | 1,024 elements | 13,357.0 | 8,035.3 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,100.0 | 16,300.0 | 1.66× faster |
| add | 3 elements | 437.8 | 263.3 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 15,500.0 | 1.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,800.0 | 1,080.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,650.0 | 990.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,400.0 | 13,400.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,450.0 | 1.67× faster |
| multiply | 3 elements | 432.5 | 258.4 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 15,700.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,400.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 11,800.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,800.0 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 897.4 | 534.1 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,073.9 | 2,424.2 | 1.68× faster |
| subtract | 3 elements | 431.8 | 256.2 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,500.0 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,500.0 | 13,300.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,320.0 | 3,140.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,250.0 | 2,500.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| flip | 3 elements | 474.5 | 279.0 | 1.70× faster |
| operator.right shift | 1,024 elements | 2,113.8 | 1,240.1 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,100.0 | 11,200.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 410.0 | 240.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 273.5 | 160.0 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 4,600.0 | 1.72× faster |
| bitwise or | 1,024 elements | 1,182.9 | 688.4 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,940.0 | 15,090.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,136.8 | 4,150.5 | 1.72× faster |
| flip | 1,024 elements | 475.5 | 276.5 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 277.0 | 161.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 13,500.0 | 1.73× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 11,800.0 | 1.73× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,245.0 | 720.0 | 1.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,810.0 | 15,500.0 | 1.73× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 13,450.0 | 1.73× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,110.0 | 640.0 | 1.73× faster |
| nvarray | 3 elements | 190.1 | 109.6 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,500.2 | 862.6 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,800.0 | 1.74× faster |
| zeros | 3 elements | 192.9 | 110.5 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,375.0 | 15,100.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,400.0 | 12,800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| diagonal | 32 × 32 | 718.5 | 409.0 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,460.0 | 1,400.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| integer operator.invert | 1,024 elements, int64 | 1,111.1 | 630.5 | 1.76× faster |
| var | 1,024 elements | 11,096.0 | 6,289.0 | 1.76× faster |
| negative | 1,024 elements | 765.2 | 433.6 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 12,600.0 | 1.77× faster |
| copysign | 3 elements | 432.0 | 244.0 | 1.77× faster |
| diagonal | 1 × 3 | 688.5 | 388.5 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| exp | 3 elements | 404.0 | 227.5 | 1.78× faster |
| frombuffer | 1,024 elements | 283.5 | 159.5 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,200.0 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 460.0 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,890.0 | 1,060.0 | 1.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 840.0 | 470.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 443.9 | 248.0 | 1.79× faster |
| array equal | 1,024 elements | 2,067.5 | 1,151.5 | 1.80× faster |
| empty | 3 elements | 187.9 | 104.4 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| zeros | 1,024 elements | 333.9 | 185.3 | 1.80× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,785.0 | 990.0 | 1.80× faster |
| frombuffer | 3 elements | 286.0 | 158.5 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,950.0 | 10,500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,550.0 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 850.0 | 470.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,600.0 | 14,100.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,683.9 | 1,478.1 | 1.82× faster |
| absolute | 1,024 elements | 722.0 | 397.2 | 1.82× faster |
| trunc | 3 elements | 397.0 | 218.0 | 1.82× faster |
| empty like | 3 elements | 335.5 | 184.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 850.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,701.8 | 1,477.9 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,510.0 | 7,380.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,234.8 | 672.8 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,500.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 380.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| log1p | 3 elements | 416.5 | 226.0 | 1.84× faster |
| multiply | 1,024 elements | 811.5 | 440.3 | 1.84× faster |
| floor divide | 3 elements | 474.7 | 257.3 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 325.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| divide | 3 elements | 424.7 | 229.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| fabs | 3 elements | 371.0 | 200.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| squeeze | 1 × 3 | 390.0 | 210.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,300.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,700.0 | 11,100.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,900.0 | 1.87× faster |
| sin out | 8 elements | 430.0 | 230.0 | 1.87× faster |
| interp.periodic | 1,024 elements | 51,107.5 | 27,323.0 | 1.87× faster |
| log | 3 elements | 425.0 | 227.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,050.0 | 5,900.0 | 1.87× faster |
| subtract | 1,024 elements | 812.5 | 433.7 | 1.87× faster |
| fromiter | 3 elements | 641.0 | 342.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| fmin | 3 elements | 457.0 | 243.5 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,400.0 | 1.88× faster |
| integer absolute | 1,024 elements, int64 | 1,069.5 | 568.0 | 1.88× faster |
| abs | 1,024 elements | 739.3 | 391.4 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| true divide | 3 elements | 423.7 | 224.1 | 1.89× faster |
| add | 1,024 elements | 850.1 | 449.4 | 1.89× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 280.0 | 1.89× faster |
| Array protocol: unpickle | 3 int64 elements | 3,815.8 | 2,013.7 | 1.89× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 7,800.0 | 1.90× faster |
| expm1 | 3 elements | 409.0 | 215.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| fmax | 3 elements | 470.5 | 247.5 | 1.90× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,785.0 | 3,040.0 | 1.90× faster |
| integer abs | 1,024 elements, int64 | 1,080.8 | 567.6 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,773.0 | 1,454.7 | 1.91× faster |
| isscalar | 3 elements | 644.5 | 338.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,250.0 | 1.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,340.0 | 1,750.0 | 1.91× faster |
| var | 3 elements | 9,279.0 | 4,856.5 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,127.7 | 590.1 | 1.91× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,500.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,000.0 | 14,500.0 | 1.93× faster |
| square | 3 elements | 383.5 | 198.5 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 476.6 | 245.6 | 1.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| Output reuse: equal | 512 × 3, float64 | 2,020.0 | 1,030.0 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 510.0 | 260.0 | 1.96× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,005.0 | 2,550.0 | 1.96× faster |
| isscalar | 1,024 elements | 646.0 | 329.0 | 1.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,970.0 | 2,020.0 | 1.97× faster |
| bitwise and | 1,024 elements | 1,132.5 | 576.2 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 1,160.0 | 590.0 | 1.97× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| size | 1,024 elements | 256.5 | 130.0 | 1.97× faster |
| 3D vector addition | pre-existing rows | 473.7 | 240.0 | 1.97× faster |
| size | 3 elements | 257.0 | 130.0 | 1.98× faster |
| 2D vector addition | pre-existing rows | 473.0 | 238.9 | 1.98× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,645.0 | 6,890.0 | 1.98× faster |
| array equiv | 1,024 elements | 2,461.0 | 1,242.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,350.0 | 2,700.0 | 1.98× faster |
| nvarray | 1,024 elements | 330.7 | 166.4 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 476.5 | 239.7 | 1.99× faster |
| sinh | 3 elements | 402.0 | 202.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 482.4 | 242.1 | 1.99× faster |
| atleast 2d | 1,024 elements | 556.0 | 278.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 850.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| log10 | 3 elements | 400.0 | 199.5 | 2.01× faster |
| concatenate | 3 elements | 801.0 | 398.5 | 2.01× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,120.0 | 1,550.0 | 2.01× faster |
| left shift | 1,024 elements | 1,683.8 | 836.0 | 2.01× faster |
| atleast 2d | 3 elements | 557.0 | 276.5 | 2.01× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,875.0 | 12,345.0 | 2.01× faster |
| square | 1,024 elements | 694.5 | 344.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 479.7 | 237.3 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,150.0 | 2,050.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 5,713.2 | 2,821.5 | 2.02× faster |
| arctan | 3 elements | 392.0 | 193.5 | 2.03× faster |
| arcsin | 3 elements | 407.5 | 201.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,200.0 | 2.03× faster |
| array | 3 elements | 378.1 | 186.0 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,800.0 | 2.04× faster |
| empty | 1,024 elements | 234.5 | 115.1 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 7,800.0 | 2.04× faster |
| ndim | 3 elements | 226.5 | 111.0 | 2.04× faster |
| mod | 1,024 elements | 15,222.0 | 7,450.7 | 2.04× faster |
| ndim | 1,024 elements | 226.0 | 110.5 | 2.05× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| remainder | 1,024 elements | 15,153.0 | 7,397.1 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 9,000.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,650.0 | 3,200.0 | 2.08× faster |
| Array method: copy | 3 elements | 285.5 | 137.3 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,250.0 | 600.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,450.0 | 695.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: invert | 8 × 3, int64 | 460.0 | 220.0 | 2.09× faster |
| rint | 3 elements | 413.5 | 197.5 | 2.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 5,640.0 | 2,690.0 | 2.10× faster |
| bitwise xor | 1,024 elements | 1,206.0 | 574.8 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| fmin.different | 3 elements | 439.5 | 209.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,200.0 | 570.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,850.0 | 8,950.0 | 2.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,750.0 | 830.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 450.0 | 2.11× faster |
| degrees | 3 elements | 385.3 | 182.1 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,640.0 | 2,190.0 | 2.12× faster |
| log2 | 3 elements | 416.5 | 196.5 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,150.0 | 2,900.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| prod | 1,024 elements | 2,552.5 | 1,203.0 | 2.12× faster |
| rad2deg | 3 elements | 399.3 | 188.1 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| logical xor | 3 elements | 432.7 | 203.4 | 2.13× faster |
| Array method: flatten | 3 elements | 285.7 | 134.2 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,050.0 | 8,400.0 | 2.15× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 670.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| radians | 3 elements | 396.0 | 183.8 | 2.15× faster |
| integer remainder | 3 elements, int64 | 451.5 | 209.4 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,230.0 | 570.0 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 449.1 | 206.5 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,300.0 | 8,400.0 | 2.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 850.0 | 390.0 | 2.18× faster |
| logical or | 3 elements | 439.1 | 201.3 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| deg2rad | 3 elements | 385.2 | 176.0 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,800.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 2,020.0 | 920.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 870.0 | 395.0 | 2.20× faster |
| operator.left shift | 1,024 elements | 1,760.6 | 799.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 454.8 | 206.3 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 12,100.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,750.0 | 12,100.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 7,000.0 | 2.21× faster |
| arcsinh | 3 elements | 434.0 | 196.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 12,100.0 | 2.21× faster |
| integer multiply | 1,024 elements, int64 | 1,178.5 | 532.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,950.0 | 12,100.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,750.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 870.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 650.0 | 2.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 870.0 | 390.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 840.0 | 2.24× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,230.1 | 549.4 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| dot | 1,024 elements | 817.3 | 362.6 | 2.25× faster |
| matmul | 1,024 elements | 1,085.8 | 480.1 | 2.26× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 432.5 | 190.7 | 2.27× faster |
| Output reuse: round | 8 × 3, float64 | 1,180.0 | 520.0 | 2.27× faster |
| Array method: astype | 1,024 elements | 1,040.5 | 458.2 | 2.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 750.0 | 330.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,150.0 | 11,500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,950.0 | 11,400.0 | 2.28× faster |
| left shift | 3 elements | 425.4 | 186.8 | 2.28× faster |
| isneginf | 1,024 elements | 2,741.0 | 1,203.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| Output reuse: stack | 512 × 3, float64 | 10,350.0 | 4,530.0 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| integer less | 3 elements, int64 | 437.2 | 191.2 | 2.29× faster |
| floor | 3 elements | 404.6 | 176.9 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,200.0 | 11,450.0 | 2.29× faster |
| greater equal | 3 elements | 435.8 | 190.4 | 2.29× faster |
| operator.xor | 1,024 elements | 1,258.1 | 548.9 | 2.29× faster |
| array split | 1,024 elements | 6,673.5 | 2,909.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| bincount | 3 elements | 474.5 | 206.5 | 2.30× faster |
| right shift | 3 elements | 416.7 | 181.0 | 2.30× faster |
| Output reuse: maximum | 8 × 3, float64 | 760.0 | 330.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 437.5 | 189.7 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,110.0 | 480.0 | 2.31× faster |
| integer greater | 3 elements, int64 | 438.7 | 189.3 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,197.3 | 515.0 | 2.32× faster |
| less equal | 3 elements | 436.4 | 187.7 | 2.32× faster |
| concatenate | 1,024 elements | 1,373.0 | 589.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 471.2 | 202.2 | 2.33× faster |
| equal | 3 elements | 436.7 | 187.2 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 480.0 | 2.33× faster |
| integer less equal | 3 elements, int64 | 439.5 | 188.2 | 2.34× faster |
| bitwise xor | 3 elements | 437.8 | 187.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 11,500.0 | 2.35× faster |
| less | 3 elements | 440.7 | 187.6 | 2.35× faster |
| integer pow | 3 elements, int64 | 430.5 | 183.2 | 2.35× faster |
| greater | 3 elements | 440.1 | 186.9 | 2.35× faster |
| transpose | 16 × 64 | 401.5 | 170.0 | 2.36× faster |
| cumprod | 1,024 elements | 5,124.3 | 2,168.1 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| bitwise and | 3 elements | 439.8 | 186.0 | 2.36× faster |
| Array method: astype | 3 elements | 382.2 | 161.5 | 2.37× faster |
| isinf | 3 elements | 441.0 | 186.0 | 2.37× faster |
| isfinite | 3 elements | 440.0 | 185.5 | 2.37× faster |
| signbit | 3 elements | 439.0 | 185.0 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 400.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 447.4 | 188.0 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 468.5 | 196.4 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| integer power | 3 elements, int64 | 433.5 | 181.6 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| column stack | 1,024 elements | 3,492.0 | 1,460.0 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,195.7 | 917.1 | 2.39× faster |
| minimum | 3 elements | 437.2 | 182.3 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| arctan2 | 3 elements | 487.3 | 203.0 | 2.40× faster |
| isnan | 3 elements | 445.5 | 185.5 | 2.40× faster |
| bitwise or | 3 elements | 447.8 | 186.1 | 2.41× faster |
| not equal | 3 elements | 452.2 | 187.9 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,208.8 | 916.9 | 2.41× faster |
| integer add | 3 elements, int64 | 427.7 | 177.5 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| sin | 3 elements | 402.1 | 166.3 | 2.42× faster |
| split | 1,024 elements | 7,508.0 | 3,099.0 | 2.42× faster |
| linspace: dtype=int64 | 512 samples | 7,830.0 | 3,230.0 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,930.0 | 1,620.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 6,950.0 | 2.43× faster |
| tan | 3 elements | 407.4 | 167.5 | 2.43× faster |
| ceil | 3 elements | 398.2 | 163.7 | 2.43× faster |
| arange | 3 elements | 438.0 | 179.8 | 2.44× faster |
| round.decimals | 3 elements | 2,721.0 | 1,116.5 | 2.44× faster |
| operator.divmod | 3 elements | 1,142.0 | 468.2 | 2.44× faster |
| array split | 3 elements | 5,893.0 | 2,415.0 | 2.44× faster |
| logical and | 3 elements | 436.4 | 178.8 | 2.44× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| integer subtract | 3 elements, int64 | 431.6 | 176.5 | 2.45× faster |
| copy | 3 elements | 517.5 | 211.5 | 2.45× faster |
| indices | 32 × 32 | 3,854.0 | 1,573.0 | 2.45× faster |
| cos | 3 elements | 391.4 | 159.6 | 2.45× faster |
| around.decimals | 3 elements | 2,759.5 | 1,124.5 | 2.45× faster |
| integer multiply | 3 elements, int64 | 435.6 | 177.3 | 2.46× faster |
| Arguments: interp period | 512 elements | 21,315.0 | 8,660.0 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,160.0 | 470.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,450.0 | 2.48× faster |
| maximum | 3 elements | 438.0 | 176.1 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 374.5 | 150.5 | 2.49× faster |
| squared distance | 1,024 elements | 1,901.6 | 762.7 | 2.49× faster |
| hypot | 3 elements | 435.6 | 174.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,700.0 | 1,480.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| flatnonzero | 1,024 elements | 4,895.5 | 1,957.0 | 2.50× faster |
| inner | 1,024 elements | 1,027.5 | 410.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 2,600.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| transpose | 1 × 3 | 398.5 | 157.0 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| integer divmod | 3 elements, int64 | 1,105.5 | 433.3 | 2.55× faster |
| operator.matmul | 1,024 elements | 1,044.0 | 409.0 | 2.55× faster |
| nonzero | 1,024 elements | 4,542.5 | 1,778.5 | 2.55× faster |
| Output reuse: log10 | 8 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| integer operator.power | 1,024 elements, int64 | 2,310.0 | 902.1 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: add | 8 × 3, float64 | 720.0 | 280.0 | 2.57× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 280.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.remainder | 3 elements, int64 | 490.8 | 189.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| operator.floordiv | 3 elements | 503.5 | 192.8 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,100.0 | 2.62× faster |
| nanmax | 1,024 elements, finite/NaN | 3,228.0 | 1,231.5 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,250.0 | 2,000.0 | 2.62× faster |
| split | 3 elements | 6,528.5 | 2,486.0 | 2.63× faster |
| invert | 3 elements | 409.9 | 156.0 | 2.63× faster |
| Array method: copy | 1,024 elements | 535.7 | 203.6 | 2.63× faster |
| Array method: flatten | 1,024 elements | 536.8 | 203.7 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| arccos | 3 elements | 415.0 | 157.4 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 3,274.0 | 1,241.5 | 2.64× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,540.0 | 960.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| integer positive | 3 elements, int64 | 390.3 | 147.3 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| shape | 3 elements | 233.5 | 88.0 | 2.65× faster |
| squared length | 1,024 elements | 916.1 | 345.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: subtract | 8 × 3, float64 | 720.0 | 270.0 | 2.67× faster |
| Output reuse: multiply | 8 × 3, float64 | 720.0 | 270.0 | 2.67× faster |
| result type | 1,024 elements | 216.6 | 81.2 | 2.67× faster |
| nonzero | 3 elements | 586.0 | 219.5 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 6,515.0 | 2,440.0 | 2.67× faster |
| Output reuse: clip | 8 × 3, float64 | 2,310.0 | 865.0 | 2.67× faster |
| sign | 3 elements | 400.0 | 149.6 | 2.67× faster |
| integer negative | 3 elements, int64 | 397.1 | 148.5 | 2.67× faster |
| shape | 1,024 elements | 234.0 | 87.5 | 2.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,366.0 | 12,102.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.0 | 153.5 | 2.68× faster |
| result type | 3 elements | 216.6 | 80.7 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| linspace: dtype=float64 | 512 samples | 6,230.0 | 2,320.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,100.0 | 4,500.0 | 2.69× faster |
| bitwise not | 3 elements | 386.4 | 143.4 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| bitwise invert | 3 elements | 387.1 | 142.7 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,800.0 | 2.72× faster |
| integer absolute | 3 elements, int64 | 392.4 | 143.9 | 2.73× faster |
| Output reuse: negative | 512 × 3, float64 | 1,420.0 | 520.0 | 2.73× faster |
| integer abs | 3 elements, int64 | 391.4 | 142.9 | 2.74× faster |
| integer operator.power | 3 elements, int64 | 466.5 | 169.9 | 2.75× faster |
| operator.left shift | 3 elements | 480.6 | 174.8 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| operator.xor | 3 elements | 478.9 | 173.2 | 2.77× faster |
| interp.unordered | 1,024 elements | 37,469.5 | 13,525.0 | 2.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| positive | 3 elements | 411.4 | 147.6 | 2.79× faster |
| operator.right shift | 3 elements | 481.3 | 172.6 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 265.0 | 2.79× faster |
| arcsinh | 1,024 elements | 18,221.5 | 6,519.0 | 2.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,755.0 | 12,070.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| count nonzero | 3 elements | 306.0 | 109.0 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,560.0 | 910.0 | 2.81× faster |
| Output reuse: fmin | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| empty like | 1,024 elements | 502.5 | 178.5 | 2.82× faster |
| Array protocol: iter | 1,024 int64 elements | 32,639.0 | 11,585.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,950.0 | 2.82× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,600.0 | 920.0 | 2.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,500.0 | 5,130.0 | 2.83× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,150.0 | 760.0 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 473.6 | 167.3 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| integer maximum | 3 elements, int64 | 436.9 | 154.1 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 478.9 | 168.5 | 2.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 390.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 485.3 | 170.4 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 485.9 | 170.3 | 2.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,850.0 | 2,400.0 | 2.85× faster |
| unravel index | 3 elements | 926.5 | 324.5 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 483.5 | 169.1 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 483.6 | 168.9 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 488.1 | 169.9 | 2.87× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 488.8 | 169.8 | 2.88× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,444.9 | 501.6 | 2.88× faster |
| integer minimum | 3 elements, int64 | 438.4 | 151.9 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 30,795.0 | 10,575.0 | 2.91× faster |
| fliplr | 1,024 elements | 402.5 | 138.0 | 2.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,950.0 | 2.92× faster |
| logical not | 3 elements | 449.5 | 153.5 | 2.93× faster |
| Array method: prod | 3 elements | 676.5 | 230.0 | 2.94× faster |
| 3D vector absolute value | pre-existing rows | 407.8 | 138.3 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 409.3 | 138.6 | 2.95× faster |
| isposinf | 1,024 elements | 3,303.5 | 1,118.5 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 479.7 | 162.3 | 2.96× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,300.0 | 2.96× faster |
| absolute | 3 elements | 404.3 | 136.5 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,350.0 | 2.96× faster |
| integer operator.subtract | 3 elements, int64 | 484.2 | 163.2 | 2.97× faster |
| integer operator.add | 3 elements, int64 | 472.1 | 159.0 | 2.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,070.0 | 360.0 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,250.0 | 2,100.0 | 2.98× faster |
| fliplr | 3 elements | 403.0 | 135.0 | 2.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,500.0 | 5,500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,000.0 | 1,000.0 | 3.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 46,780.0 | 15,570.0 | 3.00× faster |
| negative | 3 elements | 431.0 | 143.3 | 3.01× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,100.0 | 365.0 | 3.01× faster |
| reshape | 1,024 elements | 768.5 | 254.5 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 5,450.0 | 3.03× faster |
| linspace: endpoint=False | 512 samples | 4,970.0 | 1,640.0 | 3.03× faster |
| Output reuse: concatenate | 512 × 3, float64 | 8,380.0 | 2,760.0 | 3.04× faster |
| abs | 3 elements | 415.3 | 136.3 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,850.0 | 5,200.0 | 3.05× faster |
| Output reuse: amax | 512 × 3, float64 | 17,230.0 | 5,650.0 | 3.05× faster |
| where | 1,024 elements | 2,302.3 | 753.9 | 3.05× faster |
| unique: return counts | 512 elements | 13,165.0 | 4,310.0 | 3.05× faster |
| sqrt | 3 elements | 397.6 | 130.1 | 3.06× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,860.0 | 1,260.0 | 3.06× faster |
| Output reuse: amin | 512 × 3, float64 | 17,200.0 | 5,610.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: index range | 512 × 3, float64 | 30,880.0 | 10,030.0 | 3.08× faster |
| linspace: dtype=bool | 512 samples | 7,175.0 | 2,330.0 | 3.08× faster |
| linspace: retstep=True | 512 samples | 5,785.0 | 1,875.0 | 3.09× faster |
| array equal | 3 elements | 1,392.5 | 451.0 | 3.09× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 670.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 4,900.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,600.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 4,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 4,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,450.0 | 785.0 | 3.12× faster |
| integer subtract | 1,024 elements, int64 | 1,148.3 | 367.5 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 4,000.0 | 3.12× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| integer operator.negative | 3 elements, int64 | 413.1 | 132.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| eye | 32 × 32 | 1,697.5 | 541.5 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: less equal | 8 × 3, float64 | 755.0 | 240.0 | 3.15× faster |
| take | 1,024 elements | 4,362.5 | 1,385.5 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,000.0 | 3.15× faster |
| copy | 1,024 elements | 841.5 | 267.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,900.0 | 3.15× faster |
| Array method: all | 1,024 elements | 2,554.7 | 809.8 | 3.15× faster |
| bool | scalar 3 | 278.5 | 88.0 | 3.16× faster |
| bool | scalar 1,024 | 278.5 | 88.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: equal | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| integer add | 1,024 elements, int64 | 1,160.4 | 366.1 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,300.0 | 3.17× faster |
| reshape | 3 elements | 746.0 | 235.0 | 3.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.0 | 710.0 | 3.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 907.6 | 284.9 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 4,300.0 | 3.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 16,700.0 | 3.19× faster |
| broadcast arrays | 1,024 elements | 1,307.5 | 409.5 | 3.19× faster |
| array equiv | 3 elements | 1,805.5 | 565.0 | 3.20× faster |
| diag | 3 elements | 1,126.5 | 352.5 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,040.0 | 3,140.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 390.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,300.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 594.5 | 185.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 425.7 | 132.4 | 3.22× faster |
| Output reuse: greater | 8 × 3, float64 | 760.0 | 235.0 | 3.23× faster |
| integer operator.positive | 3 elements, int64 | 426.7 | 131.9 | 3.24× faster |
| 3D vector unary plus | pre-existing rows | 427.1 | 132.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: less | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 240.0 | 3.25× faster |
| vstack | 1,024 elements | 3,083.0 | 948.5 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 3,800.0 | 3.26× faster |
| integer operator.invert | 3 elements, int64 | 429.2 | 131.4 | 3.27× faster |
| sort | 3 elements, non-monotonic | 967.5 | 296.0 | 3.27× faster |
| broadcast arrays | 3 elements | 1,278.5 | 391.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 4,200.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,800.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 1,135.0 | 345.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 500.0 | 3.30× faster |
| Arguments: take clip | 512 × 3, float64 | 6,450.0 | 1,950.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| frombuffer.offset | 3 elements | 610.0 | 182.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,550.0 | 3.35× faster |
| integer operator.add | 1,024 elements, int64 | 1,179.5 | 351.4 | 3.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,550.0 | 1,950.0 | 3.36× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,600.0 | 16,800.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,000.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,710.0 | 800.0 | 3.39× faster |
| integer operator.absolute | 3 elements, int64 | 428.0 | 126.2 | 3.39× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Array method: min | 3 elements | 697.2 | 204.6 | 3.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,430.0 | 710.0 | 3.42× faster |
| eye | 2 × 2 | 1,420.0 | 414.5 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,750.0 | 4,300.0 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,500.0 | 3.43× faster |
| Output reuse: sum | 512 × 3, float64 | 8,020.0 | 2,335.0 | 3.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,645.0 | 1,930.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| random.rand | 3 elements | 674.5 | 195.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,850.0 | 1,400.0 | 3.46× faster |
| diag | 32 elements | 1,549.0 | 447.0 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| distance | 1,024 elements | 2,716.3 | 783.3 | 3.47× faster |
| column stack | 3 elements | 2,191.5 | 631.5 | 3.47× faster |
| isclose | 1,024 elements | 19,169.0 | 5,520.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 4,100.0 | 3.49× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 530.0 | 3.49× faster |
| Array method: sum | 1,024 elements | 990.8 | 283.2 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,500.0 | 3.51× faster |
| Array method: max | 3 elements | 709.7 | 201.9 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,233.0 | 349.1 | 3.53× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.5 | 103.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,740.0 | 490.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,450.0 | 3,500.0 | 3.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| cumsum | 1,024 elements | 4,240.5 | 1,188.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 945.5 | 264.5 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,440.0 | 960.0 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,480.0 | 1,250.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: stack | 8 × 3, float64 | 2,850.0 | 790.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 4,100.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,100.0 | 3.61× faster |
| flatnonzero | 3 elements | 1,120.5 | 310.0 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,315.0 | 640.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 970.1 | 268.1 | 3.62× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 315.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,800.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,400.0 | 3.63× faster |
| identity | 2 × 2 | 1,637.5 | 450.5 | 3.63× faster |
| 2D vector negation | pre-existing rows | 442.4 | 121.7 | 3.64× faster |
| vstack | 3 elements | 2,412.5 | 663.0 | 3.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,550.0 | 700.0 | 3.64× faster |
| 3D vector negation | pre-existing rows | 443.6 | 121.7 | 3.65× faster |
| moveaxis | 1 × 3 | 2,361.5 | 646.0 | 3.66× faster |
| diff | 3 elements | 2,032.5 | 555.5 | 3.66× faster |
| divmod | 3 elements | 1,106.9 | 302.3 | 3.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 3,300.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 985.6 | 268.6 | 3.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 970.0 | 3.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 395.0 | 3.67× faster |
| moveaxis | 16 × 64 | 2,373.5 | 646.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 979.2 | 266.5 | 3.67× faster |
| intp | scalar 1,024 | 314.5 | 85.5 | 3.68× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,105.0 | 3,560.0 | 3.68× faster |
| intp | scalar 3 | 315.0 | 85.5 | 3.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,003.0 | 271.4 | 3.70× faster |
| int64 | scalar 3 | 314.5 | 85.0 | 3.70× faster |
| int64 | scalar 1,024 | 317.0 | 85.5 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 3,800.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,020.0 | 810.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,700.0 | 3.73× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,380.0 | 370.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 970.0 | 259.9 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,007.2 | 268.7 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,690.0 | 1,250.0 | 3.75× faster |
| unique: return index | 512 elements | 16,435.0 | 4,380.0 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 610.6 | 162.4 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,023.9 | 272.2 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,033.7 | 274.6 | 3.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,600.0 | 6,800.0 | 3.76× faster |
| trace | 32 × 32 | 1,227.5 | 326.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,009.3 | 267.9 | 3.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,300.0 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,020.8 | 270.4 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 995.0 | 263.5 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.0 | 1,180.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,020.0 | 269.1 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,044.3 | 274.8 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,125.0 | 2,660.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,043.2 | 273.8 | 3.81× faster |
| rollaxis | 1 × 3 | 717.0 | 188.0 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,450.0 | 380.0 | 3.82× faster |
| rollaxis | 16 × 64 | 712.5 | 186.5 | 3.82× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,400.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,041.0 | 272.0 | 3.83× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 480.0 | 3.83× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,695.0 | 960.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 3,650.0 | 3.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,300.0 | 6,800.0 | 3.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,800.0 | 2,015.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,860.0 | 480.0 | 3.88× faster |
| allclose | 1,024 elements | 21,189.5 | 5,452.5 | 3.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,505.0 | 1,930.0 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,080.0 | 790.0 | 3.90× faster |
| stack | 1,024 elements | 3,136.5 | 804.3 | 3.90× faster |
| positive | 1,024 elements | 858.8 | 219.2 | 3.92× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,450.0 | 370.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| diff | 1,024 elements | 2,843.5 | 723.5 | 3.93× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,280.0 | 580.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 3,800.0 | 3.93× faster |
| identity | 32 × 32 | 2,289.5 | 581.5 | 3.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,535.0 | 640.0 | 3.96× faster |
| Array method: any | 3 elements | 1,456.5 | 367.5 | 3.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 1,700.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,700.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 3,700.0 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| Output reuse: take | 512 × 3, float64 | 6,700.0 | 1,670.0 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,700.0 | 4.03× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,340.0 | 580.0 | 4.03× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.0 | 460.0 | 4.04× faster |
| meshgrid | two 32-element vectors | 13,267.0 | 3,280.5 | 4.04× faster |
| Array protocol: contains | 1,024 int64 elements | 2,226.0 | 550.4 | 4.04× faster |
| determinant | 32 × 32 | 10,889.5 | 2,684.3 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,750.0 | 1,170.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| ravel multi index | 3 elements | 1,062.0 | 259.5 | 4.09× faster |
| trace | 1 × 3 | 1,221.0 | 297.5 | 4.10× faster |
| cross | 1,024 × 3 | 26,147.0 | 6,327.9 | 4.13× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| take | 3 elements | 1,028.0 | 248.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,150.0 | 2,680.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,250.0 | 300.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,550.0 | 4.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,850.0 | 6,150.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 2,900.0 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 771.5 | 183.2 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| ix  | 1,024 elements | 2,163.5 | 513.3 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 775.3 | 183.4 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 772.3 | 182.5 | 4.23× faster |
| 2D vector addition | existing row, tuple as right operand | 771.6 | 181.6 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,690.0 | 2,280.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 771.2 | 180.7 | 4.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,925.0 | 450.0 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as right operand | 783.3 | 183.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,305.0 | 1,935.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 810.2 | 187.7 | 4.32× faster |
| broadcast to | 1,024 elements | 2,368.5 | 547.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| ix  | 3 elements | 2,142.2 | 494.0 | 4.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,860.0 | 1,810.0 | 4.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,860.0 | 1,810.0 | 4.34× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,350.0 | 1,000.0 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 815.9 | 187.5 | 4.35× faster |
| integer positive | 1,024 elements, int64 | 927.5 | 213.0 | 4.35× faster |
| 3D vector addition | existing row, tuple as right operand | 808.1 | 185.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,550.0 | 1,500.0 | 4.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 819.3 | 187.3 | 4.37× faster |
| full | 3 elements | 847.0 | 193.5 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 815.5 | 186.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 810.4 | 184.7 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.4 | 174.8 | 4.39× faster |
| expand dims | 1,024 elements | 1,460.5 | 332.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 792.4 | 179.6 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 2,800.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| linalg.det | 32 × 32 | 11,918.5 | 2,689.5 | 4.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,150.0 | 710.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 817.1 | 183.8 | 4.45× faster |
| Output reuse: mean | 512 × 3, float64 | 11,210.0 | 2,515.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,550.0 | 5,500.0 | 4.46× faster |
| broadcast to | 3 elements | 2,268.5 | 508.0 | 4.47× faster |
| expand dims | 3 elements | 1,480.5 | 331.5 | 4.47× faster |
| all | 1,024 elements | 3,326.2 | 743.7 | 4.47× faster |
| rad2deg | 1,024 elements | 2,145.7 | 479.5 | 4.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,020.0 | 450.0 | 4.49× faster |
| full like | 3 elements | 1,145.5 | 255.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,350.0 | 300.0 | 4.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,175.0 | 260.0 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 815.0 | 179.4 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| interp.unordered | 3 elements | 921.5 | 202.0 | 4.56× faster |
| degrees | 1,024 elements | 2,274.4 | 497.3 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,300.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| integer true divide | 3 elements, int64 | 1,002.8 | 218.6 | 4.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,710.0 | 6,465.0 | 4.60× faster |
| integer divide | 3 elements, int64 | 1,009.1 | 219.4 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,600.0 | 5,100.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| matmul | 3 elements | 889.6 | 191.6 | 4.64× faster |
| broadcast shapes | 1,024 elements | 1,299.0 | 279.5 | 4.65× faster |
| where | 3 elements | 948.4 | 203.5 | 4.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 5,550.0 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,055.0 | 6,440.0 | 4.67× faster |
| Output reuse: var | 512 × 3, float64 | 31,115.0 | 6,635.0 | 4.69× faster |
| stack | 3 elements | 2,349.2 | 500.9 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| interp | 3 elements | 1,037.0 | 219.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: var correction | 512 × 3, float64 | 28,885.0 | 6,080.0 | 4.75× faster |
| Arguments: unique equal nan | 512 elements | 14,515.0 | 3,050.0 | 4.76× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,390.0 | 1,550.0 | 4.77× faster |
| Output reuse: std | 512 × 3, float64 | 32,230.0 | 6,750.0 | 4.77× faster |
| outer | 1,024 elements | 16,195.0 | 3,386.5 | 4.78× faster |
| full like | 1,024 elements | 1,460.5 | 304.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| integer operator.positive | 1,024 elements, int64 | 973.5 | 200.4 | 4.86× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,465.0 | 6,060.0 | 4.86× faster |
| broadcast shapes | 3 elements | 1,358.0 | 279.0 | 4.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,460.0 | 710.0 | 4.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,250.0 | 4.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,090.0 | 630.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,390.0 | 690.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,100.0 | 6,120.0 | 4.92× faster |
| vecdot | 3 elements | 815.0 | 165.5 | 4.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.0 | 670.0 | 4.93× faster |
| full | 1,024 elements | 1,171.5 | 237.0 | 4.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,530.0 | 1,720.0 | 4.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,380.0 | 680.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std correction | 512 × 3, float64 | 30,245.0 | 6,045.0 | 5.00× faster |
| array | 1,024 elements | 36,707.0 | 7,318.5 | 5.02× faster |
| Output reuse: radians | 512 × 3, float64 | 3,040.0 | 605.0 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| searchsorted | 3 elements | 1,033.5 | 203.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,150.0 | 1,000.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,945.0 | 1,150.0 | 5.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,140.0 | 800.0 | 5.17× faster |
| repeat | 3 elements | 1,013.0 | 195.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,250.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,680.0 | 510.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 32,928.0 | 6,256.4 | 5.26× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,510.0 | 1,990.0 | 5.28× faster |
| fabs | 1,024 elements | 2,361.0 | 445.5 | 5.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| integer operator.true divide | 3 elements, int64 | 1,057.8 | 198.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| hstack | 1,024 elements | 2,449.1 | 456.8 | 5.36× faster |
| integer operator.matmul | 3 elements, int64 | 930.7 | 173.3 | 5.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,265.0 | 1,160.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,250.0 | 600.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,145.0 | 760.0 | 5.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| Array method: mean | 1,024 elements | 2,656.0 | 484.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,610.0 | 290.0 | 5.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,465.0 | 800.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,715.0 | 2,440.0 | 5.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,750.0 | 1,200.0 | 5.62× faster |
| 2D vector cross product | pre-existing rows | 486.9 | 86.4 | 5.64× faster |
| argmax | 3 elements | 1,022.0 | 181.0 | 5.65× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,120.0 | 550.0 | 5.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| meshgrid | two 3-element vectors | 11,608.5 | 2,036.0 | 5.70× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 210.0 | 5.71× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,150.0 | 550.0 | 5.73× faster |
| Array method: sum | 3 elements | 677.6 | 117.8 | 5.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,395.0 | 590.0 | 5.75× faster |
| std | 1,024 elements | 11,888.5 | 2,061.5 | 5.77× faster |
| repeat | 1,024 elements | 6,814.5 | 1,175.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| sum | 1,024 elements | 1,733.9 | 296.9 | 5.84× faster |
| argsort | 3 elements, non-monotonic | 1,276.5 | 218.5 | 5.84× faster |
| nansum | 1,024 elements, finite/NaN | 10,314.5 | 1,763.0 | 5.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| argmin | 3 elements | 1,061.0 | 179.0 | 5.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,570.0 | 430.0 | 5.98× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,240.0 | 12,235.0 | 5.99× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,735.0 | 790.0 | 5.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,100.0 | 6.00× faster |
| Array method: any | 1,024 elements | 2,327.0 | 383.5 | 6.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,500.0 | 1,070.0 | 6.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,435.0 | 730.0 | 6.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| around | 3 elements | 1,188.0 | 195.0 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,200.0 | 6.17× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 210.0 | 6.19× faster |
| operator.matmul | 3 elements | 904.5 | 146.0 | 6.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,490.0 | 11,020.0 | 6.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,840.0 | 12,145.0 | 6.24× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,065.0 | 330.0 | 6.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,105.0 | 9,435.0 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,100.0 | 4,000.0 | 6.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,470.0 | 9,780.0 | 6.29× faster |
| zeros like: dtype=int | 8 elements | 1,145.0 | 180.0 | 6.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,160.0 | 9,290.0 | 6.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,180.0 | 970.0 | 6.37× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,040.0 | 320.0 | 6.38× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,220.0 | 9,280.0 | 6.38× faster |
| zeros like: dtype=float | 8 elements | 1,150.0 | 180.0 | 6.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,305.0 | 9,230.0 | 6.43× faster |
| Arguments: unique options | 512 elements | 34,000.0 | 5,290.0 | 6.43× faster |
| zeros like: dtype=int | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| zeros like: dtype=float | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| deg2rad | 1,024 elements | 2,031.4 | 315.8 | 6.43× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,310.0 | 9,215.0 | 6.44× faster |
| Array method: mean | 3 elements | 2,146.0 | 332.5 | 6.45× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,365.0 | 3,310.0 | 6.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 2,410.0 | 370.0 | 6.51× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,560.0 | 9,135.0 | 6.52× faster |
| Output reuse: prod | 512 × 3, float64 | 7,120.0 | 1,090.0 | 6.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,320.0 | 10,910.0 | 6.54× faster |
| Output reuse: amin | 8 × 3, float64 | 2,420.0 | 370.0 | 6.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,500.0 | 1,600.0 | 6.56× faster |
| radians | 1,024 elements | 2,128.8 | 322.6 | 6.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,640.0 | 700.0 | 6.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,200.0 | 330.0 | 6.67× faster |
| argwhere | 1,024 elements | 7,447.8 | 1,112.0 | 6.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,700.0 | 8,895.0 | 6.71× faster |
| ones | 1,024 elements | 1,236.3 | 184.1 | 6.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,130.0 | 4,910.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,185.0 | 3,135.0 | 6.76× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,175.0 | 320.0 | 6.80× faster |
| Array method: all | 3 elements | 1,416.2 | 206.7 | 6.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,085.0 | 450.0 | 6.86× faster |
| prod | 3 elements | 1,411.5 | 205.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| ravel multi index | 1,024 elements | 6,293.5 | 911.5 | 6.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,435.0 | 46,200.0 | 6.91× faster |
| Arguments: interp period | 8 elements | 10,760.0 | 1,555.0 | 6.92× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,880.0 | 700.0 | 6.97× faster |
| ones like | 3 elements | 1,305.5 | 187.0 | 6.98× faster |
| Output reuse: sum | 8 × 3, float64 | 2,170.0 | 310.0 | 7.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,545.0 | 220.0 | 7.02× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,850.0 | 3,950.0 | 7.05× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,795.0 | 680.0 | 7.05× faster |
| indices | 2 × 2 | 2,432.5 | 344.5 | 7.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,470.0 | 1,050.0 | 7.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,350.0 | 600.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,750.0 | 650.0 | 7.31× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,670.0 | 8,140.0 | 7.33× faster |
| inner | 3 elements | 934.5 | 127.0 | 7.36× faster |
| Output reuse: prod | 8 × 3, float64 | 2,210.0 | 300.0 | 7.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,375.0 | 8,300.0 | 7.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,355.0 | 8,020.0 | 7.40× faster |
| zeros like | 1,024 elements | 1,430.0 | 192.4 | 7.43× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,785.0 | 7,885.0 | 7.46× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,810.0 | 510.0 | 7.47× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,720.0 | 230.0 | 7.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 2,000.0 | 7.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,585.0 | 7,610.0 | 7.57× faster |
| round | 3 elements | 1,121.9 | 144.1 | 7.79× faster |
| ones | 3 elements | 908.2 | 116.6 | 7.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,900.0 | 7.79× faster |
| ones like | 1,024 elements | 1,850.5 | 236.5 | 7.82× faster |
| any | 3 elements | 2,215.0 | 282.0 | 7.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,050.0 | 260.0 | 7.88× faster |
| mean | 1,024 elements | 3,107.5 | 394.0 | 7.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,365.0 | 680.0 | 7.89× faster |
| Output reuse: all | 8 × 3, float64 | 2,310.0 | 280.0 | 8.25× faster |
| cumsum | 3 elements | 1,616.0 | 195.5 | 8.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,540.0 | 670.0 | 8.27× faster |
| hstack | 3 elements | 1,632.1 | 196.1 | 8.32× faster |
| random.uniform | 3 elements | 2,059.5 | 246.0 | 8.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,565.0 | 6,745.0 | 8.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,380.0 | 640.0 | 8.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,230.0 | 6,780.0 | 8.44× faster |
| linspace: dtype=int64 | 8 samples | 6,355.0 | 750.0 | 8.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,950.0 | 230.0 | 8.48× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,480.0 | 6,885.0 | 8.49× faster |
| zeros like | 3 elements | 1,124.7 | 131.7 | 8.54× faster |
| isneginf | 3 elements | 1,535.5 | 179.5 | 8.55× faster |
| outer | 3 elements | 2,127.5 | 248.5 | 8.56× faster |
| linspace | 1,024 elements | 6,166.7 | 719.2 | 8.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,720.0 | 200.0 | 8.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| dot | 3 elements | 710.0 | 81.4 | 8.72× faster |
| interp.periodic | 3 elements | 10,442.5 | 1,187.5 | 8.79× faster |
| Output reuse: any | 8 × 3, float64 | 2,420.0 | 275.0 | 8.80× faster |
| unique: return index | 8 elements | 5,545.0 | 630.0 | 8.80× faster |
| 3D vector dot product | pre-existing rows | 723.1 | 82.1 | 8.81× faster |
| tile | 1,024 elements | 3,283.0 | 371.5 | 8.84× faster |
| 2D vector dot product | pre-existing rows | 723.8 | 81.4 | 8.89× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,250.0 | 590.0 | 8.90× faster |
| clip | 3 elements | 2,159.9 | 241.8 | 8.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| linspace: dtype=float64 | 8 samples | 5,545.0 | 590.0 | 9.40× faster |
| ptp | 3 elements | 2,399.5 | 255.0 | 9.41× faster |
| diagflat | 3 elements | 4,174.0 | 440.0 | 9.49× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| amin | 3 elements | 1,329.4 | 137.3 | 9.68× faster |
| amax | 3 elements | 1,338.5 | 137.8 | 9.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,050.0 | 210.0 | 9.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,645.0 | 1,700.0 | 9.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,700.0 | 9.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,270.0 | 2,120.0 | 10.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,485.0 | 2,040.0 | 10.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,575.0 | 2,020.0 | 10.19× faster |
| Output reuse: all | 512 × 3, float64 | 10,710.0 | 1,050.0 | 10.20× faster |
| linspace: dtype=bool | 8 samples | 6,020.0 | 590.0 | 10.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,470.0 | 240.0 | 10.29× faster |
| cumprod | 3 elements | 1,517.3 | 146.6 | 10.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,600.0 | 10.75× faster |
| sum | 3 elements | 1,403.0 | 130.3 | 10.77× faster |
| 3D vector squared length | pre-existing rows | 788.8 | 72.7 | 10.85× faster |
| 2D vector squared length | pre-existing rows | 795.8 | 73.0 | 10.90× faster |
| squared length | 3 elements | 780.2 | 71.2 | 10.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,230.0 | 385.0 | 10.99× faster |
| diagflat | 32 elements | 5,632.5 | 512.5 | 10.99× faster |
| linspace: retstep=True | 8 samples | 5,000.0 | 450.0 | 11.11× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,350.0 | 390.0 | 11.15× faster |
| isposinf | 3 elements | 2,020.0 | 178.5 | 11.32× faster |
| unique: axis=0, return counts | 512 × 2 | 235,450.0 | 20,735.0 | 11.36× faster |
| linspace: endpoint=False | 8 samples | 4,580.0 | 400.0 | 11.45× faster |
| nansum | 3 elements, finite/NaN | 4,116.5 | 359.0 | 11.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,720.0 | 320.0 | 11.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,570.0 | 220.0 | 11.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,740.0 | 320.0 | 11.69× faster |
| mean | 3 elements | 2,650.5 | 222.0 | 11.94× faster |
| unique: axis=0, return index | 512 × 2 | 244,280.0 | 20,275.0 | 12.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,400.0 | 12.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,610.0 | 290.0 | 12.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,100.0 | 12.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,750.0 | 1,100.0 | 12.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,145.0 | 21,285.0 | 12.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,400.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,050.0 | 12.86× faster |
| tile | 3 elements | 2,580.5 | 200.5 | 12.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 1,100.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 1,100.0 | 13.36× faster |
| unravel index | 1,024 elements | 15,001.5 | 1,092.5 | 13.73× faster |
| any | 1,024 elements | 3,911.5 | 282.5 | 13.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 1,050.0 | 14.00× faster |
| 3D vector distance | pre-existing rows | 2,052.7 | 143.2 | 14.33× faster |
| 2D vector distance | pre-existing rows | 2,033.1 | 141.5 | 14.37× faster |
| linalg.norm | 3 elements | 1,344.5 | 93.5 | 14.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,400.0 | 1,000.0 | 14.40× faster |
| roll | 1,024 elements | 8,240.0 | 567.0 | 14.53× faster |
| distance | 3 elements | 2,022.4 | 139.1 | 14.54× faster |
| all | 3 elements | 2,088.2 | 142.2 | 14.68× faster |
| 3D vector length (norm) | pre-existing rows | 1,396.2 | 94.2 | 14.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,735.0 | 1,060.0 | 14.84× faster |
| 3D vector squared distance | pre-existing rows | 1,319.7 | 87.8 | 15.03× faster |
| argwhere | 3 elements | 2,347.1 | 155.8 | 15.06× faster |
| squared distance | 3 elements | 1,312.9 | 86.1 | 15.25× faster |
| 2D vector length (norm) | pre-existing rows | 1,417.2 | 92.7 | 15.29× faster |
| Output reuse: mean | 8 × 3, float64 | 4,750.0 | 310.0 | 15.32× faster |
| 2D vector squared distance | pre-existing rows | 1,318.8 | 85.5 | 15.42× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,950.0 | 190.0 | 15.53× faster |
| Output reuse: var | 8 × 3, float64 | 11,575.0 | 740.0 | 15.64× faster |
| nanmax | 3 elements, finite/NaN | 2,761.0 | 176.0 | 15.69× faster |
| linalg.det | 3 × 3 | 2,924.6 | 185.1 | 15.80× faster |
| determinant | 3 × 3 | 2,977.6 | 184.6 | 16.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 300.0 | 16.33× faster |
| roll | 3 elements | 7,271.0 | 441.0 | 16.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| Output reuse: std | 8 × 3, float64 | 12,195.0 | 720.0 | 16.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,560.0 | 210.0 | 16.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,850.0 | 800.0 | 17.31× faster |
| random.randint | 3 elements | 5,046.5 | 289.0 | 17.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,050.0 | 800.0 | 17.56× faster |
| normalize | 3 elements | 2,208.2 | 125.5 | 17.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| unique: return counts | 8 elements | 9,800.0 | 550.0 | 17.82× faster |
| 3D vector normalization | pre-existing rows | 2,315.5 | 129.4 | 17.89× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,230.0 | 290.0 | 18.03× faster |
| 2D vector normalization | pre-existing rows | 2,311.7 | 127.9 | 18.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,075.0 | 605.0 | 18.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,870.0 | 320.0 | 18.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| nanmin | 3 elements, finite/NaN | 2,857.5 | 154.0 | 18.56× faster |
| Output reuse: any | 512 × 3, float64 | 10,275.0 | 550.0 | 18.68× faster |
| linspace | 3 elements | 4,814.2 | 245.4 | 19.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,465.0 | 665.0 | 20.25× faster |
| Arguments: unique equal nan | 8 elements | 10,085.0 | 490.0 | 20.58× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,875.0 | 900.0 | 20.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 700.0 | 21.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 700.0 | 21.14× faster |
| Arguments: unique options | 8 elements | 19,050.0 | 890.0 | 21.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,950.0 | 600.0 | 21.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,000.0 | 600.0 | 21.67× faster |
| Arguments: var correction | 8 × 3, float64 | 11,180.0 | 510.0 | 21.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,250.0 | 550.0 | 22.27× faster |
| Array protocol: contains | 3 int64 elements | 1,692.9 | 72.1 | 23.48× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,400.0 | 600.0 | 24.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,135.0 | 460.0 | 24.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 500.0 | 24.40× faster |
| Arguments: std correction | 8 × 3, float64 | 11,500.0 | 450.0 | 25.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,645.0 | 450.0 | 25.88× faster |
| unique | 3 elements | 7,300.0 | 278.8 | 26.18× faster |
| std | 3 elements | 9,796.5 | 290.5 | 33.72× faster |
| isclose | 3 elements | 15,197.5 | 422.5 | 35.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,485.0 | 1,035.0 | 42.01× faster |
| unique: axis=0, return index | 8 × 2 | 33,735.0 | 640.0 | 52.71× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,540.0 | 920.0 | 54.93× faster |
| unique: axis=0, return counts | 8 × 2 | 39,305.0 | 650.0 | 60.47× faster |
| allclose | 3 elements | 16,370.0 | 261.0 | 62.72× faster |
| cross | 3 elements | 17,052.0 | 136.6 | 124.83× faster |
| 3D vector cross product | pre-existing rows | 17,958.5 | 138.1 | 130.04× faster |
| Array protocol: repr | 3 int64 elements | 21,837.5 | 105.0 | 207.98× faster |
| coplanar | 4 points | 22,088.5 | 70.0 | 315.55× faster |
| coplanar | 1,024 points | 1,418,723.5 | 2,215.0 | 640.51× faster |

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
