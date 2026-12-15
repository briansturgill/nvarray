# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 16:54 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1889/1997**
Median nvarray vs NumPy: **2.57× faster** · Average nvarray vs NumPy: **4.56× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| minimum **NumPy wins** | 1,024 elements | 831.7 | 3,104.0 | 3.73× slower |
| argmin **NumPy wins** | 1,024 elements | 1,300.5 | 4,847.0 | 3.73× slower |
| maximum **NumPy wins** | 1,024 elements | 790.8 | 2,906.6 | 3.68× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 950.0 | 3,100.0 | 3.26× slower |
| trunc **NumPy wins** | 1,024 elements | 734.5 | 2,152.5 | 2.93× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 935.0 | 2,710.0 | 2.90× slower |
| floor **NumPy wins** | 1,024 elements | 764.6 | 2,186.5 | 2.86× slower |
| argmax **NumPy wins** | 1,024 elements | 1,216.0 | 3,449.5 | 2.84× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 940.0 | 2,650.0 | 2.82× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,630.0 | 4,360.0 | 2.67× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,650.0 | 4,340.0 | 2.63× slower |
| fmax **NumPy wins** | 1,024 elements | 855.5 | 2,152.0 | 2.52× slower |
| ceil **NumPy wins** | 1,024 elements | 735.5 | 1,842.3 | 2.50× slower |
| fmin.different **NumPy wins** | 1,024 elements | 799.5 | 1,956.0 | 2.45× slower |
| fmin **NumPy wins** | 1,024 elements | 872.0 | 1,991.5 | 2.28× slower |
| rint **NumPy wins** | 1,024 elements | 749.5 | 1,617.5 | 2.16× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,900.0 | 2.13× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,900.0 | 2.13× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,370.0 | 2,800.0 | 2.04× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,410.0 | 2,800.0 | 1.99× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,400.0 | 39,100.0 | 1.92× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,630.0 | 2,750.0 | 1.69× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,740.0 | 2,930.0 | 1.68× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,595.0 | 2,660.0 | 1.67× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,730.0 | 2,855.0 | 1.65× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 800.0 | 1,260.0 | 1.57× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,805.0 | 2,740.0 | 1.52× slower |
| Array method: max **NumPy wins** | 1,024 elements | 854.4 | 1,295.2 | 1.52× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,600.0 | 1.50× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,438.6 | 5,137.3 | 1.49× slower |
| Array method: min **NumPy wins** | 1,024 elements | 870.8 | 1,300.1 | 1.49× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 750.0 | 1,110.0 | 1.48× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,500.0 | 1.46× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,600.0 | 11,600.0 | 1.35× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,690.0 | 2,270.0 | 1.34× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,193.8 | 4,262.5 | 1.33× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,069.1 | 2,752.5 | 1.33× slower |
| logical and **NumPy wins** | 1,024 elements | 1,527.5 | 2,025.7 | 1.33× slower |
| sign **NumPy wins** | 1,024 elements | 1,714.1 | 2,262.4 | 1.32× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,550.0 | 1.26× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,500.0 | 28,100.0 | 1.25× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 815.0 | 1,010.0 | 1.24× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,962.5 | 25,934.5 | 1.24× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 28,250.0 | 1.23× slower |
| isinf **NumPy wins** | 1,024 elements | 768.0 | 942.0 | 1.23× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,132.9 | 1,389.5 | 1.23× slower |
| not equal **NumPy wins** | 1,024 elements | 696.3 | 853.3 | 1.23× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,030.0 | 3,695.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,400.0 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 4,950.0 | 1.21× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 9,629.0 | 11,617.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,550.0 | 28,300.0 | 1.20× slower |
| equal **NumPy wins** | 1,024 elements | 699.6 | 838.1 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,400.0 | 28,000.0 | 1.20× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,359.5 | 18,027.5 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 6,200.0 | 1.17× slower |
| isnan **NumPy wins** | 1,024 elements | 736.5 | 855.0 | 1.16× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 750.0 | 870.0 | 1.16× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 4,400.0 | 1.16× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,150.0 | 4,770.0 | 1.15× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 9,129.9 | 10,320.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,800.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 23,100.0 | 1.12× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,900.0 | 1.11× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,400.0 | 23,650.0 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 4,850.0 | 1.10× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,077.5 | 8,898.7 | 1.10× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,000.0 | 17,400.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 20,700.0 | 22,500.0 | 1.09× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,630.0 | 1.09× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 8,300.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 23,000.0 | 1.07× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 2,980.0 | 3,200.0 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 1,004.7 | 1,075.0 | 1.07× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 4,900.0 | 1.07× slower |
| true divide **NumPy wins** | 1,024 elements | 997.0 | 1,059.6 | 1.06× slower |
| Arguments: clip aliases **NumPy wins** | 512 × 3, float64 | 3,320.0 | 3,520.0 | 1.06× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,400.0 | 23,600.0 | 1.05× slower |
| logical or **NumPy wins** | 1,024 elements | 1,526.1 | 1,607.5 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 58,500.0 | 61,600.0 | 1.05× slower |
| sqrt out **NumPy wins** | 512 elements | 790.0 | 830.0 | 1.05× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,180.0 | 8,590.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,850.0 | 19,705.0 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,650.0 | 9,000.0 | 1.04× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,600.0 | 21,400.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 59,300.0 | 61,600.0 | 1.04× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,950.0 | 23,800.0 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 4,350.0 | 1.04× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 6,300.0 | 1.03× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,850.0 | 17,400.0 | 1.03× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,400.0 | 10,700.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 91.5 | 94.0 | 1.03× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 71,445.0 | 73,210.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,900.0 | 9,100.0 | 1.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 769.5 | 786.0 | 1.02× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 28,900.0 | 29,500.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 6,100.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.5 | 1.02× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,150.0 | 11,300.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,000.0 | 16,200.0 | 1.01× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 5,050.0 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,566.5 | 6,596.0 | 1.00× slower |
| round **NumPy wins** | 1,024 elements | 1,731.1 | 1,735.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.7 | 52.8 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 3,600.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 6,200.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 6,300.0 | same speed |
| asarray | 1,024 elements | 93.0 | 93.0 | same speed |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 29,800.0 | 29,600.0 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 14,500.0 | 14,400.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 19,000.0 | 1.01× faster |
| asarray | 3 elements | 93.0 | 92.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.0 | 52.4 | 1.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,875.0 | 73,005.0 | 1.01× faster |
| arcsinh | 1,024 elements | 18,103.0 | 17,871.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 26,000.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 17,600.0 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 16,200.0 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 5,000.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 4,900.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 19,600.0 | 1.02× faster |
| Output reuse: cos | 512 × 3, float64 | 4,990.0 | 4,885.0 | 1.02× faster |
| sinh | 1,024 elements | 8,391.0 | 8,206.5 | 1.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,130.0 | 78,360.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,700.0 | 8,500.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,800.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 236.5 | 229.6 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,580.0 | 11,210.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,900.0 | 8,600.0 | 1.03× faster |
| floor divide | 1,024 elements | 13,297.0 | 12,844.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,800.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,000.0 | 26,000.0 | 1.04× faster |
| sin out | 512 elements | 2,825.0 | 2,720.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 19,850.0 | 19,100.0 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 3,800.0 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 4,900.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 16,950.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| signbit | 1,024 elements | 718.0 | 686.5 | 1.05× faster |
| power | 1,024 elements | 17,476.0 | 16,705.5 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,680.0 | 9,240.0 | 1.05× faster |
| pow | 1,024 elements | 17,517.5 | 16,719.5 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 6,740.0 | 6,430.0 | 1.05× faster |
| exp | 1,024 elements | 5,477.5 | 5,210.0 | 1.05× faster |
| log2 | 1,024 elements | 8,844.5 | 8,383.0 | 1.06× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,600.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 338.1 | 320.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,000.0 | 18,900.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 101.7 | 96.1 | 1.06× faster |
| arctan2 | 1,024 elements | 13,351.0 | 12,610.5 | 1.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,762.0 | 25,269.0 | 1.06× faster |
| log10 | 1,024 elements | 5,785.5 | 5,451.0 | 1.06× faster |
| less | 1,024 elements | 749.8 | 705.2 | 1.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 23,280.0 | 21,890.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 13,200.0 | 1.06× faster |
| arctan | 1,024 elements | 5,859.0 | 5,499.5 | 1.07× faster |
| Output reuse: exp | 512 × 3, float64 | 8,315.0 | 7,790.0 | 1.07× faster |
| round.decimals | 1,024 elements | 3,933.5 | 3,667.0 | 1.07× faster |
| around | 1,024 elements | 1,667.0 | 1,552.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,900.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,289.5 | 5,835.5 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,760.0 | 9,965.0 | 1.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 3,700.0 | 1.08× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| around.decimals | 1,024 elements | 3,958.5 | 3,636.5 | 1.09× faster |
| greater | 1,024 elements | 694.5 | 638.0 | 1.09× faster |
| log | 1,024 elements | 5,564.0 | 5,107.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,950.0 | 18,300.0 | 1.09× faster |
| divmod | 1,024 elements | 13,888.0 | 12,738.0 | 1.09× faster |
| hypot | 1,024 elements | 5,448.7 | 4,996.2 | 1.09× faster |
| log1p | 1,024 elements | 7,568.0 | 6,935.5 | 1.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 6,400.0 | 1.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,075.0 | 72,855.0 | 1.10× faster |
| arccos | 1,024 elements | 6,673.3 | 6,060.5 | 1.10× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 6,350.0 | 1.10× faster |
| ptp | 1,024 elements | 2,934.5 | 2,659.5 | 1.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 24,450.0 | 22,100.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,601.5 | 77,248.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 18,200.0 | 1.11× faster |
| vecdot | 1,024 elements | 885.0 | 796.5 | 1.11× faster |
| cos | 1,024 elements | 4,320.9 | 3,884.5 | 1.11× faster |
| logical not | 1,024 elements | 1,212.5 | 1,089.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,950.0 | 17,900.0 | 1.11× faster |
| integer divmod | 1,024 elements, int64 | 9,247.3 | 8,254.4 | 1.12× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 31,270.0 | 27,900.0 | 1.12× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,745.0 | 13,110.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| operator.divmod | 1,024 elements | 8,961.2 | 7,954.0 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,015.0 | 7,955.0 | 1.13× faster |
| integer operator.negative | 1,024 elements, int64 | 681.5 | 599.3 | 1.14× faster |
| Array method: tolist | 3 elements | 136.5 | 119.9 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,139.5 | 65,050.0 | 1.14× faster |
| random.rand | 1,024 elements | 7,776.5 | 6,821.0 | 1.14× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,620.0 | 1,420.0 | 1.14× faster |
| integer equal | 1,024 elements, int64 | 769.4 | 668.7 | 1.15× faster |
| integer negative | 1,024 elements, int64 | 721.7 | 627.0 | 1.15× faster |
| left shift | 1,024 elements | 1,736.8 | 1,508.1 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.0 | 17,800.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,600.0 | 19,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,855.0 | 12,000.0 | 1.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 3,800.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 778.3 | 672.0 | 1.16× faster |
| integer less | 1,024 elements, int64 | 782.4 | 674.7 | 1.16× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,220.0 | 7,930.0 | 1.16× faster |
| sin | 1,024 elements | 4,087.3 | 3,514.2 | 1.16× faster |
| tan | 1,024 elements | 6,437.7 | 5,526.1 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,971.0 | 59,167.0 | 1.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 10,170.0 | 8,635.0 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 10,100.0 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 10,100.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 17,800.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 17,450.5 | 14,785.0 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,415.0 | 5,430.0 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,870.0 | 1,580.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 3,800.0 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 17,800.0 | 1.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,040.0 | 875.0 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 800.4 | 672.4 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 4,200.0 | 1.19× faster |
| Output reuse: less | 512 × 3, float64 | 1,060.0 | 890.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 3,400.0 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 802.7 | 673.4 | 1.19× faster |
| integer less equal | 1,024 elements, int64 | 803.4 | 673.7 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,400.0 | 19,500.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 740.0 | 1.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,900.0 | 17,200.0 | 1.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,100.0 | 18,150.0 | 1.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 17,650.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 4,900.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,500.0 | 1.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 4,800.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,800.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| greater equal | 1,024 elements | 717.7 | 582.7 | 1.23× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,090.0 | 5,755.0 | 1.23× faster |
| operator.left shift | 1,024 elements | 1,754.0 | 1,422.2 | 1.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,450.0 | 19,000.0 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,879.5 | 45,241.5 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 4,200.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,550.0 | 17,300.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,600.0 | 6,900.0 | 1.25× faster |
| interp | 1,024 elements | 8,301.0 | 6,641.5 | 1.25× faster |
| Output reuse: power | 512 × 3, float64 | 32,790.0 | 26,095.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,385.0 | 10,620.0 | 1.26× faster |
| amin | 1,024 elements | 1,564.2 | 1,240.2 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 3,800.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,400.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,900.0 | 17,300.0 | 1.27× faster |
| Output reuse: greater | 512 × 3, float64 | 1,065.0 | 840.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,490.0 | 10,630.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,150.0 | 1.27× faster |
| amax | 1,024 elements | 1,569.4 | 1,235.4 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 205.5 | 161.5 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,450.0 | 18,400.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,600.0 | 18,500.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 3,800.0 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,700.0 | 1.28× faster |
| Array method: transpose | 1,024 elements | 244.0 | 191.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 125.0 | 1.28× faster |
| integer operator.not equal | 1,024 elements, int64 | 802.6 | 625.6 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,000.0 | 7,000.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,500.0 | 2,720.0 | 1.29× faster |
| Output reuse: sin | 512 × 3, float64 | 5,400.0 | 4,185.0 | 1.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 3,400.0 | 1.29× faster |
| Array method: transpose | 3 elements | 245.0 | 189.0 | 1.30× faster |
| integer operator.less | 1,024 elements, int64 | 823.2 | 634.4 | 1.30× faster |
| Output reuse: equal | 512 × 3, float64 | 1,130.0 | 870.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 3,300.0 | 1.30× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,550.0 | 7,300.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 166.0 | 126.5 | 1.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 3,200.0 | 1.31× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,530.0 | 6,490.0 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 826.2 | 628.4 | 1.31× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,000.0 | 760.0 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| integer operator.greater equal | 1,024 elements, int64 | 862.4 | 653.9 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,250.0 | 7,000.0 | 1.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,120.0 | 21,145.0 | 1.33× faster |
| random.uniform | 1,024 elements | 9,155.0 | 6,873.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,800.0 | 6,600.0 | 1.33× faster |
| Output reuse: log2 | 8 × 3, float64 | 640.0 | 480.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 7,400.0 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.0 | 2,950.0 | 1.34× faster |
| clip | 1,024 elements | 3,066.4 | 2,285.1 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,800.0 | 6,550.0 | 1.34× faster |
| count nonzero | 1,024 elements | 1,024.5 | 761.5 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,200.0 | 4,600.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,600.0 | 7,100.0 | 1.35× faster |
| bincount | 1,024 elements | 1,525.5 | 1,126.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,100.0 | 1.35× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 450.0 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 470.0 | 1.36× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 440.0 | 1.36× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,100.0 | 5,195.0 | 1.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,000.0 | 18,285.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,550.0 | 12,800.0 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,500.0 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 13,800.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 862.9 | 626.5 | 1.38× faster |
| less equal | 1,024 elements | 738.5 | 535.8 | 1.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,900.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,900.0 | 1.38× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 130.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 4,400.0 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 888.9 | 640.1 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,300.0 | 3,800.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,000.0 | 12,900.0 | 1.40× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,070.0 | 765.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,105.0 | 790.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 4,500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 2,000.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| right shift | 1,024 elements | 1,906.1 | 1,360.1 | 1.40× faster |
| Output reuse: floor divide | 512 × 3, float64 | 31,775.0 | 22,655.0 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,050.0 | 3,600.0 | 1.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,700.0 | 1,920.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,700.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 4,400.0 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,100.0 | 12,100.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,950.0 | 14,100.0 | 1.41× faster |
| float64 | scalar 3 | 127.5 | 90.0 | 1.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,585.0 | 4,640.0 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,200.0 | 840.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,600.0 | 13,700.0 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,650.0 | 13,000.0 | 1.43× faster |
| float64 | scalar 1,024 | 128.5 | 89.5 | 1.44× faster |
| iterable | 1,024 elements | 123.5 | 86.0 | 1.44× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,380.0 | 960.0 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 3,400.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 3,400.0 | 1.44× faster |
| iterable | 3 elements | 124.0 | 86.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,900.0 | 1.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,900.0 | 1.45× faster |
| Array method: reshape | 1,024 elements | 213.1 | 147.1 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,200.0 | 14,600.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| fromiter | 1,024 elements | 17,294.0 | 11,863.0 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 4,300.0 | 1.47× faster |
| integer divide | 1,024 elements, int64 | 2,549.7 | 1,738.5 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 3,400.0 | 1.47× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 4,200.0 | 1.48× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,450.0 | 3,000.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 3,400.0 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 8,608.1 | 5,756.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,600.0 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 8,720.0 | 5,805.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 8,610.7 | 5,718.4 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 4,300.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 4,100.0 | 1.51× faster |
| random.randint | 1,024 elements | 11,897.0 | 7,828.5 | 1.52× faster |
| atleast 1d | 3 elements | 301.5 | 198.0 | 1.52× faster |
| pow | 3 elements | 471.0 | 309.2 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 930.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,230.0 | 800.0 | 1.54× faster |
| operator.right shift | 1,024 elements | 2,044.8 | 1,326.2 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,730.0 | 1,120.0 | 1.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,105.0 | 1,360.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,740.0 | 1,120.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| power | 3 elements | 474.4 | 304.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| Array method: prod | 1,024 elements | 1,752.0 | 1,119.5 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,550.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,500.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 4,200.0 | 1.57× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 29,765.0 | 18,905.0 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 825.8 | 524.3 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 3,650.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,800.0 | 15,700.0 | 1.58× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,200.0 | 1.58× faster |
| integer minimum | 1,024 elements, int64 | 853.0 | 538.2 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,745.0 | 1,100.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,450.0 | 2,800.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,300.0 | 13,400.0 | 1.59× faster |
| random.seed | seed value | 1,439.5 | 905.0 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,300.0 | 15,900.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,300.0 | 2,700.0 | 1.59× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 415.0 | 260.0 | 1.60× faster |
| arange | 1,024 elements | 830.4 | 520.1 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,500.0 | 1.60× faster |
| copysign | 1,024 elements | 2,698.0 | 1,684.0 | 1.60× faster |
| diagonal | 32 × 32 | 688.5 | 429.5 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,100.0 | 15,600.0 | 1.61× faster |
| Output reuse: invert | 512 × 3, int64 | 1,400.0 | 870.0 | 1.61× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,545.0 | 1,580.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,850.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,800.0 | 13,500.0 | 1.61× faster |
| Array method: ravel | 3 elements | 147.0 | 90.9 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,500.0 | 17,000.0 | 1.62× faster |
| Array method: reshape | 3 elements | 215.9 | 133.4 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,750.0 | 13,400.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,650.0 | 17,000.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,550.0 | 15,700.0 | 1.63× faster |
| bitwise xor | 1,024 elements | 1,081.5 | 664.3 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,500.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,500.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,250.0 | 15,500.0 | 1.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,295.0 | 2,630.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,400.0 | 13,050.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 148.1 | 90.3 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 8,100.0 | 1.64× faster |
| atleast 1d | 1,024 elements | 303.0 | 184.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| invert | 1,024 elements | 1,032.5 | 627.6 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,600.0 | 11,300.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 285.0 | 1.65× faster |
| bitwise invert | 1,024 elements | 1,035.3 | 627.4 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,450.0 | 14,200.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,500.0 | 12,400.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 11,250.0 | 1.65× faster |
| negative | 1,024 elements | 706.7 | 427.2 | 1.65× faster |
| add | 3 elements | 428.8 | 259.1 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,500.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,500.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,600.0 | 16,650.0 | 1.66× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 325.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,300.0 | 10,400.0 | 1.66× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,400.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 255.0 | 152.5 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 485.0 | 290.0 | 1.67× faster |
| bitwise not | 1,024 elements | 1,054.2 | 629.2 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,169.7 | 2,485.6 | 1.68× faster |
| frombuffer.writable | 3 elements | 254.5 | 151.5 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 11,900.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 4,400.0 | 1.68× faster |
| bitwise and | 1,024 elements | 1,100.6 | 653.5 | 1.68× faster |
| subtract | 3 elements | 416.5 | 247.2 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 4,500.0 | 1.69× faster |
| multiply | 3 elements | 417.9 | 247.2 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,290.0 | 760.0 | 1.70× faster |
| flip | 3 elements | 461.0 | 271.5 | 1.70× faster |
| nvarray | 3 elements | 192.4 | 113.3 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,750.0 | 2,200.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 13,800.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 3,800.0 | 1.71× faster |
| flip | 1,024 elements | 464.5 | 271.5 | 1.71× faster |
| frombuffer | 1,024 elements | 261.5 | 152.5 | 1.71× faster |
| unique | 1,024 elements | 14,697.5 | 8,562.4 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,950.0 | 2,300.0 | 1.72× faster |
| mod | 3 elements | 483.4 | 281.2 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,450.0 | 14,150.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 295.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: sin | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| integer true divide | 1,024 elements, int64 | 2,896.7 | 1,670.9 | 1.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,300.0 | 15,155.0 | 1.74× faster |
| remainder | 3 elements | 465.7 | 268.1 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,488.9 | 856.4 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 1,041.1 | 598.8 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 519.7 | 298.7 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,400.0 | 5,400.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 12,800.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 660.0 | 1.74× faster |
| frombuffer | 3 elements | 260.5 | 149.5 | 1.74× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,179.0 | 672.4 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,050.0 | 1.76× faster |
| trunc | 3 elements | 376.0 | 214.0 | 1.76× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,670.0 | 950.0 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 1,039.0 | 590.6 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,710.0 | 15,180.0 | 1.76× faster |
| diagonal | 1 × 3 | 706.0 | 401.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 740.0 | 420.0 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,920.0 | 15,260.0 | 1.76× faster |
| zeros | 3 elements | 202.3 | 114.6 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| empty | 3 elements | 198.7 | 112.2 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,525.0 | 15,505.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| var | 1,024 elements | 10,889.5 | 6,121.5 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,140.0 | 640.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,350.0 | 1.79× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,200.0 | 1,790.0 | 1.79× faster |
| squeeze | 1 × 3 | 361.5 | 202.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 1,700.0 | 1.79× faster |
| add | 1,024 elements | 812.1 | 451.3 | 1.80× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,200.0 | 1.81× faster |
| abs | 1,024 elements | 731.7 | 403.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,450.0 | 5,200.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,957.3 | 3,822.6 | 1.82× faster |
| multiply | 1,024 elements | 762.0 | 418.5 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 1,680.0 | 920.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,063.7 | 581.1 | 1.83× faster |
| operator.xor | 1,024 elements | 1,117.4 | 610.0 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,174.5 | 640.7 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| normalize | 1,024 elements | 3,043.7 | 1,653.7 | 1.84× faster |
| floor divide | 3 elements | 450.2 | 244.5 | 1.84× faster |
| subtract | 1,024 elements | 769.8 | 418.0 | 1.84× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,770.0 | 960.0 | 1.84× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,650.0 | 14,450.0 | 1.84× faster |
| true divide | 3 elements | 400.2 | 216.9 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,300.0 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,580.0 | 7,340.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| absolute | 1,024 elements | 748.2 | 403.7 | 1.85× faster |
| ndim | 3 elements | 204.0 | 110.0 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| ndim | 1,024 elements | 204.5 | 109.5 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,050.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,450.0 | 5,050.0 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 3,713.0 | 1,983.4 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,613.0 | 1,395.2 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| copysign | 3 elements | 449.5 | 239.0 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,975.0 | 7,430.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,700.0 | 1.89× faster |
| interp.periodic | 1,024 elements | 48,371.5 | 25,585.0 | 1.89× faster |
| bitwise or | 1,024 elements | 1,027.2 | 543.2 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 1,000.0 | 1.90× faster |
| divide | 3 elements | 408.3 | 214.8 | 1.90× faster |
| 3D vector addition | pre-existing rows | 477.1 | 250.9 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,900.0 | 2,050.0 | 1.90× faster |
| fromiter | 3 elements | 627.0 | 329.5 | 1.90× faster |
| fmin | 3 elements | 471.0 | 247.5 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| size | 1,024 elements | 243.5 | 127.5 | 1.91× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,600.0 | 1.92× faster |
| Output reuse: power | 8 × 3, float64 | 1,170.0 | 610.0 | 1.92× faster |
| fabs | 3 elements | 439.0 | 228.5 | 1.92× faster |
| 2D vector addition | pre-existing rows | 474.8 | 246.8 | 1.92× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,171.1 | 1,122.7 | 1.93× faster |
| empty like | 3 elements | 331.0 | 171.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 2,339.3 | 1,208.2 | 1.94× faster |
| arcsinh | 3 elements | 441.5 | 228.0 | 1.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| Output reuse: square | 512 × 3, float64 | 930.0 | 480.0 | 1.94× faster |
| isscalar | 3 elements | 648.5 | 334.5 | 1.94× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,240.0 | 2,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| size | 3 elements | 246.5 | 126.5 | 1.95× faster |
| sin out | 8 elements | 410.0 | 210.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,250.0 | 3,200.0 | 1.95× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| nvarray | 1,024 elements | 332.8 | 169.3 | 1.97× faster |
| concatenate | 3 elements | 784.5 | 399.0 | 1.97× faster |
| var | 3 elements | 9,184.0 | 4,664.5 | 1.97× faster |
| zeros | 1,024 elements | 391.6 | 198.6 | 1.97× faster |
| isscalar | 1,024 elements | 634.0 | 321.5 | 1.97× faster |
| integer remainder | 3 elements, int64 | 505.0 | 255.9 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 492.2 | 248.5 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,400.0 | 1,210.0 | 1.98× faster |
| remainder | 1,024 elements | 14,584.0 | 7,300.4 | 2.00× faster |
| square | 3 elements | 446.5 | 223.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 950.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,110.0 | 550.0 | 2.02× faster |
| fmax | 3 elements | 483.0 | 238.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,700.0 | 3,800.0 | 2.03× faster |
| arcsin | 3 elements | 410.5 | 202.5 | 2.03× faster |
| array | 3 elements | 366.5 | 180.0 | 2.04× faster |
| atleast 2d | 3 elements | 553.0 | 271.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,550.0 | 8,600.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 3,600.0 | 2.04× faster |
| atleast 2d | 1,024 elements | 555.5 | 272.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 230.0 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,214.4 | 1,080.5 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,050.0 | 8,800.0 | 2.05× faster |
| array equal | 1,024 elements | 2,421.5 | 1,180.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 3,800.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 454.7 | 221.5 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,850.0 | 2.05× faster |
| empty | 1,024 elements | 249.7 | 121.5 | 2.06× faster |
| arctan | 3 elements | 389.5 | 189.5 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 900.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: stack | 512 × 3, float64 | 8,190.0 | 3,970.0 | 2.06× faster |
| square | 1,024 elements | 784.0 | 380.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| mod | 1,024 elements | 14,913.5 | 7,223.3 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,050.0 | 3,400.0 | 2.07× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 390.0 | 2.08× faster |
| sinh | 3 elements | 431.0 | 207.5 | 2.08× faster |
| log1p | 3 elements | 396.0 | 190.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,450.0 | 3,100.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,818.5 | 2,780.8 | 2.09× faster |
| expm1 | 3 elements | 410.0 | 195.5 | 2.10× faster |
| Output reuse: negative | 512 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| exp | 3 elements | 420.0 | 200.0 | 2.10× faster |
| unravel index | 3 elements | 889.5 | 423.5 | 2.10× faster |
| fmin.different | 3 elements | 415.0 | 197.5 | 2.10× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,685.0 | 2,705.0 | 2.10× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,950.0 | 9,000.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 1,071.0 | 507.8 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| bincount | 3 elements | 436.0 | 206.5 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 9,000.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,400.0 | 2.12× faster |
| radians | 3 elements | 418.1 | 197.2 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,250.0 | 2.12× faster |
| degrees | 3 elements | 386.7 | 182.1 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 484.1 | 227.9 | 2.12× faster |
| rint | 3 elements | 409.0 | 192.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| Array method: flatten | 3 elements | 287.5 | 135.1 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 3,800.0 | 2.13× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,290.0 | 605.0 | 2.13× faster |
| Output reuse: abs | 512 × 3, float64 | 885.0 | 415.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,600.0 | 12,000.0 | 2.13× faster |
| 3D vector subtraction | pre-existing rows | 497.9 | 233.1 | 2.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,400.0 | 1,590.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,500.0 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| logical xor | 3 elements | 418.5 | 194.7 | 2.15× faster |
| log | 3 elements | 410.0 | 190.5 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,890.0 | 1,800.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 845.0 | 390.0 | 2.17× faster |
| log2 | 3 elements | 429.0 | 198.0 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 487.9 | 225.0 | 2.17× faster |
| Array method: copy | 3 elements | 272.8 | 125.8 | 2.17× faster |
| matmul | 1,024 elements | 1,035.5 | 476.5 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,500.0 | 11,250.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| logical or | 3 elements | 418.3 | 191.8 | 2.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| prod | 1,024 elements | 2,592.0 | 1,187.5 | 2.18× faster |
| Output reuse: take | 8 × 3, float64 | 1,880.0 | 860.0 | 2.19× faster |
| log10 | 3 elements | 415.0 | 189.5 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,850.0 | 11,800.0 | 2.19× faster |
| concatenate | 1,024 elements | 1,309.5 | 596.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: bincount weights | 8 elements | 595.0 | 270.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,156.5 | 522.9 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,350.0 | 12,300.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,250.0 | 11,350.0 | 2.22× faster |
| rad2deg | 3 elements | 406.5 | 182.5 | 2.23× faster |
| isneginf | 1,024 elements | 2,745.0 | 1,232.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,000.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: remainder | 512 × 3, float64 | 25,305.0 | 11,300.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,650.0 | 11,000.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 986.7 | 438.6 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,035.0 | 460.0 | 2.25× faster |
| cumprod | 1,024 elements | 5,914.2 | 2,614.7 | 2.26× faster |
| integer mod | 3 elements, int64 | 527.9 | 233.2 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,000.0 | 10,600.0 | 2.26× faster |
| integer power | 3 elements, int64 | 447.1 | 196.8 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| arctan2 | 3 elements | 449.7 | 197.5 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,350.0 | 12,000.0 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 850.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| left shift | 3 elements | 453.7 | 198.2 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 425.5 | 185.1 | 2.30× faster |
| empty like | 1,024 elements | 380.5 | 165.5 | 2.30× faster |
| Output reuse: isnan | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| deg2rad | 3 elements | 402.1 | 174.5 | 2.30× faster |
| array split | 1,024 elements | 6,528.5 | 2,829.5 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 3,000.0 | 1,300.0 | 2.31× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 650.0 | 2.31× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,305.8 | 565.7 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| dot | 1,024 elements | 1,016.0 | 439.3 | 2.31× faster |
| signbit | 3 elements | 426.0 | 183.5 | 2.32× faster |
| integer not equal | 3 elements, int64 | 426.6 | 183.7 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,550.0 | 2.32× faster |
| integer less | 3 elements, int64 | 432.5 | 185.9 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 433.5 | 186.1 | 2.33× faster |
| less equal | 3 elements | 464.1 | 199.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| bitwise and | 3 elements | 408.7 | 175.0 | 2.34× faster |
| greater | 3 elements | 440.3 | 188.4 | 2.34× faster |
| right shift | 3 elements | 415.5 | 177.7 | 2.34× faster |
| equal | 3 elements | 425.7 | 181.8 | 2.34× faster |
| not equal | 3 elements | 428.5 | 182.9 | 2.34× faster |
| integer greater | 3 elements, int64 | 432.4 | 184.1 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: add | 512 × 3, float64 | 1,180.0 | 500.0 | 2.36× faster |
| Arguments: searchsorted right | 512 elements | 1,040.0 | 440.0 | 2.36× faster |
| integer less equal | 3 elements, int64 | 439.9 | 185.7 | 2.37× faster |
| bitwise xor | 3 elements | 412.7 | 174.0 | 2.37× faster |
| where(condition): 2d | 512 × 2 | 6,135.0 | 2,585.0 | 2.37× faster |
| isnan | 3 elements | 437.0 | 184.0 | 2.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,640.0 | 1,530.0 | 2.38× faster |
| round.decimals | 3 elements | 2,460.5 | 1,034.0 | 2.38× faster |
| integer multiply | 3 elements, int64 | 410.4 | 172.3 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,030.0 | 2,530.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,670.0 | 700.0 | 2.39× faster |
| split | 1,024 elements | 7,143.5 | 2,994.0 | 2.39× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,290.0 | 2,215.0 | 2.39× faster |
| bitwise or | 3 elements | 421.9 | 176.6 | 2.39× faster |
| isfinite | 3 elements | 440.0 | 184.0 | 2.39× faster |
| Arguments: stack axis | 512 × 3, float64 | 9,140.0 | 3,820.0 | 2.39× faster |
| column stack | 1,024 elements | 3,406.5 | 1,422.0 | 2.40× faster |
| integer add | 3 elements, int64 | 411.5 | 171.7 | 2.40× faster |
| isinf | 3 elements | 441.5 | 184.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| greater equal | 3 elements | 444.0 | 184.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,200.0 | 2.41× faster |
| less | 3 elements | 497.5 | 206.5 | 2.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,180.0 | 485.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| around.decimals | 3 elements | 2,495.5 | 1,023.0 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 2,000.0 | 2.45× faster |
| hypot | 3 elements | 465.7 | 189.7 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 361.0 | 147.0 | 2.46× faster |
| copy | 3 elements | 500.0 | 203.5 | 2.46× faster |
| squared distance | 1,024 elements | 1,868.5 | 759.9 | 2.46× faster |
| integer pow | 3 elements, int64 | 446.8 | 181.7 | 2.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,800.0 | 730.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,410.0 | 570.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,950.0 | 2,000.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| linspace: dtype=int64 | 512 samples | 7,830.0 | 3,160.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 2,700.0 | 2.48× faster |
| operator.matmul | 1,024 elements | 1,005.0 | 404.5 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,650.0 | 2.48× faster |
| Array method: astype | 3 elements | 367.2 | 147.5 | 2.49× faster |
| logical and | 3 elements | 416.5 | 167.2 | 2.49× faster |
| array equiv | 1,024 elements | 3,009.0 | 1,207.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 180.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,300.0 | 4,900.0 | 2.51× faster |
| integer subtract | 3 elements, int64 | 445.1 | 177.2 | 2.51× faster |
| array split | 3 elements | 5,671.0 | 2,257.0 | 2.51× faster |
| maximum | 3 elements | 428.6 | 170.1 | 2.52× faster |
| floor | 3 elements | 412.0 | 163.3 | 2.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,270.0 | 1,690.0 | 2.53× faster |
| minimum | 3 elements | 435.9 | 172.0 | 2.53× faster |
| squared length | 1,024 elements | 882.8 | 347.7 | 2.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,220.0 | 480.0 | 2.54× faster |
| ceil | 3 elements | 404.1 | 158.8 | 2.54× faster |
| 3D vector component-wise division | pre-existing rows | 496.6 | 194.9 | 2.55× faster |
| inner | 1,024 elements | 1,019.0 | 399.5 | 2.55× faster |
| nanmax | 1,024 elements, finite/NaN | 3,206.5 | 1,256.5 | 2.55× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: left shift | 8 × 3, int64 | 845.0 | 330.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,450.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: right shift | 8 × 3, int64 | 850.0 | 330.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: round | 8 × 3, float64 | 1,190.0 | 460.0 | 2.59× faster |
| operator.divmod | 3 elements | 1,139.7 | 440.5 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 471.5 | 182.1 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| integer divmod | 3 elements, int64 | 1,101.9 | 421.5 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| operator.floordiv | 3 elements | 500.6 | 190.2 | 2.63× faster |
| Array method: copy | 1,024 elements | 516.6 | 196.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 2,200.0 | 2.64× faster |
| arange | 3 elements | 455.9 | 172.8 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 475.0 | 180.0 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| transpose | 1 × 3 | 391.5 | 148.0 | 2.65× faster |
| nonzero | 3 elements | 582.0 | 220.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 408.0 | 153.5 | 2.66× faster |
| arccos | 3 elements | 408.9 | 153.8 | 2.66× faster |
| Array method: flatten | 1,024 elements | 550.7 | 207.1 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| transpose | 16 × 64 | 387.0 | 145.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,550.0 | 3,200.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 2,800.0 | 2.68× faster |
| linspace: dtype=float64 | 512 samples | 6,220.0 | 2,320.0 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.0 | 220.0 | 2.68× faster |
| result type | 3 elements | 217.3 | 80.8 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 1,900.0 | 2.71× faster |
| split | 3 elements | 6,398.0 | 2,360.0 | 2.71× faster |
| nanmin | 1,024 elements, finite/NaN | 3,356.0 | 1,236.5 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: interp period | 512 elements | 20,445.0 | 7,495.0 | 2.73× faster |
| result type | 1,024 elements | 217.0 | 79.4 | 2.73× faster |
| cos | 3 elements | 394.3 | 144.0 | 2.74× faster |
| Output reuse: maximum | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| Output reuse: minimum | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| bitwise invert | 3 elements | 390.6 | 142.5 | 2.74× faster |
| 2D vector component-wise division | pre-existing rows | 519.6 | 189.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,980.0 | 720.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: index range | 512 × 3, float64 | 27,620.0 | 10,015.0 | 2.76× faster |
| shape | 1,024 elements | 235.0 | 85.0 | 2.76× faster |
| shape | 3 elements | 235.5 | 85.0 | 2.77× faster |
| bitwise not | 3 elements | 390.1 | 140.8 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 456.1 | 164.4 | 2.77× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,110.0 | 400.0 | 2.77× faster |
| count nonzero | 3 elements | 302.5 | 109.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,600.0 | 4,900.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| invert | 3 elements | 390.6 | 140.6 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 402.1 | 144.5 | 2.78× faster |
| integer positive | 3 elements, int64 | 396.0 | 142.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,300.0 | 1,900.0 | 2.79× faster |
| positive | 3 elements | 421.8 | 151.2 | 2.79× faster |
| integer operator.add | 3 elements, int64 | 463.0 | 165.8 | 2.79× faster |
| isposinf | 1,024 elements | 3,364.5 | 1,203.5 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,900.0 | 4,600.0 | 2.80× faster |
| tan | 3 elements | 389.9 | 139.0 | 2.81× faster |
| integer abs | 3 elements, int64 | 368.4 | 131.3 | 2.81× faster |
| integer negative | 3 elements, int64 | 404.1 | 143.8 | 2.81× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,988.0 | 11,736.0 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,378.0 | 490.2 | 2.81× faster |
| operator.xor | 3 elements | 466.6 | 165.7 | 2.82× faster |
| sin | 3 elements | 381.0 | 134.6 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,540.0 | 895.0 | 2.84× faster |
| operator.left shift | 3 elements | 489.9 | 172.5 | 2.84× faster |
| interp.unordered | 1,024 elements | 37,421.0 | 13,166.0 | 2.84× faster |
| logical not | 3 elements | 394.3 | 138.6 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 461.8 | 162.2 | 2.85× faster |
| integer minimum | 3 elements, int64 | 437.4 | 153.5 | 2.85× faster |
| operator.right shift | 3 elements | 461.1 | 161.8 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,800.0 | 2.86× faster |
| integer absolute | 3 elements, int64 | 421.2 | 147.2 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,350.0 | 5,000.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 463.9 | 161.4 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 407.4 | 141.7 | 2.88× faster |
| integer maximum | 3 elements, int64 | 433.5 | 150.6 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,800.0 | 2,700.0 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 468.6 | 162.1 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 470.9 | 162.8 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 469.6 | 162.2 | 2.90× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| sign | 3 elements | 440.1 | 151.9 | 2.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,160.0 | 400.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,650.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| reshape | 1,024 elements | 714.5 | 245.0 | 2.92× faster |
| integer operator.bitwise or | 3 elements, int64 | 474.2 | 162.5 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 458.2 | 156.3 | 2.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,900.0 | 4,400.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,500.0 | 2.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,610.0 | 1,230.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| nonzero | 1,024 elements | 4,578.5 | 1,555.5 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,190.0 | 1,080.0 | 2.95× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,940.0 | 655.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 499.0 | 168.3 | 2.96× faster |
| integer add | 1,024 elements, int64 | 1,077.2 | 362.7 | 2.97× faster |
| Array protocol: iter | 1,024 int64 elements | 33,283.0 | 11,204.0 | 2.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,040.0 | 4,720.0 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 480.1 | 161.4 | 2.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,100.0 | 5,400.0 | 2.98× faster |
| array equal | 3 elements | 1,505.0 | 504.0 | 2.99× faster |
| flatnonzero | 1,024 elements | 4,871.5 | 1,630.5 | 2.99× faster |
| Array protocol: contains | 1,024 int64 elements | 2,354.7 | 785.8 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,200.0 | 5,400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| indices | 32 × 32 | 3,887.0 | 1,292.5 | 3.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,850.0 | 2,600.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 5,000.0 | 3.02× faster |
| absolute | 3 elements | 408.3 | 134.9 | 3.03× faster |
| unique: return counts | 512 elements | 12,815.0 | 4,230.0 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,500.0 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,500.0 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 930.0 | 305.9 | 3.04× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,280.0 | 3,050.0 | 3.04× faster |
| Array method: prod | 3 elements | 666.5 | 219.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| diag | 3 elements | 1,102.5 | 360.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,150.0 | 1,350.0 | 3.07× faster |
| sqrt | 3 elements | 374.8 | 121.9 | 3.07× faster |
| abs | 3 elements | 404.3 | 131.4 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 600.0 | 3.08× faster |
| array equiv | 3 elements | 1,987.0 | 642.5 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.0 | 1,600.0 | 3.09× faster |
| take | 1,024 elements | 4,197.5 | 1,344.5 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: add | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Array method: all | 1,024 elements | 2,434.5 | 777.6 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,800.0 | 3.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,225.0 | 390.0 | 3.14× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,625.0 | 10,695.0 | 3.14× faster |
| negative | 3 elements | 406.0 | 128.5 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,700.0 | 3,700.0 | 3.16× faster |
| linspace: retstep=True | 512 samples | 5,605.0 | 1,770.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| copy | 1,024 elements | 850.5 | 268.0 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,150.0 | 3,800.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,750.0 | 3.20× faster |
| random.rand | 3 elements | 658.5 | 205.5 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,200.0 | 3,800.0 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| bool | scalar 3 | 273.5 | 85.0 | 3.22× faster |
| linspace: dtype=bool | 512 samples | 7,370.0 | 2,290.0 | 3.22× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,350.0 | 730.0 | 3.22× faster |
| isclose | 1,024 elements | 18,582.5 | 5,768.5 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 556.0 | 172.0 | 3.23× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,590.0 | 490.0 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| vstack | 1,024 elements | 3,100.5 | 952.5 | 3.26× faster |
| reshape | 3 elements | 748.0 | 229.5 | 3.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| bool | scalar 1,024 | 274.5 | 84.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,260.0 | 690.0 | 3.28× faster |
| integer operator.subtract | 3 elements, int64 | 570.7 | 173.8 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 4,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,700.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 4,000.0 | 3.30× faster |
| sort | 3 elements, non-monotonic | 938.5 | 283.5 | 3.31× faster |
| integer subtract | 1,024 elements, int64 | 1,231.8 | 371.7 | 3.31× faster |
| Output reuse: amin | 512 × 3, float64 | 17,230.0 | 5,195.0 | 3.32× faster |
| frombuffer.offset | 3 elements | 559.0 | 168.5 | 3.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| Output reuse: amax | 512 × 3, float64 | 17,225.0 | 5,185.0 | 3.32× faster |
| integer operator.negative | 3 elements, int64 | 412.8 | 124.2 | 3.32× faster |
| Array method: max | 3 elements | 664.4 | 199.7 | 3.33× faster |
| integer operator.positive | 3 elements, int64 | 411.8 | 123.7 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,305.0 | 1,890.0 | 3.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,170.0 | 650.0 | 3.34× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,170.0 | 350.0 | 3.34× faster |
| linspace: endpoint=False | 512 samples | 5,050.0 | 1,510.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,510.0 | 750.0 | 3.35× faster |
| diag | 32 elements | 1,521.5 | 454.5 | 3.35× faster |
| Array method: min | 3 elements | 656.9 | 196.1 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,850.0 | 3.35× faster |
| integer operator.invert | 3 elements, int64 | 409.9 | 122.3 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| integer operator.add | 1,024 elements, int64 | 1,111.1 | 330.0 | 3.37× faster |
| broadcast arrays | 1,024 elements | 1,253.0 | 372.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,000.0 | 3.38× faster |
| eye | 32 × 32 | 1,622.5 | 480.5 | 3.38× faster |
| fliplr | 3 elements | 396.5 | 117.0 | 3.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,610.0 | 770.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: searchsorted right | 8 elements | 1,025.0 | 300.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| fliplr | 1,024 elements | 397.0 | 116.0 | 3.42× faster |
| broadcast arrays | 3 elements | 1,267.0 | 370.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 945.1 | 274.9 | 3.44× faster |
| moveaxis | 1 × 3 | 2,319.5 | 673.5 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 550.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 550.0 | 3.45× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,308.0 | 378.2 | 3.46× faster |
| integer operator.absolute | 3 elements, int64 | 411.7 | 119.0 | 3.46× faster |
| 2D vector unary plus | pre-existing rows | 428.0 | 123.7 | 3.46× faster |
| moveaxis | 16 × 64 | 2,388.0 | 690.0 | 3.46× faster |
| Output reuse: clip | 8 × 3, float64 | 2,250.0 | 650.0 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 470.0 | 3.47× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 967.8 | 277.6 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,700.0 | 3.49× faster |
| Array method: sum | 1,024 elements | 931.4 | 266.9 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| 3D vector unary plus | pre-existing rows | 433.1 | 123.6 | 3.50× faster |
| distance | 1,024 elements | 3,226.3 | 920.2 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,090.0 | 310.0 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,320.0 | 940.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 3,900.0 | 3.54× faster |
| column stack | 3 elements | 2,174.5 | 614.5 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 886.9 | 250.2 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 9,750.0 | 2,750.0 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 617.3 | 173.9 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 4,000.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,375.0 | 950.0 | 3.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,650.0 | 4,100.0 | 3.57× faster |
| diff | 3 elements | 1,890.5 | 528.5 | 3.58× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,740.0 | 2,160.0 | 3.58× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,690.0 | 750.0 | 3.59× faster |
| Arguments: index range | 8 × 3, float64 | 2,300.0 | 640.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,730.0 | 480.0 | 3.60× faster |
| vstack | 3 elements | 2,360.0 | 654.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,300.0 | 3.62× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,700.0 | 470.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,950.0 | 3,300.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,700.0 | 3.62× faster |
| stack | 1,024 elements | 2,883.6 | 795.8 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 4,000.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as left operand | 959.4 | 264.5 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,650.0 | 3,200.0 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,940.0 | 1,080.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,250.0 | 3,900.0 | 3.65× faster |
| cumsum | 1,024 elements | 4,294.5 | 1,175.0 | 3.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,940.0 | 530.0 | 3.66× faster |
| int64 | scalar 3 | 306.0 | 83.5 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 959.0 | 261.5 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,011.3 | 275.5 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 947.3 | 257.9 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 943.6 | 256.5 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 952.3 | 257.2 | 3.70× faster |
| flatnonzero | 3 elements | 1,115.0 | 300.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,000.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.6 | 213.1 | 3.72× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,640.0 | 440.0 | 3.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 389.5 | 104.5 | 3.73× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,860.0 | 8,255.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: equal | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Output reuse: less | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Output reuse: greater | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 200.0 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,735.0 | 3,660.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,150.0 | 3,500.0 | 3.76× faster |
| int64 | scalar 1,024 | 310.0 | 82.5 | 3.76× faster |
| intp | scalar 3 | 312.0 | 83.0 | 3.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 965.6 | 255.2 | 3.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 991.4 | 261.7 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| divmod | 3 elements | 1,146.5 | 300.4 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 974.8 | 255.3 | 3.82× faster |
| intp | scalar 1,024 | 317.5 | 83.0 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,770.0 | 2,030.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,006.3 | 262.6 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,700.0 | 700.0 | 3.86× faster |
| allclose | 1,024 elements | 21,673.0 | 5,618.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 4,000.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,018.3 | 263.6 | 3.86× faster |
| trace | 32 × 32 | 1,221.0 | 316.0 | 3.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 590.0 | 3.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,040.0 | 1,810.0 | 3.89× faster |
| rollaxis | 16 × 64 | 695.5 | 178.5 | 3.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 780.0 | 200.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,016.6 | 260.2 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,400.0 | 1,125.0 | 3.91× faster |
| expand dims | 1,024 elements | 1,411.5 | 360.5 | 3.92× faster |
| diff | 1,024 elements | 2,791.5 | 712.5 | 3.92× faster |
| rollaxis | 1 × 3 | 695.5 | 177.5 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,150.0 | 3,100.0 | 3.92× faster |
| eye | 2 × 2 | 1,436.5 | 366.0 | 3.92× faster |
| 2D vector addition | existing row, tuple as left operand | 754.7 | 191.9 | 3.93× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 340.0 | 3.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| 3D vector negation | pre-existing rows | 441.9 | 111.8 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 778.0 | 196.2 | 3.97× faster |
| meshgrid | two 32-element vectors | 12,611.5 | 3,178.0 | 3.97× faster |
| expand dims | 3 elements | 1,433.0 | 361.0 | 3.97× faster |
| 2D vector addition | existing row, tuple as right operand | 758.6 | 191.1 | 3.97× faster |
| 2D vector negation | pre-existing rows | 441.6 | 111.2 | 3.97× faster |
| Array method: any | 3 elements | 1,367.5 | 344.0 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 783.3 | 196.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 450.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 3,900.0 | 4.03× faster |
| take | 3 elements | 984.0 | 243.5 | 4.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 3,400.0 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| Arguments: take clip | 512 × 3, float64 | 6,210.0 | 1,530.0 | 4.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 998.4 | 245.7 | 4.06× faster |
| 3D vector addition | existing row, tuple as left operand | 794.7 | 195.4 | 4.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 821.0 | 201.4 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,900.0 | 3,900.0 | 4.08× faster |
| cross | 1,024 × 3 | 27,759.5 | 6,806.5 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 600.0 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,450.0 | 600.0 | 4.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,375.0 | 1,070.0 | 4.09× faster |
| 3D vector addition | existing row, tuple as right operand | 798.4 | 195.2 | 4.09× faster |
| identity | 2 × 2 | 1,643.0 | 401.5 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,670.0 | 1,140.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 815.4 | 198.7 | 4.10× faster |
| ravel multi index | 3 elements | 1,054.5 | 256.5 | 4.11× faster |
| positive | 1,024 elements | 919.7 | 222.6 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,140.0 | 1,480.0 | 4.15× faster |
| broadcast to | 1,024 elements | 2,375.5 | 572.0 | 4.15× faster |
| Output reuse: stack | 8 × 3, float64 | 2,870.0 | 690.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 771.9 | 185.5 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| identity | 32 × 32 | 2,202.0 | 524.0 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 826.6 | 196.7 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,350.0 | 2,700.0 | 4.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| broadcast to | 3 elements | 2,358.0 | 558.0 | 4.23× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| Output reuse: sum | 512 × 3, float64 | 8,140.0 | 1,920.0 | 4.24× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 6,550.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| unique: return index | 512 elements | 17,260.0 | 4,050.0 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,030.0 | 710.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 825.2 | 193.2 | 4.27× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,300.0 | 6,150.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 752.4 | 175.5 | 4.29× faster |
| trace | 1 × 3 | 1,207.5 | 281.5 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| ix  | 3 elements | 2,100.7 | 486.8 | 4.32× faster |
| all | 1,024 elements | 3,144.2 | 727.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,685.0 | 1,080.0 | 4.34× faster |
| degrees | 1,024 elements | 2,025.5 | 466.4 | 4.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,150.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 753.7 | 172.5 | 4.37× faster |
| full | 3 elements | 831.0 | 188.5 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| full like | 3 elements | 1,148.5 | 259.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,460.0 | 1,910.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,400.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 805.2 | 179.6 | 4.48× faster |
| Output reuse: take | 512 × 3, float64 | 6,550.0 | 1,460.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,350.0 | 300.0 | 4.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,650.0 | 810.0 | 4.51× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,070.0 | 680.0 | 4.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,140.0 | 695.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,150.0 | 4.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,320.0 | 1,615.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,400.0 | 4.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,540.0 | 560.0 | 4.54× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,700.0 | 6,100.0 | 4.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,450.0 | 5,600.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 773.4 | 170.0 | 4.55× faster |
| rad2deg | 1,024 elements | 2,326.5 | 510.0 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| matmul | 3 elements | 887.0 | 191.2 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| broadcast shapes | 1,024 elements | 1,288.0 | 275.0 | 4.68× faster |
| ix  | 1,024 elements | 2,115.7 | 451.4 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| broadcast shapes | 3 elements | 1,293.0 | 275.0 | 4.70× faster |
| integer true divide | 3 elements, int64 | 1,103.9 | 234.4 | 4.71× faster |
| integer divide | 3 elements, int64 | 1,001.2 | 212.4 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| interp.unordered | 3 elements | 926.5 | 196.5 | 4.72× faster |
| linalg.det | 32 × 32 | 10,622.0 | 2,249.7 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,355.0 | 710.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 1,300.0 | 4.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,140.0 | 660.0 | 4.76× faster |
| Arguments: var correction | 512 × 3, float64 | 27,335.0 | 5,745.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| determinant | 32 × 32 | 10,576.0 | 2,208.0 | 4.79× faster |
| vecdot | 3 elements | 793.5 | 165.5 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 918.9 | 190.8 | 4.82× faster |
| Array method: mean | 1,024 elements | 2,570.0 | 532.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| full like | 1,024 elements | 1,475.0 | 304.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,850.0 | 1,000.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| interp | 3 elements | 1,076.5 | 221.0 | 4.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,905.0 | 2,030.0 | 4.88× faster |
| Arguments: std correction | 512 × 3, float64 | 28,715.0 | 5,870.0 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,260.0 | 2,090.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,860.0 | 580.0 | 4.93× faster |
| zeros like: dtype=bool | 8 elements | 1,190.0 | 240.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,250.0 | 4.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,290.0 | 460.0 | 4.98× faster |
| full | 1,024 elements | 1,168.0 | 234.5 | 4.98× faster |
| where | 3 elements | 1,009.4 | 202.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,950.0 | 390.0 | 5.00× faster |
| searchsorted | 3 elements | 972.5 | 194.0 | 5.01× faster |
| integer positive | 1,024 elements, int64 | 924.1 | 184.3 | 5.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,410.0 | 680.0 | 5.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,260.0 | 650.0 | 5.02× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,310.0 | 460.0 | 5.02× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,035.0 | 1,600.0 | 5.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,730.0 | 5,740.0 | 5.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| stack | 3 elements | 2,353.5 | 452.4 | 5.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| Arguments: unique equal nan | 512 elements | 14,560.0 | 2,795.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| outer | 1,024 elements | 16,087.0 | 3,062.5 | 5.25× faster |
| fabs | 1,024 elements | 2,683.0 | 509.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| array | 1,024 elements | 35,349.5 | 6,679.6 | 5.29× faster |
| repeat | 3 elements | 994.0 | 187.5 | 5.30× faster |
| meshgrid | two 3-element vectors | 11,173.0 | 2,104.5 | 5.31× faster |
| argmax | 3 elements | 1,030.0 | 193.5 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,245.0 | 5,280.0 | 5.35× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,460.0 | 5,500.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,450.0 | 1,200.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,014.0 | 188.0 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,195.0 | 775.0 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,520.0 | 1,010.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 895.9 | 163.4 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,850.0 | 700.0 | 5.50× faster |
| Array protocol: repr | 1,024 int64 elements | 36,065.5 | 6,553.9 | 5.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,490.0 | 1,535.0 | 5.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,550.0 | 460.0 | 5.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 790.0 | 5.54× faster |
| Output reuse: std | 512 × 3, float64 | 32,085.0 | 5,770.0 | 5.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 750.0 | 5.57× faster |
| nansum | 1,024 elements, finite/NaN | 9,980.5 | 1,790.5 | 5.57× faster |
| sum | 1,024 elements | 1,640.0 | 293.9 | 5.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,760.0 | 1,030.0 | 5.59× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| std | 1,024 elements | 11,551.5 | 2,061.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| Output reuse: var | 512 × 3, float64 | 30,840.0 | 5,450.0 | 5.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,370.0 | 1,830.0 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,316.5 | 232.0 | 5.67× faster |
| argmin | 3 elements | 1,062.0 | 187.0 | 5.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,480.0 | 260.0 | 5.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 750.0 | 5.73× faster |
| radians | 1,024 elements | 2,496.9 | 431.4 | 5.79× faster |
| Array method: mean | 3 elements | 2,148.5 | 370.5 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,160.0 | 200.0 | 5.80× faster |
| repeat | 1,024 elements | 6,673.5 | 1,140.5 | 5.85× faster |
| Output reuse: mean | 512 × 3, float64 | 11,165.0 | 1,905.0 | 5.86× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,370.0 | 1,760.0 | 5.89× faster |
| Array method: sum | 3 elements | 649.3 | 109.6 | 5.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,430.0 | 410.0 | 5.93× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,170.0 | 530.0 | 5.98× faster |
| zeros like | 1,024 elements | 1,374.0 | 229.7 | 5.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,800.0 | 1,800.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D vector cross product | pre-existing rows | 490.3 | 81.7 | 6.00× faster |
| Output reuse: radians | 512 × 3, float64 | 3,035.0 | 500.0 | 6.07× faster |
| hstack | 1,024 elements | 2,654.2 | 437.1 | 6.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,860.0 | 800.0 | 6.08× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,475.0 | 2,210.0 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,410.0 | 1,050.0 | 6.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,850.0 | 3,900.0 | 6.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,805.0 | 9,610.0 | 6.12× faster |
| ravel multi index | 1,024 elements | 6,055.0 | 985.0 | 6.15× faster |
| where | 1,024 elements | 4,697.2 | 759.2 | 6.19× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,445.0 | 11,670.0 | 6.21× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| around | 3 elements | 1,107.5 | 176.5 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 1,000.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| deg2rad | 1,024 elements | 2,036.6 | 322.8 | 6.31× faster |
| zeros like: dtype=int | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,320.0 | 8,755.0 | 6.32× faster |
| zeros like: dtype=bool | 512 elements | 1,270.0 | 200.0 | 6.35× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,060.0 | 480.0 | 6.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,325.0 | 9,460.0 | 6.38× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,010.0 | 8,740.0 | 6.41× faster |
| zeros like: dtype=float | 512 elements | 1,410.0 | 220.0 | 6.41× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,940.0 | 770.0 | 6.42× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,565.0 | 9,420.0 | 6.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,090.0 | 9,960.0 | 6.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,445.0 | 9,495.0 | 6.47× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,920.0 | 10,260.0 | 6.52× faster |
| zeros like: dtype=int | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| ones | 1,024 elements | 1,241.0 | 189.1 | 6.56× faster |
| Array method: all | 3 elements | 1,314.7 | 199.9 | 6.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,000.0 | 6.60× faster |
| operator.matmul | 3 elements | 911.5 | 138.0 | 6.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,985.0 | 8,760.0 | 6.62× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,625.0 | 11,270.0 | 6.62× faster |
| Array method: any | 1,024 elements | 2,428.0 | 366.0 | 6.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.0 | 2,100.0 | 6.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,000.0 | 450.0 | 6.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,020.0 | 300.0 | 6.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,350.0 | 3,900.0 | 6.76× faster |
| Arguments: unique options | 512 elements | 31,865.0 | 4,675.0 | 6.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,585.0 | 4,620.0 | 6.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,705.0 | 8,680.0 | 6.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,160.0 | 750.0 | 6.88× faster |
| argwhere | 1,024 elements | 7,664.2 | 1,113.5 | 6.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,540.0 | 640.0 | 7.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,040.0 | 850.0 | 7.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,550.0 | 350.0 | 7.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,930.0 | 400.0 | 7.33× faster |
| inner | 3 elements | 893.5 | 121.5 | 7.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,025.0 | 7,470.0 | 7.37× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,700.0 | 230.0 | 7.39× faster |
| round | 3 elements | 1,301.2 | 175.9 | 7.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,930.0 | 8,230.0 | 7.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,900.0 | 7.42× faster |
| ones like | 1,024 elements | 1,735.5 | 233.0 | 7.45× faster |
| Output reuse: prod | 512 × 3, float64 | 7,115.0 | 955.0 | 7.45× faster |
| ones like | 3 elements | 1,370.0 | 183.0 | 7.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,050.0 | 940.0 | 7.50× faster |
| ones | 3 elements | 916.8 | 121.3 | 7.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,550.0 | 600.0 | 7.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,320.0 | 2,810.0 | 7.59× faster |
| indices | 2 × 2 | 2,575.5 | 338.0 | 7.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,295.0 | 7,635.0 | 7.64× faster |
| clip | 3 elements | 2,021.3 | 264.6 | 7.64× faster |
| mean | 1,024 elements | 3,033.5 | 397.0 | 7.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,130.0 | 2,760.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,545.0 | 590.0 | 7.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,580.0 | 7,595.0 | 7.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,450.0 | 7,575.0 | 7.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,050.0 | 265.0 | 7.74× faster |
| Arguments: interp period | 8 elements | 10,700.0 | 1,370.0 | 7.81× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,120.0 | 270.0 | 7.85× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,990.0 | 250.0 | 7.96× faster |
| Output reuse: amax | 8 × 3, float64 | 2,470.0 | 310.0 | 7.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| prod | 3 elements | 1,462.0 | 182.5 | 8.01× faster |
| Output reuse: amin | 8 × 3, float64 | 2,490.0 | 310.0 | 8.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,585.0 | 38,710.0 | 8.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,355.0 | 660.0 | 8.11× faster |
| Output reuse: prod | 8 × 3, float64 | 2,060.0 | 250.0 | 8.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,690.0 | 690.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 350.0 | 8.29× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,580.0 | 190.0 | 8.32× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,185.0 | 620.0 | 8.36× faster |
| Output reuse: sum | 8 × 3, float64 | 2,175.0 | 260.0 | 8.37× faster |
| dot | 3 elements | 807.9 | 95.5 | 8.46× faster |
| linspace | 1,024 elements | 6,199.7 | 732.6 | 8.46× faster |
| unique: return index | 8 elements | 5,770.0 | 680.0 | 8.49× faster |
| random.uniform | 3 elements | 1,982.0 | 233.5 | 8.49× faster |
| diagflat | 32 elements | 4,630.0 | 545.0 | 8.50× faster |
| cumsum | 3 elements | 1,652.0 | 194.0 | 8.52× faster |
| outer | 3 elements | 1,994.0 | 232.0 | 8.59× faster |
| tile | 1,024 elements | 3,165.0 | 366.5 | 8.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,980.0 | 6,155.0 | 8.77× faster |
| isneginf | 3 elements | 1,548.0 | 176.5 | 8.77× faster |
| linspace: dtype=int64 | 8 samples | 6,320.0 | 720.0 | 8.78× faster |
| interp.periodic | 3 elements | 10,347.0 | 1,174.5 | 8.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,590.0 | 180.0 | 8.83× faster |
| hstack | 3 elements | 1,826.7 | 206.5 | 8.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,820.0 | 430.0 | 8.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,400.0 | 6,040.0 | 9.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,255.0 | 580.0 | 9.06× faster |
| amin | 3 elements | 1,292.5 | 141.3 | 9.15× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,250.0 | 6,115.0 | 9.20× faster |
| ptp | 3 elements | 2,445.0 | 265.0 | 9.23× faster |
| diagflat | 3 elements | 4,051.0 | 436.5 | 9.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| amax | 3 elements | 1,312.8 | 139.4 | 9.42× faster |
| 2D vector dot product | pre-existing rows | 770.9 | 81.5 | 9.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,940.0 | 205.0 | 9.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| linspace: dtype=float64 | 8 samples | 5,510.0 | 580.0 | 9.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,250.0 | 1,700.0 | 9.56× faster |
| any | 3 elements | 2,281.0 | 238.5 | 9.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,020.0 | 210.0 | 9.62× faster |
| zeros like | 3 elements | 1,174.3 | 121.1 | 9.70× faster |
| 3D vector dot product | pre-existing rows | 787.6 | 80.9 | 9.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,500.0 | 1,900.0 | 9.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,900.0 | 9.84× faster |
| sum | 3 elements | 1,313.5 | 133.0 | 9.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,700.0 | 9.88× faster |
| Output reuse: any | 8 × 3, float64 | 2,380.0 | 240.0 | 9.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,785.0 | 1,990.0 | 9.94× faster |
| Output reuse: all | 8 × 3, float64 | 2,410.0 | 240.0 | 10.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,195.0 | 2,090.0 | 10.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,310.0 | 1,990.0 | 10.21× faster |
| unique: axis=0, return counts | 512 × 2 | 233,585.0 | 22,760.0 | 10.26× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,650.0 | 160.0 | 10.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| linspace: dtype=bool | 8 samples | 6,020.0 | 570.0 | 10.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,020.0 | 190.0 | 10.63× faster |
| unique: axis=0, return index | 512 × 2 | 239,000.0 | 22,235.0 | 10.75× faster |
| mean | 3 elements | 2,563.5 | 237.5 | 10.79× faster |
| isposinf | 3 elements | 2,019.0 | 185.5 | 10.88× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,090.0 | 375.0 | 10.91× faster |
| squared length | 3 elements | 801.1 | 72.9 | 10.99× faster |
| Output reuse: all | 512 × 3, float64 | 10,470.0 | 950.0 | 11.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,690.0 | 1,490.0 | 11.20× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,260.0 | 380.0 | 11.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 263,005.0 | 22,945.0 | 11.46× faster |
| cumprod | 3 elements | 1,784.5 | 153.5 | 11.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,605.0 | 220.0 | 11.84× faster |
| linspace: endpoint=False | 8 samples | 4,520.0 | 380.0 | 11.89× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,440.0 | 205.0 | 11.90× faster |
| nansum | 3 elements, finite/NaN | 4,241.5 | 351.0 | 12.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,450.0 | 1,100.0 | 12.23× faster |
| linspace: retstep=True | 8 samples | 5,035.0 | 410.0 | 12.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 400.0 | 12.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 1,000.0 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,050.0 | 1,000.0 | 13.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,600.0 | 270.0 | 13.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,450.0 | 1,000.0 | 13.45× faster |
| linalg.norm | 3 elements | 1,228.2 | 90.5 | 13.57× faster |
| roll | 1,024 elements | 8,300.5 | 609.5 | 13.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,680.0 | 270.0 | 13.63× faster |
| tile | 3 elements | 2,654.0 | 193.0 | 13.75× faster |
| 2D vector squared length | pre-existing rows | 935.7 | 67.2 | 13.92× faster |
| 3D vector squared length | pre-existing rows | 958.5 | 68.3 | 14.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,050.0 | 1,000.0 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,550.0 | 250.0 | 14.20× faster |
| all | 3 elements | 2,028.7 | 141.9 | 14.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,450.0 | 1,000.0 | 14.45× faster |
| squared distance | 3 elements | 1,310.6 | 89.2 | 14.69× faster |
| any | 1,024 elements | 3,518.0 | 238.5 | 14.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,660.0 | 180.0 | 14.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,400.0 | 900.0 | 14.89× faster |
| distance | 3 elements | 2,142.4 | 142.3 | 15.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,300.0 | 1,010.0 | 15.15× faster |
| argwhere | 3 elements | 2,428.4 | 154.9 | 15.68× faster |
| 3D vector length (norm) | pre-existing rows | 1,445.6 | 91.1 | 15.87× faster |
| linalg.det | 3 × 3 | 2,786.0 | 174.7 | 15.95× faster |
| 3D vector squared distance | pre-existing rows | 1,436.3 | 89.0 | 16.14× faster |
| 2D vector length (norm) | pre-existing rows | 1,418.1 | 87.7 | 16.17× faster |
| unravel index | 1,024 elements | 16,394.5 | 1,013.5 | 16.18× faster |
| 3D vector distance | pre-existing rows | 2,243.4 | 138.4 | 16.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 900.0 | 16.22× faster |
| determinant | 3 × 3 | 2,866.1 | 176.5 | 16.24× faster |
| 2D vector distance | pre-existing rows | 2,199.9 | 134.8 | 16.32× faster |
| roll | 3 elements | 7,261.5 | 444.0 | 16.35× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,330.0 | 200.0 | 16.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,750.0 | 750.0 | 17.00× faster |
| random.randint | 3 elements | 4,867.0 | 279.5 | 17.41× faster |
| normalize | 3 elements | 2,227.9 | 127.8 | 17.43× faster |
| 2D vector squared distance | pre-existing rows | 1,534.6 | 87.3 | 17.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| unique: return counts | 8 elements | 9,435.0 | 530.0 | 17.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: mean | 8 × 3, float64 | 4,740.0 | 260.0 | 18.23× faster |
| Output reuse: var | 8 × 3, float64 | 11,215.0 | 600.0 | 18.69× faster |
| nanmax | 3 elements, finite/NaN | 2,860.5 | 150.5 | 19.01× faster |
| nanmin | 3 elements, finite/NaN | 2,855.0 | 150.0 | 19.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,350.0 | 800.0 | 19.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,450.0 | 700.0 | 19.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,450.0 | 800.0 | 19.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,650.0 | 700.0 | 19.50× faster |
| linspace | 3 elements | 4,890.9 | 246.0 | 19.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,150.0 | 600.0 | 20.25× faster |
| Output reuse: std | 8 × 3, float64 | 12,050.0 | 595.0 | 20.25× faster |
| 3D vector normalization | pre-existing rows | 2,649.0 | 127.9 | 20.71× faster |
| 2D vector normalization | pre-existing rows | 2,628.9 | 125.5 | 20.95× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,600.0 | 600.0 | 21.00× faster |
| Output reuse: any | 512 × 3, float64 | 10,335.0 | 490.0 | 21.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,645.0 | 830.0 | 21.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 600.0 | 21.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,030.0 | 280.0 | 21.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,200.0 | 600.0 | 22.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,080.0 | 230.0 | 22.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,300.0 | 600.0 | 22.17× faster |
| Arguments: unique equal nan | 8 elements | 9,655.0 | 430.0 | 22.45× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,750.0 | 475.0 | 22.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: var correction | 8 × 3, float64 | 10,430.0 | 430.0 | 24.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,490.0 | 430.0 | 24.40× faster |
| Arguments: unique options | 8 elements | 18,370.0 | 750.0 | 24.49× faster |
| Array protocol: contains | 3 int64 elements | 1,772.9 | 70.5 | 25.15× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,340.0 | 440.0 | 25.77× faster |
| Arguments: std correction | 8 × 3, float64 | 10,985.0 | 415.0 | 26.47× faster |
| unique | 3 elements | 8,400.0 | 300.5 | 27.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,240.0 | 400.0 | 28.10× faster |
| isclose | 3 elements | 14,443.5 | 428.5 | 33.71× faster |
| std | 3 elements | 9,763.0 | 278.5 | 35.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,715.0 | 920.0 | 45.34× faster |
| unique: axis=0, return index | 8 × 2 | 31,535.0 | 630.0 | 50.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,675.0 | 910.0 | 53.49× faster |
| unique: axis=0, return counts | 8 × 2 | 38,520.0 | 640.0 | 60.19× faster |
| allclose | 3 elements | 16,104.0 | 266.0 | 60.54× faster |
| cross | 3 elements | 17,908.0 | 137.2 | 130.52× faster |
| 3D vector cross product | pre-existing rows | 17,681.0 | 130.2 | 135.80× faster |
| Array protocol: repr | 3 int64 elements | 24,296.0 | 115.0 | 211.27× faster |
| coplanar | 4 points | 22,256.5 | 65.5 | 339.79× faster |
| coplanar | 1,024 points | 1,436,852.0 | 2,089.5 | 687.65× faster |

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
