# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 17:35 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1882/1997**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.61× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 810.0 | 3,325.0 | 4.10× slower |
| argmin **NumPy wins** | 1,024 elements | 1,546.5 | 5,316.5 | 3.44× slower |
| argmax **NumPy wins** | 1,024 elements | 1,446.0 | 4,391.5 | 3.04× slower |
| ceil **NumPy wins** | 1,024 elements | 749.5 | 2,275.3 | 3.04× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 885.0 | 2,670.0 | 3.02× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 770.0 | 2,300.0 | 2.99× slower |
| maximum **NumPy wins** | 1,024 elements | 1,063.5 | 3,104.5 | 2.92× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 830.0 | 2,405.0 | 2.90× slower |
| floor **NumPy wins** | 1,024 elements | 752.7 | 2,173.1 | 2.89× slower |
| minimum **NumPy wins** | 1,024 elements | 973.1 | 2,726.1 | 2.80× slower |
| rint **NumPy wins** | 1,024 elements | 850.0 | 2,103.5 | 2.47× slower |
| fmin.different **NumPy wins** | 1,024 elements | 898.5 | 2,204.0 | 2.45× slower |
| fmin **NumPy wins** | 1,024 elements | 947.5 | 2,235.5 | 2.36× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,390.0 | 3,240.0 | 2.33× slower |
| fmax **NumPy wins** | 1,024 elements | 962.0 | 2,222.0 | 2.31× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,380.0 | 3,060.0 | 2.22× slower |
| trunc **NumPy wins** | 1,024 elements | 714.5 | 1,566.0 | 2.19× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 660.0 | 1,260.0 | 1.91× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,050.0 | 3,900.0 | 1.90× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,645.0 | 3,040.0 | 1.85× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 700.0 | 1,260.0 | 1.80× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 3,700.0 | 1.76× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,400.0 | 1.55× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,238.1 | 3,453.2 | 1.54× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,370.0 | 1.50× slower |
| Array method: min **NumPy wins** | 1,024 elements | 890.1 | 1,316.2 | 1.48× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,250.0 | 3,300.0 | 1.47× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 1,020.0 | 1.46× slower |
| Array method: max **NumPy wins** | 1,024 elements | 895.0 | 1,302.1 | 1.45× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,083.5 | 4,327.2 | 1.40× slower |
| searchsorted **NumPy wins** | 1,024 elements | 19,078.5 | 26,612.5 | 1.39× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,980.0 | 5,530.0 | 1.39× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,790.0 | 3,770.0 | 1.35× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,400.0 | 1,870.0 | 1.34× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,406.3 | 4,529.5 | 1.33× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,490.0 | 1,980.0 | 1.33× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,430.0 | 1,890.0 | 1.32× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,475.0 | 1,890.0 | 1.28× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,300.0 | 1,660.0 | 1.28× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 6,450.0 | 1.26× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,510.0 | 1,900.0 | 1.26× slower |
| equal **NumPy wins** | 1,024 elements | 725.4 | 904.0 | 1.25× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 5,200.0 | 1.24× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,000.0 | 25,900.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,700.0 | 26,750.0 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 5,400.0 | 1.23× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 650.0 | 795.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 6,600.0 | 1.22× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,000.0 | 10,950.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 26,250.0 | 1.21× slower |
| arctan **NumPy wins** | 1,024 elements | 5,859.5 | 7,060.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 6,800.0 | 1.20× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,156.0 | 1,389.5 | 1.20× slower |
| not equal **NumPy wins** | 1,024 elements | 739.5 | 887.3 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 6,800.0 | 1.19× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 5,100.0 | 1.19× slower |
| log1p **NumPy wins** | 1,024 elements | 7,752.0 | 9,156.0 | 1.18× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 2,850.0 | 3,360.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 24,600.0 | 1.16× slower |
| logical or **NumPy wins** | 1,024 elements | 1,711.0 | 1,971.6 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,650.0 | 24,700.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,650.0 | 25,700.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,550.0 | 23,300.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,300.0 | 1.13× slower |
| around **NumPy wins** | 1,024 elements | 1,745.0 | 1,967.5 | 1.13× slower |
| round **NumPy wins** | 1,024 elements | 1,548.7 | 1,739.8 | 1.12× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,955.0 | 20,070.0 | 1.12× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,561.5 | 22,969.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,900.0 | 24,250.0 | 1.11× slower |
| true divide **NumPy wins** | 1,024 elements | 989.1 | 1,080.8 | 1.09× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,508.9 | 9,255.6 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 998.4 | 1,082.8 | 1.08× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 140.0 | 150.0 | 1.07× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,055.0 | 22,295.0 | 1.06× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 7,913.3 | 8,293.7 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,700.0 | 1.05× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 6,700.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 5,000.0 | 1.04× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,900.0 | 24,800.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 54,850.0 | 56,900.0 | 1.04× slower |
| Arguments: clip aliases **NumPy wins** | 512 × 3, float64 | 3,370.0 | 3,490.0 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,000.0 | 15,500.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,200.0 | 18,800.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 95.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,400.0 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,426.5 | 7,654.5 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.0 | 5,400.0 | 1.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 4,100.0 | 1.02× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 4,100.0 | 1.02× slower |
| sqrt out **NumPy wins** | 512 elements | 830.0 | 850.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,150.0 | 27,765.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.0 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,500.0 | 14,800.0 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,400.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 18,006.0 | 18,340.0 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 142.3 | 144.5 | 1.02× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,900.0 | 15,100.0 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 56,300.0 | 56,900.0 | 1.01× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,440.0 | 9,535.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 25,700.0 | 25,900.0 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,926.0 | 6,978.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 25,800.0 | 25,900.0 | 1.00× slower |
| logical and **NumPy wins** | 1,024 elements | 1,612.1 | 1,617.8 | 1.00× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,050.0 | 13,090.0 | 1.00× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,150.0 | 18,200.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,300.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 5,200.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 5,400.0 | same speed |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 18,500.0 | same speed |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,500.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 150.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 150.0 | same speed |
| Output reuse: tan | 512 × 3, float64 | 6,130.0 | 6,130.0 | same speed |
| asarray | 3 elements | 92.5 | 92.5 | same speed |
| asarray | 1,024 elements | 93.0 | 93.0 | same speed |
| tan | 1,024 elements | 6,129.9 | 6,117.3 | 1.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 15,800.0 | 1.01× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,020.0 | 8,960.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.6 | 53.1 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,090.0 | 3,060.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 19,900.0 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,070.0 | 9,950.0 | 1.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 3,750.0 | 1.01× faster |
| sin out | 512 elements | 3,020.0 | 2,980.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,190.0 | 12,020.0 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,300.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 9,250.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,700.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 10,600.0 | 1.02× faster |
| power | 1,024 elements | 16,848.0 | 16,500.0 | 1.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 4,600.0 | 1.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,010.0 | 73,285.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 20,400.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 20,200.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,700.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,700.0 | 17,250.0 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 20,550.0 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,370.0 | 8,140.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 26,855.0 | 26,110.0 | 1.03× faster |
| log2 | 1,024 elements | 9,651.0 | 9,381.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,910.0 | 8,650.0 | 1.03× faster |
| pow | 1,024 elements | 17,542.5 | 17,025.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,500.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,200.0 | 8,900.0 | 1.03× faster |
| isnan | 1,024 elements | 849.5 | 821.5 | 1.03× faster |
| operator.divmod | 1,024 elements | 9,912.7 | 9,573.4 | 1.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,275.0 | 73,550.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,800.0 | 24,800.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 16,200.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 9,000.0 | 1.04× faster |
| round.decimals | 1,024 elements | 4,331.5 | 4,147.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 17,300.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,390.0 | 18,520.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,100.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,100.0 | 1.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,659.9 | 8,248.0 | 1.05× faster |
| Output reuse: cos | 512 × 3, float64 | 4,540.0 | 4,310.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,700.0 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 19,700.0 | 1.06× faster |
| Output reuse: sin | 512 × 3, float64 | 4,850.0 | 4,570.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 17,900.0 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,100.0 | 16,100.0 | 1.06× faster |
| around.decimals | 1,024 elements | 4,408.5 | 4,148.0 | 1.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 1,410.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,200.0 | 12,400.0 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 905.0 | 850.0 | 1.06× faster |
| Output reuse: greater | 512 × 3, float64 | 905.0 | 850.0 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 19,800.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,554.0 | 6,144.0 | 1.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,880.0 | 7,370.0 | 1.07× faster |
| exp | 1,024 elements | 5,900.5 | 5,495.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,562.0 | 12,603.5 | 1.08× faster |
| log10 | 1,024 elements | 6,180.5 | 5,743.5 | 1.08× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 1,635.0 | 1.08× faster |
| integer divmod | 1,024 elements, int64 | 8,974.3 | 8,318.3 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 20,000.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 20,350.0 | 1.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,000.5 | 23,039.5 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 8,530.0 | 7,830.0 | 1.09× faster |
| Array protocol: len | 1,024 int64 elements | 58.3 | 53.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,866.0 | 82,386.5 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 19,800.0 | 1.09× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,700.0 | 4,300.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 8,330.0 | 7,620.0 | 1.09× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 895.0 | 1.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 4,200.0 | 1.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.0 | 840.0 | 1.10× faster |
| hypot | 1,024 elements | 5,452.3 | 4,972.8 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 19,750.0 | 1.10× faster |
| isfinite | 1,024 elements | 937.5 | 853.0 | 1.10× faster |
| divmod | 1,024 elements | 14,012.0 | 12,736.0 | 1.10× faster |
| log | 1,024 elements | 5,761.5 | 5,229.0 | 1.10× faster |
| arccos | 1,024 elements | 6,529.4 | 5,912.4 | 1.10× faster |
| greater | 1,024 elements | 717.8 | 649.6 | 1.10× faster |
| logical not | 1,024 elements | 1,184.5 | 1,065.2 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,750.0 | 9,600.0 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,055.0 | 73,270.0 | 1.12× faster |
| integer less | 1,024 elements, int64 | 846.1 | 753.5 | 1.12× faster |
| Array method: tobytes | 3 elements | 112.9 | 99.9 | 1.13× faster |
| ptp | 1,024 elements | 3,024.0 | 2,670.5 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,000.0 | 1.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 4,300.0 | 1.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,005.0 | 73,505.0 | 1.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,500.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| less | 1,024 elements | 744.5 | 650.9 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,430.0 | 6,490.0 | 1.14× faster |
| interp | 1,024 elements | 7,831.5 | 6,832.5 | 1.15× faster |
| sinh | 1,024 elements | 9,683.0 | 8,438.0 | 1.15× faster |
| cos | 1,024 elements | 4,579.3 | 3,969.0 | 1.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,365.0 | 20,240.0 | 1.15× faster |
| integer equal | 1,024 elements, int64 | 762.3 | 660.3 | 1.15× faster |
| Output reuse: greater equal | 512 × 3, float64 | 890.0 | 770.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,702.0 | 57,759.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,249.5 | 45,979.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,800.0 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.0 | 750.0 | 1.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,870.0 | 4,930.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 4,600.0 | 1.20× faster |
| integer not equal | 1,024 elements, int64 | 779.5 | 649.8 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tobytes | 1,024 elements | 285.6 | 238.0 | 1.20× faster |
| integer less equal | 1,024 elements, int64 | 877.5 | 727.5 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,120.0 | 11,700.0 | 1.21× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 8,100.0 | 1.21× faster |
| vecdot | 1,024 elements | 1,112.5 | 919.0 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 187.0 | 1.22× faster |
| floor divide | 1,024 elements | 15,081.0 | 12,393.0 | 1.22× faster |
| random.uniform | 1,024 elements | 9,505.5 | 7,808.5 | 1.22× faster |
| sign | 1,024 elements | 1,532.7 | 1,258.5 | 1.22× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,559.0 | 65,182.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 770.0 | 630.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 848.2 | 692.0 | 1.23× faster |
| integer greater | 1,024 elements, int64 | 849.0 | 691.6 | 1.23× faster |
| Arguments: bincount weights | 512 elements | 1,140.0 | 925.0 | 1.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 4,600.0 | 1.24× faster |
| Array protocol: reversed | 3 int64 elements | 357.7 | 287.9 | 1.24× faster |
| Array method: tolist | 1,024 elements | 18,997.0 | 15,211.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 264.0 | 211.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,270.0 | 11,400.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,850.0 | 19,800.0 | 1.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,300.0 | 1.26× faster |
| amin | 1,024 elements | 1,687.2 | 1,342.8 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 4,500.0 | 1.27× faster |
| sin | 1,024 elements | 4,305.1 | 3,397.2 | 1.27× faster |
| copysign | 1,024 elements | 3,012.0 | 2,374.0 | 1.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 835.3 | 656.9 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,750.0 | 1.27× faster |
| clip | 1,024 elements | 2,712.1 | 2,130.9 | 1.27× faster |
| greater equal | 1,024 elements | 744.9 | 584.8 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,450.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 4,700.0 | 1.28× faster |
| amax | 1,024 elements | 1,783.8 | 1,393.5 | 1.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,260.0 | 4,890.0 | 1.28× faster |
| isinf | 1,024 elements | 922.5 | 720.5 | 1.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,400.0 | 4,990.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,250.0 | 7,200.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,200.0 | 1.29× faster |
| less equal | 1,024 elements | 747.5 | 580.0 | 1.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,600.0 | 13,650.0 | 1.29× faster |
| Array method: transpose | 3 elements | 270.5 | 209.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,350.0 | 20,300.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 7,000.0 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 5,000.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,900.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,450.0 | 17,100.0 | 1.31× faster |
| integer floor divide | 1,024 elements, int64 | 7,808.3 | 5,944.9 | 1.31× faster |
| Array method: reshape | 1,024 elements | 218.3 | 165.8 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 4,400.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,150.0 | 19,000.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,300.0 | 19,100.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,850.0 | 19,500.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,150.0 | 6,900.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,300.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,550.0 | 16,900.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,555.0 | 1,165.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 7,400.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 182.5 | 136.0 | 1.34× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,780.0 | 2,070.0 | 1.34× faster |
| bincount | 1,024 elements | 2,118.0 | 1,577.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,200.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,450.0 | 7,000.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,500.0 | 7,000.0 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,850.0 | 2,100.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,370.0 | 1,740.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 6,900.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,100.0 | 7,400.0 | 1.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,790.0 | 21,810.0 | 1.37× faster |
| operator.floordiv | 1,024 elements | 8,144.4 | 5,961.1 | 1.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,125.0 | 4,480.0 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,910.0 | 2,090.0 | 1.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 943.3 | 674.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 4,500.0 | 1.40× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 370.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,200.0 | 1.41× faster |
| integer operator.equal | 1,024 elements, int64 | 914.8 | 648.7 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 3,900.0 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| integer operator.greater | 1,024 elements, int64 | 951.5 | 674.4 | 1.41× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,840.0 | 2,010.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,100.0 | 1.41× faster |
| Arguments: fromiter count | 512 Python integers | 8,390.0 | 5,925.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,400.0 | 1.42× faster |
| float64 | scalar 3 | 146.0 | 103.0 | 1.42× faster |
| integer operator.less | 1,024 elements, int64 | 1,004.9 | 706.4 | 1.42× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,505.0 | 3,160.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,220.0 | 4,340.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 4,650.0 | 1.44× faster |
| float64 | scalar 1,024 | 146.0 | 101.0 | 1.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,860.0 | 18,560.0 | 1.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,260.0 | 870.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 3,900.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 4,000.0 | 1.45× faster |
| count nonzero | 1,024 elements | 1,084.5 | 747.5 | 1.45× faster |
| integer negative | 1,024 elements, int64 | 670.8 | 462.2 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,500.0 | 3,100.0 | 1.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 555.0 | 380.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 4,100.0 | 1.46× faster |
| iterable | 1,024 elements | 143.0 | 97.5 | 1.47× faster |
| integer operator.negative | 1,024 elements, int64 | 810.6 | 552.6 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,850.0 | 14,200.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,900.0 | 14,200.0 | 1.47× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 5,200.0 | 1.48× faster |
| integer operator.less equal | 1,024 elements, int64 | 997.7 | 673.6 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 12,400.0 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,900.0 | 15,350.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 3,950.0 | 1.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 2,000.0 | 1.50× faster |
| right shift | 1,024 elements | 1,894.4 | 1,261.3 | 1.50× faster |
| iterable | 3 elements | 121.5 | 80.5 | 1.51× faster |
| random.seed | seed value | 1,378.5 | 908.0 | 1.52× faster |
| power | 3 elements | 455.6 | 298.4 | 1.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 750.0 | 1.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 885.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,900.0 | 1.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,550.0 | 15,300.0 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 787.9 | 509.8 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 13,200.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,750.0 | 14,600.0 | 1.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 820.0 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,850.0 | 3,100.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,600.0 | 1.58× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| random.randint | 1,024 elements | 11,866.5 | 7,517.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,800.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 800.0 | 506.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,300.0 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,951.0 | 1,230.0 | 1.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,760.0 | 2,370.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 3,150.0 | 1.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 780.0 | 490.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,150.0 | 15,750.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 920.0 | 1.60× faster |
| fromiter | 1,024 elements | 18,158.5 | 11,352.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| signbit | 1,024 elements | 905.5 | 565.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 3,600.0 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,790.0 | 1,110.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,400.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| arange | 1,024 elements | 772.0 | 477.8 | 1.62× faster |
| Array method: reshape | 3 elements | 221.0 | 136.7 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.0 | 185.0 | 1.63× faster |
| Output reuse: log10 | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| pow | 3 elements | 497.1 | 304.8 | 1.63× faster |
| atleast 1d | 1,024 elements | 301.5 | 184.5 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,600.0 | 17,500.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 3,600.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 152.3 | 92.8 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 30,600.0 | 18,600.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,500.0 | 18,500.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,400.0 | 16,000.0 | 1.65× faster |
| subtract | 3 elements | 463.5 | 280.9 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 473.3 | 285.4 | 1.66× faster |
| mod | 3 elements | 504.9 | 303.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| integer absolute | 1,024 elements, int64 | 1,065.7 | 639.4 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,250.0 | 17,500.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,540.0 | 920.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,950.0 | 13,700.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,500.0 | 17,000.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,400.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 275.0 | 164.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,100.0 | 15,550.0 | 1.68× faster |
| Array method: ravel | 3 elements | 151.9 | 90.2 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 3,500.0 | 1.69× faster |
| add | 3 elements | 427.5 | 253.6 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,200.0 | 1.69× faster |
| remainder | 3 elements | 460.1 | 272.3 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,250.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| operator.right shift | 1,024 elements | 2,330.0 | 1,374.7 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,650.0 | 1.70× faster |
| concatenate | 3 elements | 792.0 | 466.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,200.0 | 15,400.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 470.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 3,200.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 980.0 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,850.0 | 17,500.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 280.0 | 164.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 3,500.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,250.0 | 15,300.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,700.0 | 15,550.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,550.0 | 10,750.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 620.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| integer abs | 1,024 elements, int64 | 1,031.0 | 596.2 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,700.0 | 13,100.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.0 | 225.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,250.0 | 14,500.0 | 1.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,110.0 | 15,555.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 3,500.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,483.9 | 850.8 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 4,300.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,200.0 | 12,150.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,100.0 | 12,650.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Arguments: transpose axes | 512 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,323.7 | 754.3 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,030.0 | 15,390.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 3,200.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,350.0 | 14,900.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,150.0 | 4,600.0 | 1.77× faster |
| copysign | 3 elements | 497.0 | 280.5 | 1.77× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,650.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| array equal | 1,024 elements | 1,989.5 | 1,121.0 | 1.77× faster |
| negative | 1,024 elements | 686.9 | 386.9 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,325.0 | 4,110.0 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,300.0 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| frombuffer | 1,024 elements | 288.0 | 161.5 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,085.0 | 7,335.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 3,500.0 | 1.79× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,610.0 | 900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,400.0 | 1.79× faster |
| diagonal | 32 × 32 | 800.5 | 446.0 | 1.79× faster |
| var | 1,024 elements | 12,983.0 | 7,232.5 | 1.80× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,716.4 | 2,623.5 | 1.80× faster |
| Array protocol: pickle | 3 int64 elements | 6,258.9 | 3,480.9 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,000.0 | 1.80× faster |
| Arguments: take clip | 8 × 3, float64 | 1,170.0 | 650.0 | 1.80× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,110.0 | 15,580.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,615.7 | 1,446.4 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,050.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,400.0 | 14,000.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,853.6 | 1,567.4 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,245.0 | 7,260.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,639.5 | 1,445.2 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,300.0 | 2,350.0 | 1.83× faster |
| add | 1,024 elements | 783.3 | 427.6 | 1.83× faster |
| where(condition): 1d | 8 elements | 440.0 | 240.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 300.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,650.0 | 900.0 | 1.83× faster |
| frombuffer | 3 elements | 287.0 | 156.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,500.0 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 550.0 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,535.0 | 1,380.0 | 1.84× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,690.0 | 920.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| multiply | 3 elements | 463.5 | 251.6 | 1.84× faster |
| multiply | 1,024 elements | 778.1 | 422.3 | 1.84× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.0 | 2,900.0 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 260.0 | 1.85× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,350.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,324.6 | 4,494.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,190.0 | 640.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 1,800.0 | 1.86× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 2,950.0 | 1.86× faster |
| flip | 1,024 elements | 613.5 | 329.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,300.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 5,300.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,100.0 | 3,800.0 | 1.87× faster |
| Array protocol: unpickle | 3 int64 elements | 4,552.7 | 2,435.9 | 1.87× faster |
| unique | 1,024 elements | 14,349.5 | 7,675.4 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 491.9 | 263.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 1,200.0 | 640.0 | 1.88× faster |
| ndim | 1,024 elements | 210.0 | 112.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,780.0 | 945.0 | 1.88× faster |
| ndim | 3 elements | 211.0 | 112.0 | 1.88× faster |
| zeros | 3 elements | 209.0 | 110.9 | 1.88× faster |
| interp.periodic | 1,024 elements | 53,750.0 | 28,499.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,735.0 | 15,205.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 5,450.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| zeros | 1,024 elements | 354.2 | 186.9 | 1.90× faster |
| fromiter | 3 elements | 653.0 | 344.5 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,900.0 | 1.90× faster |
| bitwise or | 1,024 elements | 1,231.8 | 648.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| nvarray | 3 elements | 203.5 | 107.0 | 1.90× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 2,750.0 | 1.91× faster |
| fmax | 3 elements | 527.0 | 276.0 | 1.91× faster |
| divide | 3 elements | 419.7 | 219.7 | 1.91× faster |
| size | 3 elements | 229.0 | 119.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,800.0 | 1.92× faster |
| subtract | 1,024 elements | 897.8 | 468.3 | 1.92× faster |
| fabs | 3 elements | 401.0 | 209.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 3,800.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,127.9 | 584.3 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,900.0 | 1.93× faster |
| Arguments: transpose axes | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| fmin | 3 elements | 526.5 | 272.5 | 1.93× faster |
| size | 1,024 elements | 231.0 | 119.5 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| abs | 1,024 elements | 730.7 | 377.6 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 480.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,550.0 | 15,250.0 | 1.94× faster |
| bitwise and | 1,024 elements | 1,105.5 | 570.5 | 1.94× faster |
| normalize | 1,024 elements | 3,079.5 | 1,589.0 | 1.94× faster |
| absolute | 1,024 elements | 743.7 | 383.1 | 1.94× faster |
| squeeze | 1 × 3 | 399.0 | 205.5 | 1.94× faster |
| empty | 3 elements | 200.4 | 103.2 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 505.0 | 260.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| square | 3 elements | 404.0 | 207.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 4,000.0 | 1.95× faster |
| floor divide | 3 elements | 494.5 | 253.4 | 1.95× faster |
| isscalar | 1,024 elements | 697.0 | 357.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,450.0 | 1.96× faster |
| empty like | 3 elements | 351.0 | 179.0 | 1.96× faster |
| isscalar | 3 elements | 701.5 | 357.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,300.0 | 4,200.0 | 1.98× faster |
| mod | 1,024 elements | 15,713.0 | 7,946.1 | 1.98× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 2,400.0 | 1.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,820.0 | 2,930.0 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,980.0 | 2,500.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,200.0 | 4,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 1,000.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| arcsinh | 3 elements | 490.0 | 244.0 | 2.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 514.7 | 255.2 | 2.02× faster |
| sinh | 3 elements | 464.0 | 230.0 | 2.02× faster |
| remainder | 1,024 elements | 14,616.0 | 7,218.3 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 400.0 | 2.02× faster |
| 2D vector addition | pre-existing rows | 494.9 | 244.1 | 2.03× faster |
| var | 3 elements | 10,777.0 | 5,310.5 | 2.03× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,655.0 | 11,140.0 | 2.03× faster |
| log | 3 elements | 412.0 | 202.5 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 1,032.9 | 507.6 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,700.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,700.0 | 2.04× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 520.0 | 2.04× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 510.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,350.0 | 3,600.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| left shift | 1,024 elements | 1,658.7 | 811.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,600.0 | 4,200.0 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 515.0 | 251.4 | 2.05× faster |
| 3D vector subtraction | pre-existing rows | 580.1 | 282.9 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 950.0 | 2.05× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,600.0 | 3,700.0 | 2.05× faster |
| bitwise xor | 1,024 elements | 1,099.1 | 535.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 563.5 | 274.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,650.0 | 800.0 | 2.06× faster |
| array | 3 elements | 380.7 | 184.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,020.0 | 1,460.0 | 2.07× faster |
| nvarray | 1,024 elements | 340.5 | 164.6 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,260.0 | 2,540.0 | 2.07× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,900.0 | 15,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,500.0 | 4,100.0 | 2.07× faster |
| atleast 2d | 3 elements | 567.5 | 273.5 | 2.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,330.0 | 640.0 | 2.08× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 3,700.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| exp | 3 elements | 444.5 | 212.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,600.0 | 10,300.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: sin | 8 × 3, float64 | 525.0 | 250.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| rint | 3 elements | 464.5 | 220.5 | 2.11× faster |
| integer remainder | 3 elements, int64 | 444.4 | 210.9 | 2.11× faster |
| where(condition): 2d | 8 × 2 | 780.0 | 370.0 | 2.11× faster |
| arcsin | 3 elements | 451.5 | 214.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| log1p | 3 elements | 454.5 | 215.0 | 2.11× faster |
| logical or | 3 elements | 458.1 | 216.5 | 2.12× faster |
| arctan | 3 elements | 401.0 | 189.5 | 2.12× faster |
| expm1 | 3 elements | 461.5 | 218.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| operator.left shift | 1,024 elements | 1,786.4 | 842.9 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| true divide | 3 elements | 463.8 | 218.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 3,700.0 | 2.14× faster |
| fmin.different | 3 elements | 481.5 | 225.5 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,800.0 | 2.14× faster |
| log2 | 3 elements | 459.0 | 214.5 | 2.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,090.0 | 1,910.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,490.0 | 1,155.0 | 2.16× faster |
| empty | 1,024 elements | 244.0 | 113.1 | 2.16× faster |
| 3D vector addition | pre-existing rows | 544.0 | 251.7 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,000.0 | 9,700.0 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| rad2deg | 3 elements | 396.8 | 182.4 | 2.18× faster |
| square | 1,024 elements | 741.0 | 340.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,300.0 | 3,800.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,100.0 | 9,200.0 | 2.18× faster |
| concatenate | 1,024 elements | 1,344.5 | 615.0 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| prod | 1,024 elements | 2,597.0 | 1,185.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,800.0 | 2.19× faster |
| 3D vector component-wise division | pre-existing rows | 487.2 | 221.7 | 2.20× faster |
| logical xor | 3 elements | 462.0 | 210.2 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,760.0 | 800.0 | 2.20× faster |
| degrees | 3 elements | 440.8 | 200.2 | 2.20× faster |
| matmul | 1,024 elements | 1,035.3 | 469.4 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| array equiv | 1,024 elements | 2,926.5 | 1,325.0 | 2.21× faster |
| not equal | 3 elements | 444.0 | 201.0 | 2.21× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| integer mod | 3 elements, int64 | 440.1 | 199.0 | 2.21× faster |
| bitwise not | 1,024 elements | 1,091.6 | 493.0 | 2.21× faster |
| operator.xor | 1,024 elements | 1,244.3 | 560.5 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| bitwise invert | 1,024 elements | 1,047.5 | 470.2 | 2.23× faster |
| log10 | 3 elements | 428.0 | 192.0 | 2.23× faster |
| radians | 3 elements | 397.8 | 178.2 | 2.23× faster |
| invert | 1,024 elements | 1,044.9 | 467.9 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,340.0 | 600.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer floor divide | 3 elements, int64 | 445.1 | 199.0 | 2.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,645.0 | 730.0 | 2.25× faster |
| integer less | 3 elements, int64 | 542.7 | 240.7 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,700.0 | 13,600.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,700.0 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 450.3 | 199.0 | 2.26× faster |
| 2D vector component-wise division | pre-existing rows | 489.0 | 216.0 | 2.26× faster |
| cumprod | 1,024 elements | 5,638.8 | 2,489.1 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| dot | 1,024 elements | 831.2 | 366.2 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,100.0 | 13,700.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 3,300.0 | 2.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,700.0 | 2,065.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,150.0 | 2,700.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,450.0 | 8,100.0 | 2.28× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,450.0 | 12,900.0 | 2.28× faster |
| where(condition): 1d | 512 elements | 2,010.0 | 880.0 | 2.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| deg2rad | 3 elements | 426.5 | 186.5 | 2.29× faster |
| minimum | 3 elements | 487.7 | 212.8 | 2.29× faster |
| equal | 3 elements | 449.7 | 196.1 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,500.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,750.0 | 3,800.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 431.6 | 187.2 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| left shift | 3 elements | 434.6 | 188.1 | 2.31× faster |
| nanmin | 1,024 elements, finite/NaN | 3,651.0 | 1,579.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 3,200.0 | 2.31× faster |
| Array method: flatten | 3 elements | 335.9 | 145.0 | 2.32× faster |
| right shift | 3 elements | 422.8 | 182.1 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,650.0 | 2,000.0 | 2.33× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 459.6 | 197.5 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,050.0 | 12,900.0 | 2.33× faster |
| Array method: copy | 3 elements | 296.1 | 127.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| Arguments: bincount weights | 8 elements | 630.0 | 270.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| nanmax | 1,024 elements, finite/NaN | 3,718.0 | 1,592.5 | 2.33× faster |
| greater equal | 3 elements | 454.6 | 194.5 | 2.34× faster |
| integer power | 1,024 elements, int64 | 2,141.3 | 915.1 | 2.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 350.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,250.0 | 11,200.0 | 2.34× faster |
| signbit | 3 elements | 405.0 | 172.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,650.0 | 12,200.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,900.0 | 12,300.0 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 705.0 | 300.0 | 2.35× faster |
| integer pow | 1,024 elements, int64 | 2,146.1 | 913.1 | 2.35× faster |
| bitwise xor | 3 elements | 417.5 | 177.3 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,193.0 | 505.9 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 1,102.2 | 467.1 | 2.36× faster |
| arctan2 | 3 elements | 468.0 | 198.3 | 2.36× faster |
| trunc | 3 elements | 508.0 | 215.0 | 2.36× faster |
| integer pow | 3 elements, int64 | 424.4 | 179.6 | 2.36× faster |
| integer not equal | 3 elements, int64 | 436.5 | 184.7 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,100.0 | 12,300.0 | 2.37× faster |
| integer less equal | 3 elements, int64 | 487.7 | 206.1 | 2.37× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| isnan | 3 elements | 394.5 | 166.5 | 2.37× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,467.0 | 617.7 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.0 | 2,000.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,400.0 | 2.38× faster |
| less | 3 elements | 458.8 | 192.8 | 2.38× faster |
| greater | 3 elements | 457.7 | 192.2 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| column stack | 1,024 elements | 3,530.5 | 1,475.0 | 2.39× faster |
| Output reuse: concatenate | 8 × 3, float64 | 935.0 | 390.0 | 2.40× faster |
| isinf | 3 elements | 397.0 | 165.5 | 2.40× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,405.4 | 585.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,000.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 290.0 | 2.41× faster |
| Array method: astype | 1,024 elements | 1,198.3 | 495.2 | 2.42× faster |
| less equal | 3 elements | 463.0 | 191.3 | 2.42× faster |
| maximum | 3 elements | 459.5 | 189.8 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: searchsorted right | 512 elements | 1,115.0 | 460.0 | 2.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 330.0 | 2.42× faster |
| isfinite | 3 elements | 410.0 | 169.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| operator.matmul | 1,024 elements | 1,148.5 | 472.5 | 2.43× faster |
| Array method: astype | 3 elements | 415.3 | 170.3 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| integer add | 3 elements, int64 | 432.7 | 177.3 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| integer multiply | 3 elements, int64 | 429.1 | 174.2 | 2.46× faster |
| array split | 1,024 elements | 7,869.0 | 3,190.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,350.0 | 2.47× faster |
| integer absolute | 3 elements, int64 | 400.7 | 162.2 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| bitwise and | 3 elements | 437.7 | 177.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| integer power | 3 elements, int64 | 442.3 | 178.8 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 2,700.0 | 2.48× faster |
| diagonal | 1 × 3 | 1,114.0 | 447.5 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 5,100.0 | 2.49× faster |
| integer operator.power | 1,024 elements, int64 | 2,465.1 | 988.7 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 2,300.0 | 2.52× faster |
| bitwise or | 3 elements | 467.1 | 185.1 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| inner | 1,024 elements | 1,037.0 | 410.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| floor | 3 elements | 414.4 | 163.6 | 2.53× faster |
| copy | 3 elements | 587.0 | 231.5 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,400.0 | 2.54× faster |
| interp.unordered | 1,024 elements | 37,978.0 | 14,919.5 | 2.55× faster |
| linspace: dtype=int64 | 512 samples | 8,205.0 | 3,220.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| integer subtract | 3 elements, int64 | 419.6 | 163.6 | 2.56× faster |
| hypot | 3 elements | 451.8 | 176.0 | 2.57× faster |
| logical and | 3 elements | 458.1 | 178.4 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 6,580.0 | 2,550.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,500.0 | 2,900.0 | 2.59× faster |
| split | 1,024 elements | 8,654.5 | 3,342.0 | 2.59× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,080.0 | 1,570.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,190.0 | 11,975.0 | 2.60× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| indices | 32 × 32 | 4,546.0 | 1,740.0 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| operator.right shift | 3 elements | 497.9 | 190.3 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 2,500.0 | 2.62× faster |
| operator.left shift | 3 elements | 499.0 | 190.2 | 2.62× faster |
| in-place mod | 3 elements | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: multiply | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 270.0 | 2.63× faster |
| round.decimals | 3 elements | 2,855.0 | 1,085.5 | 2.63× faster |
| cos | 3 elements | 400.1 | 152.1 | 2.63× faster |
| ceil | 3 elements | 415.8 | 157.8 | 2.63× faster |
| operator.floordiv | 3 elements | 511.4 | 193.9 | 2.64× faster |
| integer divmod | 3 elements, int64 | 1,103.1 | 418.2 | 2.64× faster |
| nonzero | 3 elements | 622.5 | 235.5 | 2.64× faster |
| Output reuse: add | 8 × 3, float64 | 635.0 | 240.0 | 2.65× faster |
| integer operator.remainder | 3 elements, int64 | 510.5 | 192.9 | 2.65× faster |
| Arguments: interp period | 512 elements | 21,825.0 | 8,240.0 | 2.65× faster |
| around.decimals | 3 elements | 2,917.0 | 1,100.5 | 2.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| result type | 3 elements | 211.8 | 79.7 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| flip | 3 elements | 1,126.0 | 422.0 | 2.67× faster |
| result type | 1,024 elements | 211.6 | 79.3 | 2.67× faster |
| shape | 1,024 elements | 234.0 | 87.5 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 295.0 | 2.68× faster |
| shape | 3 elements | 234.5 | 87.5 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 424.0 | 158.0 | 2.68× faster |
| squared length | 1,024 elements | 994.9 | 370.4 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,350.0 | 500.0 | 2.70× faster |
| squared distance | 1,024 elements | 1,928.0 | 713.6 | 2.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 1,120.0 | 2.71× faster |
| nonzero | 1,024 elements | 4,805.5 | 1,772.5 | 2.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| array split | 3 elements | 6,957.0 | 2,553.0 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,863.0 | 11,683.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,980.0 | 1,450.0 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,250.0 | 1,900.0 | 2.76× faster |
| linspace: dtype=float64 | 512 samples | 6,415.0 | 2,320.0 | 2.77× faster |
| Array protocol: iter | 1,024 int64 elements | 34,815.0 | 12,585.5 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,670.0 | 960.0 | 2.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 541.0 | 194.4 | 2.78× faster |
| flatnonzero | 1,024 elements | 5,218.5 | 1,874.5 | 2.78× faster |
| integer operator.greater equal | 3 elements, int64 | 506.2 | 181.6 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| arccos | 3 elements | 411.7 | 147.5 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,400.0 | 4,800.0 | 2.79× faster |
| bitwise not | 3 elements | 409.0 | 146.4 | 2.79× faster |
| tan | 3 elements | 400.0 | 143.1 | 2.80× faster |
| unravel index | 3 elements | 917.5 | 328.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| operator.xor | 3 elements | 486.5 | 173.7 | 2.80× faster |
| integer positive | 3 elements, int64 | 394.8 | 140.8 | 2.80× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| arange | 3 elements | 482.2 | 171.6 | 2.81× faster |
| positive | 3 elements | 407.9 | 145.1 | 2.81× faster |
| count nonzero | 3 elements | 325.0 | 115.5 | 2.81× faster |
| split | 3 elements | 7,603.0 | 2,698.0 | 2.82× faster |
| sin | 3 elements | 393.3 | 139.5 | 2.82× faster |
| isneginf | 1,024 elements | 2,440.5 | 865.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: amax | 512 × 3, float64 | 15,815.0 | 5,595.0 | 2.83× faster |
| Array method: copy | 1,024 elements | 551.3 | 194.6 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Array method: flatten | 1,024 elements | 619.5 | 217.7 | 2.85× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| invert | 3 elements | 399.3 | 139.6 | 2.86× faster |
| integer negative | 3 elements, int64 | 400.7 | 140.0 | 2.86× faster |
| integer minimum | 3 elements, int64 | 426.8 | 149.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,900.0 | 2.87× faster |
| Output reuse: fmin | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| operator.divmod | 3 elements | 1,357.2 | 472.8 | 2.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,120.0 | 390.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| integer operator.power | 3 elements, int64 | 513.5 | 177.9 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 488.2 | 169.1 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 573.6 | 197.7 | 2.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,945.0 | 5,150.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| sign | 3 elements | 409.6 | 140.7 | 2.91× faster |
| logical not | 3 elements | 397.0 | 136.3 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,800.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| bitwise invert | 3 elements | 408.7 | 140.0 | 2.92× faster |
| integer operator.bitwise and | 3 elements, int64 | 536.3 | 182.2 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| transpose | 16 × 64 | 478.0 | 162.0 | 2.95× faster |
| integer abs | 3 elements, int64 | 399.1 | 135.2 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| integer maximum | 3 elements, int64 | 438.9 | 148.6 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 19,200.0 | 6,500.0 | 2.95× faster |
| integer operator.add | 3 elements, int64 | 490.6 | 166.0 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 19,300.0 | 6,500.0 | 2.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,380.0 | 800.0 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,150.0 | 2,400.0 | 2.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,160.0 | 725.0 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| empty like | 1,024 elements | 516.5 | 172.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,250.0 | 4,400.0 | 3.01× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 225.0 | 3.02× faster |
| integer operator.greater | 3 elements, int64 | 509.0 | 168.3 | 3.02× faster |
| 3D vector absolute value | pre-existing rows | 432.4 | 142.9 | 3.03× faster |
| integer operator.less equal | 3 elements, int64 | 554.1 | 182.9 | 3.03× faster |
| Output reuse: amin | 512 × 3, float64 | 15,850.0 | 5,230.0 | 3.03× faster |
| Output reuse: argmin | 8 × 3, float64 | 970.0 | 320.0 | 3.03× faster |
| integer subtract | 1,024 elements, int64 | 1,058.9 | 348.6 | 3.04× faster |
| integer operator.multiply | 3 elements, int64 | 483.3 | 158.7 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 945.0 | 310.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 1,900.0 | 3.05× faster |
| where | 1,024 elements | 2,249.5 | 736.3 | 3.06× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,070.0 | 350.0 | 3.06× faster |
| integer operator.equal | 3 elements, int64 | 528.1 | 172.7 | 3.06× faster |
| variable-count repeat | 512 elements, int64, contiguous | 18,200.0 | 5,950.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,950.0 | 3,900.0 | 3.06× faster |
| 2D vector absolute value | pre-existing rows | 437.9 | 142.8 | 3.07× faster |
| integer operator.subtract | 3 elements, int64 | 508.5 | 165.7 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 2,180.0 | 710.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,300.0 | 5,950.0 | 3.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 886.1 | 285.4 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,735.0 | 3,130.0 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,700.0 | 3.12× faster |
| Arguments: take clip | 512 × 3, float64 | 6,335.0 | 2,030.0 | 3.12× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,065.0 | 660.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 53,350.0 | 17,050.0 | 3.13× faster |
| transpose | 1 × 3 | 457.0 | 146.0 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 315.0 | 3.14× faster |
| linspace: retstep=True | 512 samples | 6,120.0 | 1,940.0 | 3.15× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 225.0 | 3.16× faster |
| sqrt | 3 elements | 390.0 | 123.2 | 3.17× faster |
| linspace: dtype=bool | 512 samples | 7,410.0 | 2,340.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,040.0 | 960.0 | 3.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,645.0 | 1,150.0 | 3.17× faster |
| abs | 3 elements | 412.6 | 129.9 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 2,200.0 | 3.18× faster |
| reshape | 1,024 elements | 872.0 | 274.0 | 3.18× faster |
| absolute | 3 elements | 416.8 | 130.8 | 3.19× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| integer add | 1,024 elements, int64 | 1,117.1 | 347.7 | 3.21× faster |
| Arguments: index range | 512 × 3, float64 | 29,480.0 | 9,175.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,705.0 | 840.0 | 3.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,200.0 | 3.23× faster |
| vstack | 1,024 elements | 3,086.5 | 952.0 | 3.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,300.0 | 400.0 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,850.0 | 1,800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| take | 1,024 elements | 4,839.0 | 1,487.5 | 3.25× faster |
| Array method: all | 1,024 elements | 3,101.1 | 951.9 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,480.0 | 760.0 | 3.26× faster |
| negative | 3 elements | 427.7 | 130.4 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,600.0 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 954.5 | 289.0 | 3.30× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 3,700.0 | 3.32× faster |
| Array method: prod | 3 elements | 775.5 | 233.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| integer operator.negative | 3 elements, int64 | 443.2 | 132.6 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,600.0 | 3.34× faster |
| copy | 1,024 elements | 1,013.5 | 303.0 | 3.34× faster |
| integer operator.positive | 3 elements, int64 | 463.7 | 138.6 | 3.35× faster |
| bincount | 3 elements | 736.5 | 220.0 | 3.35× faster |
| integer operator.add | 1,024 elements, int64 | 1,190.1 | 353.9 | 3.36× faster |
| bool | scalar 3 | 322.0 | 95.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| bool | scalar 1,024 | 322.5 | 95.5 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,550.0 | 4,600.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,200.0 | 4,200.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,285.0 | 670.0 | 3.41× faster |
| frombuffer.offset | 1,024 elements | 622.5 | 182.5 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,480.0 | 1,895.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| diag | 3 elements | 1,362.5 | 397.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 2,370.0 | 690.0 | 3.43× faster |
| frombuffer.offset | 3 elements | 620.0 | 180.5 | 3.43× faster |
| column stack | 3 elements | 2,285.5 | 664.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,500.0 | 4,500.0 | 3.44× faster |
| unique: return counts | 512 elements | 14,400.0 | 4,180.0 | 3.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,500.0 | 4,200.0 | 3.45× faster |
| distance | 1,024 elements | 2,703.0 | 782.4 | 3.45× faster |
| 3D vector unary plus | pre-existing rows | 466.9 | 135.1 | 3.46× faster |
| 2D vector unary plus | pre-existing rows | 466.1 | 134.8 | 3.46× faster |
| array equal | 3 elements | 1,480.5 | 428.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| isposinf | 1,024 elements | 2,979.5 | 858.5 | 3.47× faster |
| fliplr | 1,024 elements | 439.5 | 126.5 | 3.47× faster |
| integer operator.absolute | 3 elements, int64 | 463.1 | 133.2 | 3.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,845.0 | 530.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,300.0 | 4,100.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,900.0 | 4,550.0 | 3.49× faster |
| broadcast arrays | 3 elements | 1,473.5 | 421.5 | 3.50× faster |
| isclose | 1,024 elements | 20,890.0 | 5,972.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,750.0 | 4,500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| reshape | 3 elements | 901.5 | 257.0 | 3.51× faster |
| linspace: endpoint=False | 512 samples | 5,160.0 | 1,470.0 | 3.51× faster |
| integer operator.invert | 3 elements, int64 | 451.3 | 128.5 | 3.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,370.0 | 390.0 | 3.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 7,200.0 | 3.51× faster |
| Array method: max | 3 elements | 687.8 | 194.8 | 3.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,500.0 | 4,100.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 1,477.0 | 417.5 | 3.54× faster |
| array equiv | 3 elements | 1,973.0 | 557.0 | 3.54× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 200.0 | 3.55× faster |
| Arguments: searchsorted right | 8 elements | 1,030.0 | 290.0 | 3.55× faster |
| Array method: min | 3 elements | 691.7 | 194.7 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| Array method: sum | 1,024 elements | 1,054.5 | 296.0 | 3.56× faster |
| vstack | 3 elements | 2,476.0 | 695.0 | 3.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,174.8 | 328.9 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 966.2 | 270.3 | 3.57× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,490.0 | 695.0 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,450.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 4,600.0 | 3.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,105.0 | 3,650.0 | 3.59× faster |
| diag | 32 elements | 1,842.5 | 512.5 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| random.rand | 3 elements | 716.5 | 199.0 | 3.60× faster |
| eye | 32 × 32 | 1,748.0 | 485.0 | 3.60× faster |
| diff | 3 elements | 2,226.5 | 616.5 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,850.0 | 3.62× faster |
| flatnonzero | 3 elements | 1,197.0 | 330.5 | 3.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| cumsum | 1,024 elements | 3,752.0 | 1,030.0 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 362.5 | 99.5 | 3.64× faster |
| squeeze | 1 × 16 × 64 | 1,004.0 | 275.0 | 3.65× faster |
| moveaxis | 16 × 64 | 2,421.5 | 663.0 | 3.65× faster |
| Output reuse: stack | 8 × 3, float64 | 2,630.0 | 720.0 | 3.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,920.0 | 1,890.0 | 3.66× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,620.0 | 715.0 | 3.66× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,680.0 | 730.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,650.0 | 4,800.0 | 3.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 450.0 | 3.69× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 6,850.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,300.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,350.0 | 3.70× faster |
| Output reuse: sum | 512 × 3, float64 | 7,080.0 | 1,910.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,600.0 | 4,200.0 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 644.1 | 173.4 | 3.71× faster |
| unique: return index | 512 elements | 16,380.0 | 4,400.0 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,013.1 | 271.8 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,200.0 | 3,800.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,024.9 | 274.2 | 3.74× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 999.3 | 266.6 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,750.0 | 4,200.0 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,900.0 | 4,500.0 | 3.76× faster |
| divmod | 3 elements | 1,142.5 | 303.6 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,950.0 | 3,700.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,350.0 | 3,800.0 | 3.78× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 630.0 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,088.7 | 287.6 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,032.9 | 272.5 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,400.0 | 3.79× faster |
| intp | scalar 3 | 359.5 | 94.5 | 3.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,083.4 | 283.3 | 3.82× faster |
| diff | 1,024 elements | 3,136.5 | 819.5 | 3.83× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,039.5 | 271.5 | 3.83× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,860.0 | 2,575.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,048.7 | 273.4 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,070.7 | 278.9 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,045.0 | 271.6 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,069.4 | 277.4 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector negation | pre-existing rows | 482.8 | 125.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,000.0 | 4,400.0 | 3.86× faster |
| 2D vector negation | pre-existing rows | 482.0 | 124.7 | 3.87× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| fliplr | 3 elements | 494.5 | 127.5 | 3.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,480.0 | 380.0 | 3.89× faster |
| int64 | scalar 1,024 | 367.0 | 94.0 | 3.90× faster |
| determinant | 32 × 32 | 10,562.0 | 2,704.2 | 3.91× faster |
| int64 | scalar 3 | 368.0 | 94.0 | 3.91× faster |
| outer | 1,024 elements | 17,251.0 | 4,393.0 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,096.3 | 278.2 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| intp | scalar 1,024 | 369.5 | 93.5 | 3.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,120.0 | 1,800.0 | 3.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,720.0 | 940.0 | 3.96× faster |
| stack | 1,024 elements | 3,427.8 | 864.7 | 3.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,770.0 | 950.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,300.0 | 3,600.0 | 3.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,870.0 | 470.0 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,800.0 | 3,700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,092.7 | 273.1 | 4.00× faster |
| linalg.det | 32 × 32 | 10,743.0 | 2,675.0 | 4.02× faster |
| cross | 1,024 × 3 | 26,269.0 | 6,533.3 | 4.02× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,560.0 | 1,880.0 | 4.02× faster |
| take | 3 elements | 1,109.5 | 275.5 | 4.03× faster |
| Output reuse: take | 512 × 3, float64 | 6,070.0 | 1,495.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,200.0 | 1,280.0 | 4.06× faster |
| eye | 2 × 2 | 1,498.0 | 368.5 | 4.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,770.0 | 1,165.0 | 4.09× faster |
| positive | 1,024 elements | 877.1 | 212.8 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,900.0 | 4,100.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,900.0 | 4,100.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,135.9 | 275.2 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 845.1 | 204.6 | 4.13× faster |
| ravel multi index | 3 elements | 1,043.5 | 252.5 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 440.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| allclose | 1,024 elements | 26,603.0 | 6,390.5 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,295.0 | 550.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| ix  | 1,024 elements | 2,139.6 | 512.1 | 4.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,540.0 | 2,270.0 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 803.4 | 191.1 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| trace | 32 × 32 | 1,407.0 | 333.5 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,600.0 | 4.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,975.0 | 940.0 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,750.0 | 650.0 | 4.23× faster |
| identity | 32 × 32 | 2,250.5 | 531.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 3,600.0 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,350.0 | 790.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| moveaxis | 1 × 3 | 2,599.5 | 610.5 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,550.0 | 4.26× faster |
| identity | 2 × 2 | 1,739.0 | 408.0 | 4.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,015.0 | 1,880.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,930.0 | 1,620.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,510.0 | 350.0 | 4.31× faster |
| Output reuse: prod | 512 × 3, float64 | 6,430.0 | 1,490.0 | 4.32× faster |
| ix  | 3 elements | 2,139.9 | 495.1 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,059.1 | 244.9 | 4.32× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,515.0 | 350.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 2,493.7 | 574.3 | 4.34× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,545.0 | 1,730.0 | 4.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 5,500.0 | 4.36× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,970.0 | 2,280.0 | 4.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,030.0 | 1,150.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,250.0 | 2,110.0 | 4.38× faster |
| full | 3 elements | 831.0 | 189.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| rad2deg | 1,024 elements | 2,014.4 | 457.3 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,500.0 | 1,700.0 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 809.8 | 183.4 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 806.1 | 181.8 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 804.1 | 181.1 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| degrees | 1,024 elements | 2,255.3 | 504.7 | 4.47× faster |
| meshgrid | two 32-element vectors | 15,381.5 | 3,439.5 | 4.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 2,850.0 | 4.49× faster |
| integer positive | 1,024 elements, int64 | 913.9 | 203.1 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D vector addition | existing row, tuple as left operand | 812.0 | 179.8 | 4.52× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,085.0 | 460.0 | 4.53× faster |
| 2D vector subtraction | existing row, tuple as left operand | 817.9 | 180.2 | 4.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,020.0 | 445.0 | 4.54× faster |
| stack | 3 elements | 2,560.5 | 563.0 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 803.3 | 176.4 | 4.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,150.0 | 3,100.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 3D vector addition | existing row, tuple as right operand | 844.6 | 184.7 | 4.57× faster |
| Array method: any | 3 elements | 1,741.0 | 380.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,270.0 | 710.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| Arguments: var correction | 512 × 3, float64 | 26,520.0 | 5,740.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as left operand | 849.8 | 183.8 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 861.9 | 186.1 | 4.63× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| broadcast to | 3 elements | 2,616.5 | 562.0 | 4.66× faster |
| full like | 3 elements | 1,160.0 | 249.0 | 4.66× faster |
| expand dims | 1,024 elements | 1,612.5 | 346.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,100.0 | 4.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 834.4 | 178.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 650.0 | 4.69× faster |
| expand dims | 3 elements | 2,220.0 | 473.0 | 4.69× faster |
| integer true divide | 3 elements, int64 | 1,002.1 | 213.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 850.0 | 4.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 866.4 | 184.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.0 | 4,900.0 | 4.71× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,320.0 | 490.0 | 4.73× faster |
| 3D vector subtraction | existing row, tuple as right operand | 882.6 | 186.4 | 4.73× faster |
| integer divide | 3 elements, int64 | 1,014.7 | 213.8 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 878.1 | 184.8 | 4.75× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,570.0 | 6,220.0 | 4.75× faster |
| rollaxis | 1 × 3 | 882.5 | 185.5 | 4.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 650.0 | 4.77× faster |
| Output reuse: radians | 512 × 3, float64 | 2,625.0 | 550.0 | 4.77× faster |
| matmul | 3 elements | 876.5 | 183.5 | 4.78× faster |
| broadcast to | 1,024 elements | 2,698.5 | 564.0 | 4.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 881.3 | 183.4 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| interp | 3 elements | 1,000.5 | 207.5 | 4.82× faster |
| Output reuse: std | 512 × 3, float64 | 29,360.0 | 6,080.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| interp.unordered | 3 elements | 963.0 | 199.0 | 4.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| Arguments: std correction | 512 × 3, float64 | 29,545.0 | 6,075.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,295.0 | 470.0 | 4.88× faster |
| vecdot | 3 elements | 930.5 | 190.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| integer operator.positive | 1,024 elements, int64 | 1,033.8 | 210.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,170.0 | 6,120.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| full like | 1,024 elements | 1,479.5 | 299.5 | 4.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,250.0 | 4.96× faster |
| all | 1,024 elements | 3,859.1 | 775.6 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,560.0 | 710.0 | 5.01× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,710.0 | 540.0 | 5.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,040.0 | 5,775.0 | 5.03× faster |
| searchsorted | 3 elements | 1,106.0 | 219.5 | 5.04× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,320.0 | 5,815.0 | 5.04× faster |
| broadcast shapes | 1,024 elements | 1,567.0 | 310.5 | 5.05× faster |
| broadcast shapes | 3 elements | 1,568.0 | 310.5 | 5.05× faster |
| Arguments: unique equal nan | 512 elements | 14,525.0 | 2,875.0 | 5.05× faster |
| full | 1,024 elements | 1,190.5 | 235.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| Output reuse: var | 512 × 3, float64 | 28,200.0 | 5,540.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| std | 1,024 elements | 13,920.5 | 2,706.5 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,050.0 | 590.0 | 5.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,065.0 | 205.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| trace | 1 × 3 | 1,594.0 | 306.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| repeat | 3 elements | 1,167.0 | 222.0 | 5.26× faster |
| hstack | 1,024 elements | 2,388.9 | 453.3 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,535.0 | 290.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| where | 3 elements | 1,004.7 | 188.3 | 5.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.0 | 660.0 | 5.34× faster |
| Array protocol: repr | 1,024 int64 elements | 35,319.0 | 6,608.2 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,250.0 | 5.36× faster |
| fabs | 1,024 elements | 2,462.5 | 458.0 | 5.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,590.0 | 665.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,620.0 | 670.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,315.0 | 13,675.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Array method: mean | 1,024 elements | 3,020.5 | 541.5 | 5.58× faster |
| integer operator.true divide | 3 elements, int64 | 1,067.8 | 191.3 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 17,950.0 | 3,200.0 | 5.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,510.0 | 1,160.0 | 5.61× faster |
| 2D vector cross product | pre-existing rows | 491.1 | 87.5 | 5.61× faster |
| array | 1,024 elements | 35,397.0 | 6,305.3 | 5.61× faster |
| integer operator.matmul | 3 elements, int64 | 963.4 | 170.9 | 5.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,685.0 | 11,780.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,925.0 | 13,180.0 | 5.68× faster |
| Output reuse: mean | 512 × 3, float64 | 10,450.0 | 1,820.0 | 5.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,680.0 | 815.0 | 5.74× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,455.0 | 3,385.0 | 5.75× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,830.0 | 1,360.0 | 5.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 1,300.0 | 5.77× faster |
| repeat | 1,024 elements | 7,528.5 | 1,304.0 | 5.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| argmin | 3 elements | 1,184.5 | 203.5 | 5.82× faster |
| deg2rad | 1,024 elements | 2,147.2 | 367.8 | 5.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,480.0 | 2,130.0 | 5.86× faster |
| rollaxis | 16 × 64 | 1,149.0 | 196.0 | 5.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| sum | 1,024 elements | 1,673.6 | 282.9 | 5.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,795.0 | 810.0 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 1,255.0 | 212.0 | 5.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,255.0 | 3,250.0 | 5.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,980.0 | 11,950.0 | 5.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,635.0 | 780.0 | 5.94× faster |
| Array method: sum | 3 elements | 713.1 | 119.5 | 5.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| argmax | 3 elements | 1,212.5 | 202.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,370.0 | 560.0 | 6.02× faster |
| nansum | 1,024 elements, finite/NaN | 10,449.5 | 1,736.0 | 6.02× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,370.0 | 1,220.0 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,600.0 | 430.0 | 6.05× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,305.0 | 1,040.0 | 6.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,200.0 | 6.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,440.0 | 565.0 | 6.09× faster |
| meshgrid | two 3-element vectors | 14,011.0 | 2,299.5 | 6.09× faster |
| zeros like: dtype=bool | 8 elements | 1,290.0 | 210.0 | 6.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,450.0 | 1,200.0 | 6.21× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 560.0 | 6.25× faster |
| around | 3 elements | 1,201.0 | 191.5 | 6.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,070.0 | 330.0 | 6.27× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,050.0 | 6.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,795.0 | 750.0 | 6.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,000.0 | 1,090.0 | 6.42× faster |
| radians | 1,024 elements | 1,999.8 | 309.9 | 6.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,400.0 | 990.0 | 6.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,000.0 | 1,700.0 | 6.47× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 210.0 | 6.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,020.0 | 770.0 | 6.52× faster |
| zeros like: dtype=int | 8 elements | 1,310.0 | 200.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,000.0 | 6.60× faster |
| operator.matmul | 3 elements | 1,051.0 | 158.0 | 6.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| diagflat | 32 elements | 5,844.5 | 863.0 | 6.77× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,830.0 | 270.0 | 6.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| ones | 1,024 elements | 1,228.2 | 178.0 | 6.90× faster |
| ravel multi index | 1,024 elements | 5,971.5 | 865.0 | 6.90× faster |
| Output reuse: amin | 8 × 3, float64 | 2,215.0 | 320.0 | 6.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,100.0 | 4,200.0 | 6.93× faster |
| zeros like: dtype=float | 512 elements | 1,525.0 | 220.0 | 6.93× faster |
| Arguments: unique options | 512 elements | 34,745.0 | 4,985.0 | 6.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,225.0 | 460.0 | 7.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,125.0 | 730.0 | 7.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,000.0 | 710.0 | 7.04× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 210.0 | 7.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,280.0 | 4,860.0 | 7.05× faster |
| ones like | 3 elements | 1,351.5 | 191.0 | 7.08× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,840.0 | 260.0 | 7.08× faster |
| Array method: mean | 3 elements | 2,623.0 | 366.5 | 7.16× faster |
| argwhere | 1,024 elements | 7,351.4 | 1,025.3 | 7.17× faster |
| Array method: all | 3 elements | 1,700.2 | 236.4 | 7.19× faster |
| Output reuse: amax | 8 × 3, float64 | 2,320.0 | 320.0 | 7.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,310.0 | 450.0 | 7.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,770.0 | 510.0 | 7.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,810.0 | 8,085.0 | 7.40× faster |
| prod | 3 elements | 1,405.0 | 188.5 | 7.45× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,590.0 | 8,110.0 | 7.47× faster |
| Output reuse: sum | 8 × 3, float64 | 2,030.0 | 270.0 | 7.52× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,885.0 | 645.0 | 7.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,900.0 | 7.58× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,440.0 | 190.0 | 7.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,885.0 | 7,490.0 | 7.59× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,680.0 | 1,010.0 | 7.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,175.0 | 680.0 | 7.61× faster |
| unique with inverse indices | 512 elements, int64, reversed | 32,000.0 | 4,200.0 | 7.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,325.0 | 7,515.0 | 7.63× faster |
| ones like | 1,024 elements | 1,850.5 | 242.5 | 7.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,910.0 | 250.0 | 7.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,040.0 | 7,950.0 | 7.68× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 342,930.0 | 44,520.0 | 7.70× faster |
| zeros like | 1,024 elements | 1,479.9 | 191.6 | 7.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,780.0 | 230.0 | 7.74× faster |
| indices | 2 × 2 | 2,939.0 | 379.5 | 7.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,715.0 | 7,380.0 | 7.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,760.0 | 7,890.0 | 7.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,315.0 | 7,685.0 | 7.85× faster |
| round | 3 elements | 1,083.7 | 137.0 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,540.0 | 700.0 | 7.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,520.0 | 7,765.0 | 7.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,400.0 | 7,550.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,455.0 | 7,500.0 | 8.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,935.0 | 7,420.0 | 8.08× faster |
| mean | 1,024 elements | 3,244.0 | 401.0 | 8.09× faster |
| inner | 3 elements | 1,021.5 | 125.5 | 8.14× faster |
| random.uniform | 3 elements | 2,078.0 | 255.0 | 8.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,470.0 | 7,405.0 | 8.17× faster |
| cumsum | 3 elements | 1,465.0 | 178.5 | 8.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| ones | 3 elements | 969.2 | 116.6 | 8.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 600.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,685.0 | 6,570.0 | 8.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,100.0 | 600.0 | 8.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 200.0 | 8.50× faster |
| Arguments: interp period | 8 elements | 11,325.0 | 1,325.0 | 8.55× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,615.0 | 650.0 | 8.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,700.0 | 8.65× faster |
| 2D vector dot product | pre-existing rows | 751.5 | 86.6 | 8.68× faster |
| 3D vector dot product | pre-existing rows | 750.1 | 86.4 | 8.68× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,360.0 | 270.0 | 8.74× faster |
| isneginf | 3 elements | 1,413.0 | 161.0 | 8.78× faster |
| linspace: dtype=int64 | 8 samples | 6,455.0 | 730.0 | 8.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,390.0 | 6,360.0 | 8.87× faster |
| clip | 3 elements | 2,070.3 | 233.4 | 8.87× faster |
| hstack | 3 elements | 1,706.3 | 192.3 | 8.87× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 190.0 | 9.00× faster |
| tile | 1,024 elements | 3,716.5 | 412.0 | 9.02× faster |
| linspace | 1,024 elements | 6,788.3 | 749.1 | 9.06× faster |
| dot | 3 elements | 731.8 | 80.4 | 9.10× faster |
| unique: return index | 8 elements | 6,015.0 | 660.0 | 9.11× faster |
| Output reuse: all | 8 × 3, float64 | 2,200.0 | 240.0 | 9.17× faster |
| interp.periodic | 3 elements | 12,316.5 | 1,336.0 | 9.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,745.0 | 620.0 | 9.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,635.0 | 6,315.0 | 9.29× faster |
| zeros like | 3 elements | 1,194.7 | 128.4 | 9.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,865.0 | 625.0 | 9.38× faster |
| linspace: dtype=float64 | 8 samples | 5,620.0 | 590.0 | 9.53× faster |
| any | 3 elements | 2,373.5 | 244.0 | 9.73× faster |
| Output reuse: any | 8 × 3, float64 | 2,340.0 | 240.0 | 9.75× faster |
| Output reuse: all | 512 × 3, float64 | 9,495.0 | 960.0 | 9.89× faster |
| ptp | 3 elements | 2,539.0 | 255.0 | 9.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,950.0 | 1,700.0 | 9.97× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 2,150.8 | 213.7 | 10.06× faster |
| diagflat | 3 elements | 4,707.5 | 464.0 | 10.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,135.0 | 210.0 | 10.17× faster |
| Array method: any | 1,024 elements | 3,910.5 | 384.0 | 10.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| cumprod | 3 elements | 1,556.6 | 150.9 | 10.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,870.0 | 180.0 | 10.39× faster |
| amin | 3 elements | 1,448.7 | 136.6 | 10.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,360.0 | 2,010.0 | 10.63× faster |
| amax | 3 elements | 1,539.5 | 143.8 | 10.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,650.0 | 10.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,390.0 | 1,990.0 | 10.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,240.0 | 2,060.0 | 10.80× faster |
| isposinf | 3 elements | 1,852.5 | 170.0 | 10.90× faster |
| outer | 3 elements | 2,646.5 | 241.5 | 10.96× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,440.0 | 400.0 | 11.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,470.0 | 400.0 | 11.17× faster |
| linspace: dtype=bool | 8 samples | 6,185.0 | 550.0 | 11.25× faster |
| sum | 3 elements | 1,440.5 | 125.0 | 11.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,565.0 | 220.0 | 11.66× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,850.0 | 1,530.0 | 11.67× faster |
| squared length | 3 elements | 810.2 | 68.7 | 11.79× faster |
| mean | 3 elements | 2,736.0 | 228.0 | 12.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,490.0 | 290.0 | 12.03× faster |
| 3D vector squared length | pre-existing rows | 902.6 | 75.0 | 12.03× faster |
| 2D vector squared length | pre-existing rows | 895.3 | 73.7 | 12.15× faster |
| nansum | 3 elements, finite/NaN | 4,329.5 | 354.0 | 12.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.0 | 230.0 | 12.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,460.0 | 280.0 | 12.36× faster |
| linspace: endpoint=False | 8 samples | 4,705.0 | 380.0 | 12.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,350.0 | 1,400.0 | 12.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,300.0 | 1,300.0 | 12.54× faster |
| linspace: retstep=True | 8 samples | 5,245.0 | 415.0 | 12.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 1,400.0 | 12.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,800.0 | 1,400.0 | 12.71× faster |
| unique: axis=0, return counts | 512 × 2 | 261,680.0 | 20,405.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,850.0 | 1,300.0 | 12.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,600.0 | 1,200.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,600.0 | 1,200.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,000.0 | 1,300.0 | 13.08× faster |
| unravel index | 1,024 elements | 14,113.0 | 1,056.5 | 13.36× faster |
| tile | 3 elements | 3,022.0 | 219.5 | 13.77× faster |
| 3D vector distance | pre-existing rows | 2,087.1 | 149.2 | 13.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 3D vector length (norm) | pre-existing rows | 1,428.5 | 100.4 | 14.23× faster |
| 2D vector length (norm) | pre-existing rows | 1,411.6 | 98.8 | 14.29× faster |
| linalg.norm | 3 elements | 1,357.9 | 94.4 | 14.38× faster |
| unique: axis=0, return index | 512 × 2 | 287,910.0 | 19,815.0 | 14.53× faster |
| distance | 3 elements | 2,011.2 | 137.8 | 14.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,700.0 | 1,100.0 | 15.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,070.0 | 200.0 | 15.35× faster |
| squared distance | 3 elements | 1,322.8 | 86.1 | 15.36× faster |
| 2D vector normalization | pre-existing rows | 2,421.5 | 156.9 | 15.43× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 313,245.0 | 20,210.0 | 15.50× faster |
| argwhere | 3 elements | 2,324.9 | 149.6 | 15.54× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,260.0 | 1,040.0 | 15.63× faster |
| roll | 1,024 elements | 7,888.0 | 502.0 | 15.71× faster |
| 3D vector squared distance | pre-existing rows | 1,495.2 | 92.5 | 16.16× faster |
| Output reuse: mean | 8 × 3, float64 | 4,400.0 | 270.0 | 16.30× faster |
| any | 1,024 elements | 4,009.5 | 244.0 | 16.43× faster |
| 2D vector squared distance | pre-existing rows | 1,485.4 | 89.5 | 16.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,730.0 | 220.0 | 16.95× faster |
| all | 3 elements | 2,596.3 | 151.2 | 17.17× faster |
| nanmax | 3 elements, finite/NaN | 3,195.5 | 184.0 | 17.37× faster |
| determinant | 3 × 3 | 3,075.0 | 176.6 | 17.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,950.0 | 800.0 | 17.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,700.0 | 900.0 | 17.44× faster |
| roll | 3 elements | 7,788.5 | 442.5 | 17.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,850.0 | 900.0 | 17.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 300.0 | 17.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,250.0 | 800.0 | 17.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 27,950.0 | 1,550.0 | 18.03× faster |
| Output reuse: var | 8 × 3, float64 | 11,130.0 | 615.0 | 18.10× faster |
| normalize | 3 elements | 2,240.2 | 123.7 | 18.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,300.0 | 900.0 | 18.11× faster |
| Output reuse: any | 512 × 3, float64 | 8,920.0 | 490.0 | 18.20× faster |
| nanmin | 3 elements, finite/NaN | 3,152.0 | 171.0 | 18.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,650.0 | 900.0 | 18.50× faster |
| random.randint | 3 elements | 5,222.0 | 278.0 | 18.78× faster |
| Output reuse: std | 8 × 3, float64 | 11,430.0 | 590.0 | 19.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,480.0 | 230.0 | 19.48× faster |
| linalg.det | 3 × 3 | 3,478.3 | 170.8 | 20.36× faster |
| unique: return counts | 8 elements | 11,090.0 | 540.0 | 20.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,620.0 | 270.0 | 20.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,900.0 | 800.0 | 21.12× faster |
| 3D vector normalization | pre-existing rows | 2,919.8 | 136.7 | 21.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 700.0 | 21.43× faster |
| Arguments: unique equal nan | 8 elements | 10,615.0 | 490.0 | 21.66× faster |
| linspace | 3 elements | 5,463.5 | 252.1 | 21.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,300.0 | 700.0 | 21.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,400.0 | 700.0 | 22.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,045.0 | 900.0 | 22.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,850.0 | 600.0 | 23.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,050.0 | 600.0 | 23.42× faster |
| Arguments: var correction | 8 × 3, float64 | 11,385.0 | 480.0 | 23.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,800.0 | 700.0 | 24.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,550.0 | 600.0 | 24.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,000.0 | 700.0 | 24.29× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,210.0 | 455.0 | 24.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 500.0 | 24.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,350.0 | 450.0 | 25.22× faster |
| Arguments: unique options | 8 elements | 19,745.0 | 780.0 | 25.31× faster |
| Arguments: std correction | 8 × 3, float64 | 11,985.0 | 460.0 | 26.05× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,985.0 | 450.0 | 26.63× faster |
| Array protocol: contains | 3 int64 elements | 1,964.4 | 73.2 | 26.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,375.0 | 450.0 | 27.50× faster |
| unique | 3 elements | 8,000.0 | 270.8 | 29.54× faster |
| std | 3 elements | 11,588.5 | 331.0 | 35.01× faster |
| isclose | 3 elements | 16,041.0 | 449.0 | 35.73× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,060.0 | 1,070.0 | 41.18× faster |
| unique: axis=0, return index | 8 × 2 | 34,470.0 | 670.0 | 51.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 57,225.0 | 1,030.0 | 55.56× faster |
| unique: axis=0, return counts | 8 × 2 | 40,735.0 | 660.0 | 61.72× faster |
| allclose | 3 elements | 21,655.5 | 290.5 | 74.55× faster |
| 3D vector cross product | pre-existing rows | 19,134.0 | 154.7 | 123.68× faster |
| cross | 3 elements | 17,066.0 | 133.5 | 127.84× faster |
| Array protocol: repr | 3 int64 elements | 21,753.0 | 109.7 | 198.30× faster |
| coplanar | 4 points | 22,581.5 | 67.0 | 337.04× faster |
| coplanar | 1,024 points | 1,434,073.5 | 2,212.5 | 648.17× faster |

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
