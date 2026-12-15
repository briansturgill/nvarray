# nvarray common-path full benchmark (arm64, windows)

**2026-12-14 18:09 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1853/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.77× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| maximum **NumPy wins** | 1,024 elements | 498.8 | 2,047.1 | 4.10× slower |
| minimum **NumPy wins** | 1,024 elements | 528.4 | 2,041.7 | 3.86× slower |
| argmin **NumPy wins** | 1,024 elements | 1,201.5 | 4,037.0 | 3.36× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 1,520.0 | 3.23× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 480.0 | 1,485.0 | 3.09× slower |
| argmax **NumPy wins** | 1,024 elements | 1,203.0 | 3,582.5 | 2.98× slower |
| Array method: max **NumPy wins** | 1,024 elements | 494.4 | 1,468.2 | 2.97× slower |
| Array method: min **NumPy wins** | 1,024 elements | 522.6 | 1,447.7 | 2.77× slower |
| fmax **NumPy wins** | 1,024 elements | 532.5 | 1,370.5 | 2.57× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,300.0 | 2.53× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,300.0 | 2.53× slower |
| fmin.different **NumPy wins** | 1,024 elements | 502.5 | 1,218.5 | 2.42× slower |
| trunc **NumPy wins** | 1,024 elements | 447.5 | 1,067.0 | 2.38× slower |
| rint **NumPy wins** | 1,024 elements | 443.0 | 1,043.5 | 2.36× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 450.0 | 1,030.0 | 2.29× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,500.0 | 2.27× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 460.0 | 1,030.0 | 2.24× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,850.0 | 2.15× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,740.0 | 2.12× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 460.0 | 975.0 | 2.12× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,300.0 | 2.09× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,660.0 | 2.05× slower |
| fmin **NumPy wins** | 1,024 elements | 533.5 | 1,084.0 | 2.03× slower |
| right shift **NumPy wins** | 1,024 elements | 532.9 | 1,060.4 | 1.99× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,920.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 700.0 | 1,330.0 | 1.90× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 553.1 | 1,050.1 | 1.90× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 820.0 | 1,525.0 | 1.86× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,200.0 | 2,200.0 | 1.83× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 820.0 | 1,500.0 | 1.83× slower |
| isnan **NumPy wins** | 1,024 elements | 432.0 | 760.0 | 1.76× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,050.0 | 1,830.0 | 1.74× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 700.0 | 1,220.0 | 1.74× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 4,500.0 | 1.73× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 4,500.0 | 1.73× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,458.0 | 16,353.0 | 1.73× slower |
| ptp **NumPy wins** | 1,024 elements | 1,573.5 | 2,720.5 | 1.73× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 420.0 | 720.0 | 1.71× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,847.0 | 6,432.0 | 1.67× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 4,500.0 | 1.67× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 4,500.0 | 1.67× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,280.0 | 1.66× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,100.0 | 1.62× slower |
| isfinite **NumPy wins** | 1,024 elements | 432.5 | 694.0 | 1.60× slower |
| isinf **NumPy wins** | 1,024 elements | 434.0 | 693.0 | 1.60× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 4,500.0 | 1.55× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,473.5 | 2,241.9 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 4,500.0 | 1.50× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 4,500.0 | 1.50× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 4,500.0 | 1.50× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,500.0 | 1.50× slower |
| copysign **NumPy wins** | 1,024 elements | 722.5 | 1,083.5 | 1.50× slower |
| left shift **NumPy wins** | 1,024 elements | 542.1 | 781.2 | 1.44× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 480.0 | 690.0 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 975.9 | 1,402.5 | 1.44× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 532.2 | 763.7 | 1.43× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 880.0 | 1,250.0 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,646.5 | 6,487.5 | 1.40× slower |
| amax **NumPy wins** | 1,024 elements | 992.7 | 1,380.4 | 1.39× slower |
| amin **NumPy wins** | 1,024 elements | 985.7 | 1,356.3 | 1.38× slower |
| divmod **NumPy wins** | 1,024 elements | 8,311.2 | 11,257.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,928.3 | 10,664.0 | 1.35× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,669.6 | 2,240.6 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,082.8 | 1,446.5 | 1.34× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 3,600.0 | 1.33× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 3,600.0 | 1.33× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 3,700.0 | 1.32× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,402.4 | 1,842.3 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,405.8 | 1,841.4 | 1.31× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,700.0 | 1.31× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,231.0 | 10,670.0 | 1.30× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 820.0 | 1,060.0 | 1.29× slower |
| divide **NumPy wins** | 1,024 elements | 529.2 | 682.9 | 1.29× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 3,600.0 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,550.0 | 18,650.0 | 1.28× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,500.9 | 1,923.1 | 1.28× slower |
| true divide **NumPy wins** | 1,024 elements | 533.5 | 682.3 | 1.28× slower |
| sign **NumPy wins** | 1,024 elements | 1,009.5 | 1,280.6 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,900.0 | 18,600.0 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,100.0 | 18,500.0 | 1.23× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,418.7 | 1,738.0 | 1.23× slower |
| round **NumPy wins** | 1,024 elements | 864.4 | 1,057.7 | 1.22× slower |
| signbit **NumPy wins** | 1,024 elements | 407.5 | 497.0 | 1.22× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 710.0 | 860.0 | 1.21× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 710.0 | 860.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,500.0 | 18,550.0 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,200.0 | 2,630.0 | 1.20× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 720.0 | 860.0 | 1.19× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 2,034.8 | 2,429.7 | 1.19× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,810.0 | 15,280.0 | 1.19× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 14,040.0 | 16,690.0 | 1.19× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,290.0 | 2,720.0 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 875.5 | 1,038.0 | 1.19× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,462.8 | 1,724.7 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| logical not **NumPy wins** | 1,024 elements | 732.9 | 860.4 | 1.17× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,932.5 | 13,919.5 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 3,700.0 | 1.16× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,500.0 | 1.15× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 2,040.0 | 2,344.6 | 1.15× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 3,650.0 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 3,600.0 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 3,700.0 | 1.12× slower |
| bitwise or **NumPy wins** | 1,024 elements | 501.0 | 556.2 | 1.11× slower |
| bitwise and **NumPy wins** | 1,024 elements | 501.4 | 555.1 | 1.11× slower |
| sqrt **NumPy wins** | 1,024 elements | 672.1 | 743.8 | 1.11× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 504.7 | 555.4 | 1.10× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,000.0 | 10,750.0 | 1.07× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 451.1 | 480.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 83.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,600.0 | 15,500.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,600.0 | 15,500.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 15,600.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 15,600.0 | 1.06× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 441.6 | 468.5 | 1.06× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,215.0 | 14,010.0 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,700.0 | 10,200.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,700.0 | 10,200.0 | 1.05× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 497.6 | 520.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.0 | 81.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 79.0 | 82.5 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 451.2 | 470.2 | 1.04× slower |
| invert **NumPy wins** | 1,024 elements | 458.6 | 477.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 81.5 | 1.04× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 504.7 | 516.7 | 1.02× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 442.2 | 451.5 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 449.7 | 459.0 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 457.9 | 467.1 | 1.02× slower |
| bitwise not **NumPy wins** | 1,024 elements | 461.4 | 470.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 5,500.0 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,082.7 | 1,094.1 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,250.0 | 15,400.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,250.0 | 15,400.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 449.9 | 453.8 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,300.0 | 15,400.0 | 1.01× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 5,500.0 | same speed |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,300.0 | 15,300.0 | same speed |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 9,700.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 2,200.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 1,640.0 | same speed |
| round.decimals | 1,024 elements | 2,124.5 | 2,118.0 | 1.00× faster |
| integer absolute | 1,024 elements, int64 | 436.0 | 432.7 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 54.1 | 53.3 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 10,500.0 | 1.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 463.4 | 455.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 196.1 | 192.6 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 54.4 | 53.4 | 1.02× faster |
| Array method: tolist | 3 elements | 97.9 | 95.8 | 1.02× faster |
| integer operator.negative | 1,024 elements, int64 | 453.8 | 442.9 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,400.0 | 10,100.0 | 1.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,482.0 | 13,071.0 | 1.03× faster |
| integer operator.invert | 1,024 elements, int64 | 477.4 | 461.3 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 473.7 | 456.8 | 1.04× faster |
| operator.xor | 1,024 elements | 539.5 | 517.4 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 105.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 79.7 | 75.9 | 1.05× faster |
| integer operator.equal | 1,024 elements, int64 | 492.0 | 464.9 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 499.3 | 468.5 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,250.0 | 9,600.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 219.4 | 205.3 | 1.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 3,900.0 | 1.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,340.0 | 2,170.0 | 1.08× faster |
| integer abs | 1,024 elements, int64 | 445.9 | 411.4 | 1.08× faster |
| integer operator.less | 1,024 elements, int64 | 484.9 | 445.7 | 1.09× faster |
| sqrt out | 512 elements | 490.0 | 450.0 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 482.3 | 441.5 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| around.decimals | 1,024 elements | 2,347.5 | 2,132.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 4,900.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 4,900.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 4,800.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 110.5 | 100.0 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 4,820.0 | 4,360.0 | 1.11× faster |
| Array method: transpose | 1,024 elements | 171.0 | 154.5 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,100.0 | 3,700.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,100.0 | 3,700.0 | 1.11× faster |
| Array method: transpose | 3 elements | 169.0 | 152.5 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,617.0 | 50,880.0 | 1.11× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.2 | 441.2 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,050.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,800.0 | 1.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,200.0 | 3,700.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 52,815.0 | 46,375.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 136.0 | 1.14× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,125.0 | 2,725.0 | 1.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 3,300.0 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,800.0 | 5,900.0 | 1.15× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 1,210.0 | 1.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 2,500.0 | 1.16× faster |
| integer operator.absolute | 1,024 elements, int64 | 475.2 | 408.8 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 3,850.0 | 1.17× faster |
| power | 1,024 elements | 7,217.5 | 6,110.4 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 7,100.0 | 6,000.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 12,377.0 | 10,372.0 | 1.19× faster |
| Arguments: fromiter count | 512 Python integers | 6,780.0 | 5,670.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,275.0 | 2,730.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,505.0 | 3,750.0 | 1.20× faster |
| pow | 1,024 elements | 6,970.7 | 5,798.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 4,400.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 4,400.0 | 1.20× faster |
| hypot | 1,024 elements | 3,203.9 | 2,658.2 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 3,400.0 | 1.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,700.0 | 2,230.0 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 210.0 | 1.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 7,550.0 | 1.24× faster |
| count nonzero | 1,024 elements | 583.0 | 467.5 | 1.25× faster |
| fromiter | 1,024 elements | 13,078.5 | 10,476.5 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 1,600.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,585.0 | 21,220.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,590.0 | 21,220.0 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 710.0 | 1.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 1,080.0 | 1.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,410.0 | 3,500.0 | 1.26× faster |
| Array method: ravel | 3 elements | 95.8 | 76.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 4,200.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 95.8 | 75.7 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,262.5 | 41,296.5 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,706.0 | 1,344.0 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,665.0 | 1,310.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 4,200.0 | 1.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,200.0 | 9,550.0 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 6,700.0 | 1.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,290.0 | 21,170.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,360.0 | 21,190.0 | 1.29× faster |
| subtract | 3 elements | 257.4 | 199.2 | 1.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 3,400.0 | 1.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,450.0 | 7,300.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,155.0 | 4,750.0 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,180.0 | 4,760.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 143.5 | 110.5 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 500.0 | 1.30× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 2,000.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 130.0 | 100.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 130.0 | 100.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| exp | 1,024 elements | 2,431.0 | 1,867.5 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,650.0 | 7,400.0 | 1.30× faster |
| log | 1,024 elements | 3,141.0 | 2,407.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 1,600.0 | 1.31× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 9,050.0 | 1.31× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 7,300.0 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 2,200.0 | 1.32× faster |
| clip | 1,024 elements | 2,058.5 | 1,561.5 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,100.0 | 21,250.0 | 1.32× faster |
| multiply | 3 elements | 262.5 | 198.5 | 1.32× faster |
| float64 | scalar 1,024 | 104.5 | 79.0 | 1.32× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 370.0 | 1.32× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,190.0 | 21,240.0 | 1.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,900.0 | 6,700.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,300.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 240.0 | 1.33× faster |
| bincount | 1,024 elements | 1,558.5 | 1,164.5 | 1.34× faster |
| tan | 1,024 elements | 3,926.0 | 2,929.2 | 1.34× faster |
| Array method: reshape | 3 elements | 137.1 | 102.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,432.3 | 1,063.3 | 1.35× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,620.0 | 21,190.0 | 1.35× faster |
| frombuffer.writable | 3 elements | 171.0 | 126.5 | 1.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,670.0 | 21,200.0 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,620.0 | 12,220.0 | 1.36× faster |
| Output reuse: sin | 512 × 3, float64 | 4,780.0 | 3,510.0 | 1.36× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,050.0 | 770.0 | 1.36× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 440.0 | 1.36× faster |
| add | 3 elements | 268.7 | 196.8 | 1.37× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,900.0 | 7,250.0 | 1.37× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 9,300.0 | 1.37× faster |
| pow | 3 elements | 280.0 | 204.9 | 1.37× faster |
| power | 3 elements | 278.6 | 203.7 | 1.37× faster |
| frombuffer.writable | 1,024 elements | 173.0 | 126.0 | 1.37× faster |
| mod | 3 elements | 272.5 | 198.3 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,750.0 | 10,000.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| isneginf | 1,024 elements | 1,269.0 | 921.5 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| log2 | 1,024 elements | 3,127.0 | 2,263.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 10,200.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 9,100.0 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,000.0 | 6,500.0 | 1.38× faster |
| remainder | 3 elements | 273.2 | 197.2 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,800.0 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 48,995.5 | 35,241.5 | 1.39× faster |
| zeros | 1,024 elements | 233.1 | 166.7 | 1.40× faster |
| nvarray | 3 elements | 119.9 | 85.7 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,715.0 | 11,940.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 10,000.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 9,700.0 | 1.40× faster |
| mod | 1,024 elements | 7,528.2 | 5,367.3 | 1.40× faster |
| cos | 1,024 elements | 3,017.2 | 2,144.9 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,550.0 | 1,100.0 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| zeros | 3 elements | 119.8 | 85.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 524.4 | 371.7 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 10,400.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,065.0 | 750.0 | 1.42× faster |
| Arguments: fromiter count | 8 Python integers | 505.0 | 355.0 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 999.9 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 16,550.0 | 11,555.0 | 1.43× faster |
| Output reuse: log | 512 × 3, float64 | 4,770.0 | 3,330.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 9,400.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,300.0 | 1,600.0 | 1.44× faster |
| frombuffer | 3 elements | 179.0 | 124.5 | 1.44× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 7,890.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 625.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,800.0 | 1.44× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 3,280.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 9,400.0 | 1.45× faster |
| floor divide | 3 elements | 291.1 | 201.0 | 1.45× faster |
| frombuffer | 1,024 elements | 179.0 | 123.5 | 1.45× faster |
| empty | 3 elements | 119.5 | 82.2 | 1.45× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 550.0 | 1.45× faster |
| 3D vector addition | pre-existing rows | 262.9 | 180.7 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 14,000.0 | 9,600.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 2,400.0 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 546.7 | 374.4 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 14,200.0 | 9,700.0 | 1.46× faster |
| nvarray | 1,024 elements | 232.5 | 158.8 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D vector addition | pre-existing rows | 261.7 | 177.9 | 1.47× faster |
| remainder | 1,024 elements | 7,548.5 | 5,123.0 | 1.47× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,700.0 | 5,900.0 | 1.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,730.0 | 3,190.0 | 1.48× faster |
| iterable | 3 elements | 115.0 | 77.5 | 1.48× faster |
| 3D vector component-wise multiplication | pre-existing rows | 259.0 | 174.5 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,376.6 | 1,600.9 | 1.48× faster |
| array | 3 elements | 221.3 | 148.6 | 1.49× faster |
| iterable | 1,024 elements | 116.0 | 77.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 160.0 | 1.50× faster |
| 2D vector component-wise multiplication | pre-existing rows | 258.1 | 171.9 | 1.50× faster |
| concatenate | 3 elements | 415.0 | 275.0 | 1.51× faster |
| random.seed | seed value | 1,439.0 | 953.0 | 1.51× faster |
| square | 3 elements | 247.0 | 163.5 | 1.51× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,850.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,850.0 | 1.51× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 263.7 | 173.5 | 1.52× faster |
| divide | 3 elements | 259.4 | 170.3 | 1.52× faster |
| interp | 1,024 elements | 4,813.5 | 3,156.5 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 590.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,900.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,700.0 | 1.53× faster |
| trunc | 3 elements | 250.0 | 163.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,510.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,450.0 | 1,600.0 | 1.53× faster |
| floor | 1,024 elements | 459.7 | 299.7 | 1.53× faster |
| prod | 1,024 elements | 2,156.5 | 1,405.0 | 1.53× faster |
| true divide | 3 elements | 265.0 | 172.6 | 1.54× faster |
| 2D vector subtraction | pre-existing rows | 263.3 | 171.4 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,750.0 | 8,950.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| ceil | 1,024 elements | 449.4 | 292.1 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 1,650.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 8,800.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 210.0 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,350.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| copysign | 3 elements | 271.5 | 174.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 8,900.0 | 1.56× faster |
| Output reuse: exp | 512 × 3, float64 | 3,405.0 | 2,180.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,600.0 | 1.56× faster |
| arctan | 1,024 elements | 3,608.5 | 2,306.5 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.0 | 300.0 | 1.57× faster |
| fromiter | 3 elements | 383.0 | 244.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,940.0 | 2,510.0 | 1.57× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| equal | 1,024 elements | 633.3 | 402.3 | 1.57× faster |
| greater | 1,024 elements | 639.5 | 405.9 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,300.0 | 1.58× faster |
| ndim | 3 elements | 156.0 | 99.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,000.0 | 9,500.0 | 1.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,090.0 | 690.0 | 1.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 670.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,850.0 | 1,800.0 | 1.58× faster |
| fabs | 3 elements | 255.0 | 161.0 | 1.58× faster |
| sin | 1,024 elements | 4,353.1 | 2,745.3 | 1.59× faster |
| less equal | 1,024 elements | 633.4 | 398.5 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 27,301.5 | 17,144.5 | 1.59× faster |
| ndim | 1,024 elements | 156.5 | 98.0 | 1.60× faster |
| not equal | 1,024 elements | 602.9 | 377.3 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| greater equal | 1,024 elements | 636.4 | 396.9 | 1.60× faster |
| less | 1,024 elements | 635.2 | 395.7 | 1.61× faster |
| Output reuse: cos | 8 × 3, float64 | 305.0 | 190.0 | 1.61× faster |
| subtract | 1,024 elements | 516.1 | 321.2 | 1.61× faster |
| negative | 1,024 elements | 447.0 | 277.8 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,800.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| vecdot | 1,024 elements | 885.5 | 549.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,112.2 | 2,539.6 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,350.0 | 1,450.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 715.0 | 440.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 295.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,350.0 | 8,200.0 | 1.63× faster |
| absolute | 1,024 elements | 452.7 | 277.7 | 1.63× faster |
| integer floor divide | 3 elements, int64 | 249.7 | 153.1 | 1.63× faster |
| empty | 1,024 elements | 146.3 | 89.6 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| abs | 1,024 elements | 454.8 | 277.7 | 1.64× faster |
| where(condition): 1d | 8 elements | 295.0 | 180.0 | 1.64× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,610.0 | 2,810.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 8,100.0 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| squeeze | 1 × 3 | 255.0 | 155.0 | 1.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 255.8 | 155.2 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,700.0 | 8,300.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 6,300.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 2,300.0 | 1.65× faster |
| diagonal | 1 × 3 | 452.0 | 273.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,900.0 | 8,400.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,450.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 3,500.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 3,500.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 999.9 | 600.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| var | 1,024 elements | 5,604.5 | 3,362.5 | 1.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,275.0 | 18,745.0 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,950.0 | 1,165.0 | 1.67× faster |
| add | 1,024 elements | 518.7 | 309.7 | 1.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,810.0 | 1,080.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,900.0 | 6,500.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 6,250.0 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| var | 3 elements | 4,699.0 | 2,786.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,900.0 | 6,450.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,750.0 | 3,400.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,750.0 | 3,400.0 | 1.69× faster |
| Array method: copy | 3 elements | 160.7 | 95.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 260.0 | 1.69× faster |
| fmax | 3 elements | 286.0 | 169.0 | 1.69× faster |
| fmin.different | 3 elements | 255.0 | 150.5 | 1.69× faster |
| Array method: flatten | 3 elements | 171.4 | 101.1 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,250.0 | 2,500.0 | 1.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,960.0 | 18,780.0 | 1.70× faster |
| flip | 3 elements | 342.5 | 201.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,800.0 | 3,400.0 | 1.71× faster |
| expm1 | 1,024 elements | 3,136.5 | 1,836.5 | 1.71× faster |
| integer power | 3 elements, int64 | 247.5 | 144.9 | 1.71× faster |
| empty like | 3 elements | 209.5 | 122.5 | 1.71× faster |
| log1p | 1,024 elements | 4,871.0 | 2,846.5 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,600.0 | 1.72× faster |
| multiply | 1,024 elements | 517.7 | 301.1 | 1.72× faster |
| diagonal | 32 × 32 | 472.5 | 274.5 | 1.72× faster |
| arange | 1,024 elements | 457.3 | 265.3 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 260.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,300.0 | 1.73× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,470.0 | 3,150.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,460.0 | 840.0 | 1.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,360.0 | 780.0 | 1.74× faster |
| ones | 1,024 elements | 730.7 | 418.8 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,065.0 | 610.0 | 1.75× faster |
| rad2deg | 3 elements | 237.4 | 135.8 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 6,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 315.0 | 180.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 245.0 | 140.0 | 1.75× faster |
| log | 3 elements | 257.5 | 147.0 | 1.75× faster |
| logical or | 3 elements | 258.7 | 147.5 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,790.0 | 3,300.0 | 1.75× faster |
| Array method: astype | 3 elements | 201.1 | 114.5 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,650.0 | 1.76× faster |
| atleast 1d | 3 elements | 232.0 | 132.0 | 1.76× faster |
| integer equal | 3 elements, int64 | 248.4 | 141.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,350.0 | 7,000.0 | 1.76× faster |
| exp | 3 elements | 269.5 | 152.5 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,400.0 | 7,000.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,750.0 | 1.77× faster |
| atleast 1d | 1,024 elements | 233.0 | 131.5 | 1.77× faster |
| arctan | 3 elements | 261.5 | 147.5 | 1.77× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,510.0 | 3,670.0 | 1.77× faster |
| sinh | 3 elements | 265.5 | 149.5 | 1.78× faster |
| rint | 3 elements | 251.5 | 141.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 450.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 540.0 | 1.78× faster |
| flip | 1,024 elements | 357.5 | 201.0 | 1.78× faster |
| isposinf | 1,024 elements | 1,641.5 | 922.0 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| operator.divmod | 3 elements | 568.7 | 319.3 | 1.78× faster |
| degrees | 3 elements | 245.8 | 138.0 | 1.78× faster |
| integer not equal | 3 elements, int64 | 261.4 | 146.7 | 1.78× faster |
| arcsin | 1,024 elements | 4,233.0 | 2,374.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,850.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 6,100.0 | 1.79× faster |
| Array method: copy | 1,024 elements | 339.0 | 189.7 | 1.79× faster |
| Output reuse: remainder | 512 × 3, float64 | 13,170.0 | 7,360.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 6,700.0 | 1.79× faster |
| integer less equal | 3 elements, int64 | 250.7 | 139.8 | 1.79× faster |
| deg2rad | 3 elements | 244.8 | 136.5 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 6,300.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,400.0 | 6,350.0 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 395.0 | 220.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 259.7 | 144.6 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,900.0 | 1.80× faster |
| logical xor | 3 elements | 262.4 | 145.9 | 1.80× faster |
| size | 3 elements | 183.5 | 102.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| integer greater equal | 3 elements, int64 | 250.0 | 138.8 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,100.0 | 1.80× faster |
| size | 1,024 elements | 184.0 | 102.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| radians | 3 elements | 240.4 | 133.1 | 1.81× faster |
| square | 1,024 elements | 445.5 | 246.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,365.0 | 4,610.0 | 1.81× faster |
| less equal | 3 elements | 269.2 | 148.2 | 1.82× faster |
| log10 | 1,024 elements | 4,720.0 | 2,597.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,500.0 | 7,950.0 | 1.82× faster |
| integer greater | 3 elements, int64 | 268.7 | 147.3 | 1.82× faster |
| arcsin | 3 elements | 263.0 | 144.0 | 1.83× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,440.0 | 4,070.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 805.0 | 440.0 | 1.83× faster |
| integer remainder | 3 elements, int64 | 248.1 | 135.5 | 1.83× faster |
| expm1 | 3 elements | 283.0 | 154.5 | 1.83× faster |
| bitwise or | 3 elements | 262.8 | 143.4 | 1.83× faster |
| integer mod | 3 elements, int64 | 260.3 | 142.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| log2 | 3 elements | 265.0 | 144.5 | 1.83× faster |
| equal | 3 elements | 272.8 | 148.7 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 2,095.6 | 1,139.2 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| bitwise and | 3 elements | 262.3 | 142.3 | 1.84× faster |
| less | 3 elements | 269.6 | 146.2 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,465.0 | 8,920.0 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| integer multiply | 3 elements, int64 | 248.3 | 134.2 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 3,400.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| sqrt out | 8 elements | 260.0 | 140.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 210.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| greater | 3 elements | 273.4 | 147.1 | 1.86× faster |
| full | 1,024 elements | 675.0 | 363.0 | 1.86× faster |
| bincount | 3 elements | 270.0 | 145.0 | 1.86× faster |
| not equal | 3 elements | 259.7 | 139.4 | 1.86× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 370.0 | 1.86× faster |
| right shift | 3 elements | 265.0 | 142.1 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,085.0 | 9,670.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 1,950.0 | 1.87× faster |
| greater equal | 3 elements | 275.1 | 146.8 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| bitwise xor | 3 elements | 266.9 | 142.1 | 1.88× faster |
| integer add | 3 elements, int64 | 248.5 | 132.2 | 1.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.0 | 250.0 | 1.88× faster |
| log1p | 3 elements | 270.0 | 143.5 | 1.88× faster |
| 3D vector component-wise division | pre-existing rows | 268.5 | 142.7 | 1.88× faster |
| left shift | 3 elements | 268.5 | 142.7 | 1.88× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,760.0 | 934.0 | 1.88× faster |
| integer less | 3 elements, int64 | 262.6 | 139.2 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 450.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,735.0 | 4,095.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 850.0 | 450.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| log10 | 3 elements | 270.5 | 143.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| integer add | 1,024 elements, int64 | 479.9 | 253.1 | 1.90× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 500.0 | 1.90× faster |
| empty like | 1,024 elements | 232.0 | 122.0 | 1.90× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 35,775.0 | 18,755.0 | 1.91× faster |
| arcsinh | 3 elements | 276.5 | 144.5 | 1.91× faster |
| integer subtract | 3 elements, int64 | 251.4 | 131.3 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| arange | 3 elements | 266.8 | 139.2 | 1.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 35,995.0 | 18,760.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| isscalar | 1,024 elements | 436.0 | 226.5 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| sin out | 8 elements | 300.0 | 155.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| unique | 1,024 elements | 13,171.0 | 6,782.8 | 1.94× faster |
| isnan | 3 elements | 258.5 | 133.0 | 1.94× faster |
| isscalar | 3 elements | 436.0 | 224.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: amin | 512 × 3, float64 | 9,295.0 | 4,760.0 | 1.95× faster |
| logical and | 3 elements | 269.3 | 137.4 | 1.96× faster |
| arctan2 | 1,024 elements | 9,148.6 | 4,655.6 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 2,900.0 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| signbit | 3 elements | 255.0 | 129.5 | 1.97× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,615.0 | 820.0 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 492.6 | 249.9 | 1.97× faster |
| linspace: dtype=float64 | 512 samples | 3,490.0 | 1,770.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,322.3 | 669.1 | 1.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,550.0 | 8,350.0 | 1.98× faster |
| where | 1,024 elements | 1,114.3 | 562.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,750.0 | 2,900.0 | 1.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,500.0 | 8,300.0 | 1.99× faster |
| isfinite | 3 elements | 261.5 | 131.5 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,303.9 | 655.5 | 1.99× faster |
| array split | 1,024 elements | 3,931.5 | 1,968.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,600.0 | 8,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 340.0 | 170.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 499.9 | 2.00× faster |
| ceil | 3 elements | 246.8 | 123.1 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 8,200.0 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 8,000.0 | 2.01× faster |
| operator.floordiv | 3 elements | 277.6 | 137.8 | 2.01× faster |
| atleast 2d | 3 elements | 388.0 | 192.5 | 2.02× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 645.0 | 320.0 | 2.02× faster |
| concatenate | 1,024 elements | 942.0 | 466.5 | 2.02× faster |
| isinf | 3 elements | 275.0 | 136.0 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,250.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,200.0 | 8,000.0 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 243.0 | 120.0 | 2.02× faster |
| Array method: flatten | 1,024 elements | 365.2 | 180.0 | 2.03× faster |
| floor | 3 elements | 251.6 | 124.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 345.0 | 170.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 1,600.0 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,250.0 | 8,000.0 | 2.03× faster |
| integer operator.greater | 3 elements, int64 | 267.1 | 131.4 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,300.0 | 8,000.0 | 2.04× faster |
| integer operator.remainder | 3 elements, int64 | 261.9 | 128.5 | 2.04× faster |
| hypot | 3 elements | 265.9 | 130.3 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,376.0 | 1,653.9 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,330.0 | 650.0 | 2.05× faster |
| integer divmod | 3 elements, int64 | 586.0 | 286.1 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| copy | 3 elements | 314.5 | 153.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 5,000.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 394.5 | 191.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,950.0 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,300.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,919.5 | 930.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,200.0 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,670.0 | 1,775.0 | 2.07× faster |
| full like | 1,024 elements | 836.5 | 403.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| copy | 1,024 elements | 522.0 | 251.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,150.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,750.0 | 5,150.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,670.0 | 4,145.0 | 2.09× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 4,440.0 | 2.09× faster |
| result type | 1,024 elements | 146.5 | 70.0 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 258.1 | 123.2 | 2.09× faster |
| integer operator.less | 3 elements, int64 | 264.3 | 126.0 | 2.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 5,600.0 | 2.10× faster |
| operator.left shift | 3 elements | 266.1 | 126.6 | 2.10× faster |
| sin out | 512 elements | 2,880.0 | 1,370.0 | 2.10× faster |
| integer pow | 1,024 elements, int64 | 1,377.9 | 655.3 | 2.10× faster |
| integer operator.equal | 3 elements, int64 | 262.9 | 125.0 | 2.10× faster |
| integer operator.less equal | 3 elements, int64 | 262.6 | 124.8 | 2.10× faster |
| integer operator.not equal | 3 elements, int64 | 264.3 | 125.6 | 2.10× faster |
| operator.right shift | 3 elements | 264.9 | 125.8 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,360.0 | 1,120.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 185.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,800.0 | 1,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,800.0 | 1,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 980.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,690.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,800.0 | 5,100.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.4 | 124.8 | 2.12× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.8 | 236.8 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| sinh | 1,024 elements | 4,952.0 | 2,329.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 512.9 | 241.2 | 2.13× faster |
| arctan2 | 3 elements | 283.9 | 133.3 | 2.13× faster |
| integer multiply | 1,024 elements, int64 | 815.5 | 382.7 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,750.0 | 1,750.0 | 2.14× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,600.0 | 2.14× faster |
| minimum | 3 elements | 253.3 | 117.6 | 2.15× faster |
| ones like | 1,024 elements | 957.0 | 444.0 | 2.16× faster |
| operator.xor | 3 elements | 271.8 | 126.1 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.6 | 126.6 | 2.16× faster |
| normalize | 1,024 elements | 2,033.3 | 939.8 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| repeat | 1,024 elements | 1,882.0 | 867.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,150.0 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,040.0 | 1,395.0 | 2.18× faster |
| cos | 3 elements | 245.9 | 112.8 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| result type | 3 elements | 146.4 | 67.1 | 2.18× faster |
| tan | 3 elements | 244.7 | 111.9 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 800.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| round.decimals | 3 elements | 1,450.5 | 662.5 | 2.19× faster |
| integer positive | 3 elements, int64 | 235.9 | 107.5 | 2.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 205.0 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,230.0 | 560.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| shape | 3 elements | 174.0 | 79.0 | 2.20× faster |
| array split | 3 elements | 3,448.0 | 1,562.0 | 2.21× faster |
| integer operator.multiply | 3 elements, int64 | 260.1 | 117.8 | 2.21× faster |
| split | 1,024 elements | 4,368.0 | 1,977.5 | 2.21× faster |
| around.decimals | 3 elements | 1,482.5 | 669.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| integer positive | 1,024 elements, int64 | 434.0 | 195.4 | 2.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer operator.subtract | 3 elements, int64 | 261.8 | 117.7 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,100.0 | 2.23× faster |
| linalg.norm | 1,024 elements | 1,238.1 | 555.6 | 2.23× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,200.0 | 3,230.0 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 3,000.0 | 2.23× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 263.9 | 117.9 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 279.8 | 125.0 | 2.24× faster |
| shape | 1,024 elements | 177.0 | 79.0 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 793.4 | 353.1 | 2.25× faster |
| arccos | 3 elements | 249.5 | 110.9 | 2.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| sin | 3 elements | 251.3 | 111.6 | 2.25× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 234.1 | 103.4 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| invert | 3 elements | 243.9 | 107.3 | 2.27× faster |
| logical not | 3 elements | 244.6 | 107.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,760.0 | 4,720.0 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 236.3 | 103.5 | 2.28× faster |
| bitwise not | 3 elements | 245.1 | 107.3 | 2.28× faster |
| positive | 3 elements | 244.3 | 106.9 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| bitwise invert | 3 elements | 243.0 | 106.3 | 2.29× faster |
| maximum | 3 elements | 268.4 | 117.4 | 2.29× faster |
| bool | scalar 3 | 175.0 | 76.5 | 2.29× faster |
| bool | scalar 1,024 | 175.0 | 76.5 | 2.29× faster |
| 2D vector component-wise division | pre-existing rows | 321.0 | 140.1 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 6,750.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 232.0 | 100.9 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| Output reuse: sum | 512 × 3, float64 | 4,055.0 | 1,755.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,300.0 | 7,050.0 | 2.31× faster |
| Arguments: tobytes order | 512 × 3, float64 | 930.0 | 400.0 | 2.33× faster |
| array equiv | 1,024 elements | 1,492.0 | 640.5 | 2.33× faster |
| integer minimum | 3 elements, int64 | 251.2 | 107.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| sign | 3 elements | 252.2 | 108.0 | 2.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,380.0 | 590.0 | 2.34× faster |
| unravel index | 3 elements | 498.5 | 213.0 | 2.34× faster |
| integer abs | 3 elements, int64 | 236.3 | 100.9 | 2.34× faster |
| indices | 32 × 32 | 2,358.5 | 1,004.5 | 2.35× faster |
| array equal | 1,024 elements | 1,332.5 | 566.5 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,800.0 | 6,700.0 | 2.36× faster |
| linspace: retstep=True | 512 samples | 3,280.0 | 1,390.0 | 2.36× faster |
| transpose | 16 × 64 | 288.0 | 122.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,300.0 | 6,900.0 | 2.36× faster |
| integer maximum | 3 elements, int64 | 255.0 | 107.9 | 2.36× faster |
| transpose | 1 × 3 | 285.0 | 120.5 | 2.37× faster |
| Array method: all | 1,024 elements | 1,147.7 | 484.9 | 2.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,900.0 | 6,700.1 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 6,700.1 | 2.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,970.0 | 830.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,400.0 | 6,900.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,400.0 | 6,900.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,000.0 | 6,700.1 | 2.39× faster |
| count nonzero | 3 elements | 224.5 | 94.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,050.0 | 6,700.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| sqrt | 3 elements | 236.2 | 98.2 | 2.41× faster |
| split | 3 elements | 3,824.0 | 1,589.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 248.6 | 102.6 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 7,000.0 | 2.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,800.0 | 2.45× faster |
| arcsinh | 1,024 elements | 6,733.0 | 2,742.5 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 246.8 | 100.4 | 2.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,725.0 | 3,135.0 | 2.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,800.0 | 2.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,800.0 | 2.46× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 318.5 | 129.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| absolute | 3 elements | 250.3 | 101.2 | 2.47× faster |
| abs | 3 elements | 250.5 | 101.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,700.0 | 2.48× faster |
| linspace: dtype=bool | 512 samples | 4,000.0 | 1,610.0 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 98.8 | 2.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,750.0 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 245.0 | 98.3 | 2.49× faster |
| isclose | 1,024 elements | 10,746.5 | 4,306.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,650.0 | 660.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 260.0 | 2.50× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,540.0 | 3,010.0 | 2.50× faster |
| linspace: dtype=int64 | 512 samples | 4,310.0 | 1,720.0 | 2.51× faster |
| negative | 3 elements | 253.9 | 100.2 | 2.53× faster |
| take | 1,024 elements | 2,434.5 | 960.5 | 2.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,500.0 | 2.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,500.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: max | 3 elements | 376.7 | 147.8 | 2.55× faster |
| nonzero | 3 elements | 398.0 | 155.5 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 350.0 | 2.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| fliplr | 3 elements | 267.0 | 103.5 | 2.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,500.0 | 2.58× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 155.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| int64 | scalar 3 | 193.0 | 74.5 | 2.59× faster |
| intp | scalar 3 | 193.0 | 74.5 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,100.0 | 2.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 440.0 | 2.59× faster |
| arccos | 1,024 elements | 4,783.0 | 1,843.3 | 2.59× faster |
| fliplr | 1,024 elements | 272.5 | 105.0 | 2.60× faster |
| int64 | scalar 1,024 | 194.0 | 74.5 | 2.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 1,550.0 | 2.61× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,825.0 | 3,760.0 | 2.61× faster |
| intp | scalar 1,024 | 193.5 | 74.0 | 2.61× faster |
| Array protocol: iter | 1,024 int64 elements | 20,350.0 | 7,757.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 246.5 | 93.9 | 2.63× faster |
| integer operator.positive | 1,024 elements, int64 | 474.1 | 180.4 | 2.63× faster |
| column stack | 1,024 elements | 2,408.5 | 916.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: min | 3 elements | 391.6 | 147.8 | 2.65× faster |
| frombuffer.offset | 3 elements | 372.5 | 140.5 | 2.65× faster |
| divmod | 3 elements | 615.5 | 232.1 | 2.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,650.0 | 4,770.0 | 2.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,990.0 | 750.0 | 2.65× faster |
| reshape | 1,024 elements | 444.0 | 167.0 | 2.66× faster |
| frombuffer.offset | 1,024 elements | 378.0 | 142.0 | 2.66× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,835.5 | 7,826.6 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| array equiv | 3 elements | 1,055.0 | 394.5 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 252.0 | 94.2 | 2.68× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,710.0 | 635.0 | 2.69× faster |
| Output reuse: var | 512 × 3, float64 | 13,115.0 | 4,870.0 | 2.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,150.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,704.8 | 629.3 | 2.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.6 | 191.8 | 2.71× faster |
| array equal | 3 elements | 888.0 | 327.5 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 350.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 253.6 | 93.2 | 2.72× faster |
| 3D vector negation | pre-existing rows | 248.1 | 91.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,500.0 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.1 | 191.6 | 2.75× faster |
| diag | 32 elements | 978.0 | 356.0 | 2.75× faster |
| integer divide | 1,024 elements, int64 | 1,730.6 | 629.4 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,700.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,700.0 | 4,200.0 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,310.0 | 470.0 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,650.0 | 590.0 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.5 | 182.5 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,719.5 | 612.6 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,600.0 | 2.81× faster |
| Array method: prod | 3 elements | 474.5 | 169.0 | 2.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,350.0 | 2.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.5 | 194.4 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,100.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,952.5 | 692.5 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,260.0 | 5,055.0 | 2.82× faster |
| allclose | 1,024 elements | 11,923.0 | 4,218.0 | 2.83× faster |
| linspace: endpoint=False | 512 samples | 3,025.0 | 1,070.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 2,200.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| matmul | 1,024 elements | 930.3 | 325.4 | 2.86× faster |
| where(condition): 2d | 512 × 2 | 4,610.0 | 1,610.0 | 2.86× faster |
| reshape | 3 elements | 442.5 | 154.5 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 11,200.0 | 3,900.0 | 2.87× faster |
| diag | 3 elements | 750.0 | 261.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Array method: any | 3 elements | 735.0 | 255.5 | 2.88× faster |
| fmin | 3 elements | 490.5 | 170.5 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,600.0 | 1,250.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.3 | 192.0 | 2.88× faster |
| eye | 2 × 2 | 758.5 | 263.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 11,250.0 | 3,900.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 576.5 | 199.5 | 2.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.7 | 180.9 | 2.90× faster |
| column stack | 3 elements | 1,320.5 | 454.5 | 2.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.8 | 179.4 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,280.0 | 440.0 | 2.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.5 | 90.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D vector negation | pre-existing rows | 251.9 | 85.8 | 2.94× faster |
| Output reuse: std | 512 × 3, float64 | 13,865.0 | 4,720.0 | 2.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,500.0 | 2.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.4 | 185.1 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 529.7 | 179.9 | 2.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 572.3 | 194.3 | 2.95× faster |
| outer | 1,024 elements | 7,282.0 | 2,471.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,195.0 | 4,470.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,100.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,005.0 | 4,740.0 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 522.5 | 176.6 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| random.rand | 3 elements | 415.5 | 140.0 | 2.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 810.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 546.8 | 183.6 | 2.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.5 | 182.1 | 2.99× faster |
| Array method: sum | 1,024 elements | 617.3 | 206.4 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,560.0 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 477.6 | 158.5 | 3.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,475.0 | 820.0 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,270.0 | 1,410.0 | 3.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 551.6 | 182.1 | 3.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,640.0 | 540.0 | 3.04× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 790.0 | 3.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 439.3 | 144.6 | 3.04× faster |
| trace | 32 × 32 | 703.5 | 231.5 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.4 | 143.3 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,100.0 | 3.05× faster |
| squared distance | 1,024 elements | 1,463.5 | 479.6 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 750.0 | 245.0 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| diff | 1,024 elements | 1,564.5 | 509.0 | 3.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 452.4 | 146.9 | 3.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 552.9 | 179.2 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.1 | 144.7 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: searchsorted right | 8 elements | 680.0 | 220.0 | 3.09× faster |
| Array method: astype | 1,024 elements | 660.0 | 213.5 | 3.09× faster |
| Arguments: var correction | 512 × 3, float64 | 13,885.0 | 4,480.0 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 840.0 | 270.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| eye | 32 × 32 | 1,111.5 | 355.5 | 3.13× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 435.1 | 138.6 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 550.0 | 3.15× faster |
| operator.matmul | 1,024 elements | 962.0 | 305.5 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D vector subtraction | existing row, tuple as left operand | 461.8 | 146.4 | 3.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 461.2 | 145.6 | 3.17× faster |
| vstack | 3 elements | 1,372.0 | 433.0 | 3.17× faster |
| vstack | 1,024 elements | 2,028.0 | 640.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 460.3 | 145.2 | 3.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 463.3 | 146.1 | 3.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 630.0 | 3.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,480.0 | 780.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,625.0 | 510.0 | 3.19× faster |
| 3D vector addition | existing row, tuple as right operand | 462.2 | 145.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,775.0 | 4,320.0 | 3.19× faster |
| trace | 1 × 3 | 692.0 | 217.0 | 3.19× faster |
| 2D vector addition | existing row, tuple as right operand | 455.0 | 142.6 | 3.19× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,660.0 | 520.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 405.8 | 126.8 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,565.0 | 4,550.0 | 3.20× faster |
| matmul | 3 elements | 494.8 | 154.3 | 3.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,990.0 | 620.0 | 3.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,350.0 | 730.0 | 3.22× faster |
| 2D vector addition | existing row, tuple as left operand | 461.6 | 143.3 | 3.22× faster |
| 3D vector addition | indexed row, tuple as left operand | 583.5 | 180.9 | 3.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,550.0 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 429.9 | 132.3 | 3.25× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 390.0 | 3.26× faster |
| linalg.det | 32 × 32 | 6,402.4 | 1,965.9 | 3.26× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.4 | 139.1 | 3.26× faster |
| diff | 3 elements | 1,279.0 | 391.0 | 3.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector addition | existing row, tuple as left operand | 482.7 | 147.1 | 3.28× faster |
| moveaxis | 1 × 3 | 1,741.0 | 530.0 | 3.28× faster |
| Output reuse: mean | 512 × 3, float64 | 5,280.0 | 1,605.0 | 3.29× faster |
| broadcast arrays | 3 elements | 834.0 | 253.5 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 990.0 | 300.0 | 3.30× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 510.0 | 3.31× faster |
| take | 3 elements | 714.5 | 215.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 838.5 | 252.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,395.0 | 3.33× faster |
| determinant | 32 × 32 | 6,744.6 | 2,017.7 | 3.34× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,190.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,495.5 | 1,341.5 | 3.35× faster |
| Arguments: take clip | 512 × 3, float64 | 3,890.0 | 1,160.0 | 3.35× faster |
| distance | 1,024 elements | 1,834.1 | 546.5 | 3.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 457.3 | 136.1 | 3.36× faster |
| integer true divide | 3 elements, int64 | 536.2 | 159.5 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| Arguments: std correction | 512 × 3, float64 | 14,555.0 | 4,320.0 | 3.37× faster |
| integer divide | 3 elements, int64 | 566.0 | 167.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,000.0 | 590.0 | 3.39× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,085.0 | 2,090.0 | 3.39× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| moveaxis | 16 × 64 | 1,722.5 | 506.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: prod | 512 × 3, float64 | 3,875.0 | 1,130.0 | 3.43× faster |
| dot | 1,024 elements | 864.5 | 252.0 | 3.43× faster |
| Arguments: unique equal nan | 512 elements | 8,190.0 | 2,380.0 | 3.44× faster |
| ravel multi index | 3 elements | 618.0 | 179.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| inner | 1,024 elements | 960.0 | 278.0 | 3.45× faster |
| all | 1,024 elements | 1,592.6 | 459.9 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| rollaxis | 1 × 3 | 515.0 | 148.0 | 3.48× faster |
| nonzero | 1,024 elements | 2,957.5 | 847.5 | 3.49× faster |
| identity | 32 × 32 | 1,356.0 | 387.5 | 3.50× faster |
| positive | 1,024 elements | 684.9 | 195.7 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 300.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| rollaxis | 16 × 64 | 521.5 | 149.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,400.0 | 1,250.0 | 3.52× faster |
| stack | 1,024 elements | 1,960.1 | 556.7 | 3.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,850.0 | 520.0 | 3.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 5,900.0 | 3.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,530.0 | 710.0 | 3.56× faster |
| vecdot | 3 elements | 449.0 | 126.0 | 3.56× faster |
| integer operator.matmul | 3 elements, int64 | 483.6 | 134.9 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| flatnonzero | 3 elements | 767.0 | 213.0 | 3.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,300.0 | 5,900.0 | 3.61× faster |
| integer operator.true divide | 3 elements, int64 | 540.1 | 149.6 | 3.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,440.0 | 1,760.0 | 3.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,875.0 | 510.0 | 3.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 3,000.0 | 3.70× faster |
| operator.matmul | 3 elements | 471.0 | 127.0 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,640.0 | 980.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 935.0 | 250.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| identity | 2 × 2 | 1,062.5 | 282.0 | 3.77× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,470.0 | 1,185.0 | 3.77× faster |
| squared length | 1,024 elements | 869.4 | 230.2 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| full like | 3 elements | 630.5 | 166.5 | 3.79× faster |
| Output reuse: stack | 8 × 3, float64 | 1,745.0 | 460.0 | 3.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,000.0 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| degrees | 1,024 elements | 1,291.5 | 339.4 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,410.0 | 3.82× faster |
| flatnonzero | 1,024 elements | 3,524.0 | 923.0 | 3.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,900.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| rad2deg | 1,024 elements | 1,278.8 | 332.6 | 3.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,145.0 | 1,849.5 | 3.86× faster |
| cross | 1,024 × 3 | 17,373.0 | 4,492.2 | 3.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,445.5 | 1,148.0 | 3.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| full | 3 elements | 487.5 | 125.5 | 3.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 220.0 | 3.91× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,100.0 | 790.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| interp.unordered | 3 elements | 644.5 | 164.0 | 3.93× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,415.0 | 360.0 | 3.93× faster |
| interp.unordered | 1,024 elements | 41,715.0 | 10,612.5 | 3.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 220.0 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,155.0 | 290.0 | 3.98× faster |
| where | 3 elements | 514.6 | 128.7 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 399.9 | 4.00× faster |
| broadcast shapes | 1,024 elements | 819.0 | 204.5 | 4.00× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,820.0 | 1,450.0 | 4.01× faster |
| stack | 3 elements | 1,383.9 | 344.7 | 4.01× faster |
| unique: return index | 512 elements | 13,975.0 | 3,460.0 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,950.0 | 1,220.0 | 4.06× faster |
| Array protocol: repr | 1,024 int64 elements | 16,715.5 | 4,109.2 | 4.07× faster |
| Array method: mean | 1,024 elements | 1,581.0 | 388.5 | 4.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,670.0 | 410.0 | 4.07× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,695.0 | 660.0 | 4.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 470.0 | 4.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 555.0 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,340.0 | 570.0 | 4.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,330.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,205.0 | 290.0 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 450.0 | 4.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 540.0 | 4.16× faster |
| broadcast shapes | 3 elements | 855.5 | 204.5 | 4.18× faster |
| searchsorted | 3 elements | 602.5 | 144.0 | 4.18× faster |
| repeat | 3 elements | 582.5 | 139.0 | 4.19× faster |
| std | 1,024 elements | 5,923.5 | 1,407.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,260.0 | 1,010.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| ravel multi index | 1,024 elements | 3,674.5 | 865.0 | 4.25× faster |
| interp | 3 elements | 650.0 | 153.0 | 4.25× faster |
| broadcast to | 1,024 elements | 1,521.0 | 358.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,880.0 | 675.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 440.0 | 4.30× faster |
| Array method: all | 3 elements | 643.8 | 148.2 | 4.34× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| Array method: sum | 3 elements | 406.9 | 92.4 | 4.40× faster |
| ix  | 3 elements | 1,528.2 | 347.0 | 4.40× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,000.0 | 1,130.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| broadcast to | 3 elements | 1,621.0 | 366.0 | 4.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,213.4 | 273.6 | 4.43× faster |
| expand dims | 1,024 elements | 1,024.5 | 231.0 | 4.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 520.0 | 4.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 400.0 | 4.48× faster |
| expand dims | 3 elements | 1,031.0 | 229.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| ix  | 1,024 elements | 1,560.8 | 344.9 | 4.53× faster |
| hstack | 1,024 elements | 1,554.5 | 341.1 | 4.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,465.0 | 760.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,280.0 | 7,280.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.0 | 2,150.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 400.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,850.0 | 400.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,850.0 | 400.0 | 4.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,950.0 | 2,150.0 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,355.0 | 6,330.0 | 4.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 34,205.0 | 7,370.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,645.0 | 780.0 | 4.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,545.0 | 330.0 | 4.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| argmin | 3 elements | 680.0 | 144.0 | 4.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,565.0 | 330.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| Array method: any | 1,024 elements | 1,217.0 | 255.0 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,600.0 | 750.0 | 4.80× faster |
| inner | 3 elements | 516.0 | 107.5 | 4.80× faster |
| 2D vector cross product | pre-existing rows | 336.3 | 70.0 | 4.80× faster |
| fabs | 1,024 elements | 1,564.0 | 325.5 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,135.0 | 6,270.0 | 4.81× faster |
| argmax | 3 elements | 678.0 | 140.5 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| sum | 1,024 elements | 1,122.7 | 230.1 | 4.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,080.0 | 630.0 | 4.89× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 190.0 | 4.89× faster |
| argsort | 3 elements, non-monotonic | 764.5 | 153.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,410.0 | 480.0 | 5.02× faster |
| around | 3 elements | 680.0 | 134.5 | 5.06× faster |
| meshgrid | two 3-element vectors | 6,514.0 | 1,288.0 | 5.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 470.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 350.0 | 5.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,040.0 | 590.0 | 5.15× faster |
| argwhere | 1,024 elements | 3,974.1 | 769.6 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| zeros like | 1,024 elements | 884.2 | 170.8 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,390.0 | 5,440.0 | 5.22× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 150.0 | 5.27× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 180.0 | 5.28× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 180.0 | 5.28× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 180.0 | 5.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,800.0 | 5,450.0 | 5.28× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,770.0 | 5,435.0 | 5.29× faster |
| Array method: mean | 3 elements | 1,343.0 | 252.5 | 5.32× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,230.0 | 4,925.0 | 5.33× faster |
| array | 1,024 elements | 21,087.5 | 3,959.2 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,285.0 | 240.0 | 5.35× faster |
| Output reuse: amax | 8 × 3, float64 | 1,285.0 | 240.0 | 5.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,470.0 | 4,920.0 | 5.38× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,310.0 | 5,240.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 350.0 | 5.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place right shift | 3 elements | 550.0 | 100.0 | 5.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,965.0 | 4,880.0 | 5.53× faster |
| 3D vector dot product | pre-existing rows | 414.0 | 74.7 | 5.54× faster |
| 2D vector dot product | pre-existing rows | 410.1 | 73.4 | 5.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,335.0 | 4,890.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| deg2rad | 1,024 elements | 1,289.7 | 229.2 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 140.0 | 5.64× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 140.0 | 5.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| radians | 1,024 elements | 1,283.0 | 226.3 | 5.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,645.0 | 465.0 | 5.69× faster |
| round | 3 elements | 631.7 | 110.3 | 5.73× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 150.0 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,300.0 | 400.0 | 5.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,555.0 | 270.0 | 5.76× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,740.0 | 300.0 | 5.80× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,470.0 | 590.0 | 5.88× faster |
| dot | 3 elements | 418.1 | 71.0 | 5.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,900.0 | 1,000.0 | 5.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 160.0 | 5.94× faster |
| ones like | 3 elements | 756.5 | 126.5 | 5.98× faster |
| random.uniform | 3 elements | 1,094.5 | 182.5 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 915.0 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,200.0 | 3,640.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 180.0 | 6.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 185.0 | 6.27× faster |
| diagflat | 32 elements | 2,579.5 | 411.0 | 6.28× faster |
| ones | 3 elements | 568.8 | 90.2 | 6.31× faster |
| Arguments: unique options | 512 elements | 20,850.0 | 3,300.0 | 6.32× faster |
| unique: return index | 8 elements | 2,910.0 | 460.0 | 6.33× faster |
| cumsum | 3 elements | 866.0 | 136.5 | 6.34× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 190.0 | 6.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,885.0 | 290.0 | 6.50× faster |
| prod | 3 elements | 893.0 | 136.5 | 6.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,770.0 | 420.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| mean | 1,024 elements | 1,837.5 | 278.0 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| outer | 3 elements | 1,205.5 | 180.0 | 6.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 250.0 | 6.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| linspace: dtype=int64 | 8 samples | 3,380.0 | 495.0 | 6.83× faster |
| Arguments: interp period | 8 elements | 6,740.0 | 980.0 | 6.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,355.0 | 195.0 | 6.95× faster |
| tile | 1,024 elements | 2,193.5 | 314.5 | 6.97× faster |
| isneginf | 3 elements | 855.0 | 121.5 | 7.04× faster |
| interp.periodic | 3 elements | 5,973.5 | 846.0 | 7.06× faster |
| ptp | 3 elements | 1,349.5 | 189.5 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 434.9 | 60.9 | 7.14× faster |
| any | 3 elements | 1,162.5 | 162.0 | 7.18× faster |
| zeros like | 3 elements | 693.9 | 96.5 | 7.19× faster |
| hstack | 3 elements | 1,009.1 | 140.1 | 7.20× faster |
| 2D vector squared length | pre-existing rows | 442.4 | 59.8 | 7.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,190.0 | 160.0 | 7.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 13,170.0 | 1,770.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,330.0 | 1,790.0 | 7.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,270.0 | 25,140.0 | 7.45× faster |
| squared length | 3 elements | 456.6 | 61.1 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 13,145.0 | 1,750.0 | 7.51× faster |
| clip | 3 elements | 1,274.3 | 168.5 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 140.0 | 7.57× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 170.0 | 7.59× faster |
| linspace: dtype=float64 | 8 samples | 2,970.0 | 390.0 | 7.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 140.0 | 7.64× faster |
| indices | 2 × 2 | 1,542.5 | 201.0 | 7.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 130.0 | 7.92× faster |
| diagflat | 3 elements | 2,530.5 | 317.0 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| amin | 3 elements | 859.5 | 107.3 | 8.01× faster |
| cumprod | 3 elements | 838.6 | 104.4 | 8.03× faster |
| linspace: dtype=bool | 8 samples | 3,185.0 | 380.0 | 8.38× faster |
| sum | 3 elements | 895.2 | 104.8 | 8.54× faster |
| isposinf | 3 elements | 1,040.5 | 121.0 | 8.60× faster |
| amax | 3 elements | 912.6 | 106.0 | 8.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,380.0 | 160.0 | 8.62× faster |
| linspace: endpoint=False | 8 samples | 2,510.0 | 290.0 | 8.66× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 500.0 | 8.66× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| linspace: retstep=True | 8 samples | 2,740.0 | 305.0 | 8.98× faster |
| roll | 1,024 elements | 3,974.0 | 438.0 | 9.07× faster |
| 2D vector squared distance | pre-existing rows | 682.3 | 75.2 | 9.07× faster |
| 3D vector distance | pre-existing rows | 1,091.2 | 120.2 | 9.08× faster |
| 3D vector squared distance | pre-existing rows | 676.2 | 74.4 | 9.09× faster |
| linspace | 1,024 elements | 3,221.2 | 352.6 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| squared distance | 3 elements | 731.4 | 78.5 | 9.32× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 490.0 | 9.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,305.0 | 240.0 | 9.60× faster |
| distance | 3 elements | 1,104.4 | 114.8 | 9.62× faster |
| 2D vector distance | pre-existing rows | 1,093.3 | 112.9 | 9.68× faster |
| random.randint | 3 elements | 2,324.5 | 239.0 | 9.73× faster |
| nansum | 3 elements, finite/NaN | 2,269.5 | 233.0 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,350.0 | 850.0 | 9.82× faster |
| determinant | 3 × 3 | 1,411.9 | 143.1 | 9.87× faster |
| mean | 3 elements | 1,581.0 | 160.0 | 9.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.0 | 700.0 | 9.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 300.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| any | 1,024 elements | 1,631.0 | 162.0 | 10.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 180.0 | 10.17× faster |
| linalg.det | 3 × 3 | 1,448.5 | 142.1 | 10.19× faster |
| linalg.norm | 3 elements | 803.9 | 78.7 | 10.21× faster |
| all | 3 elements | 1,102.0 | 106.9 | 10.31× faster |
| 2D vector length (norm) | pre-existing rows | 832.9 | 80.5 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| 3D vector length (norm) | pre-existing rows | 840.9 | 80.1 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 700.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 200.0 | 11.15× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 500.0 | 11.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| unique: return counts | 8 elements | 5,075.0 | 435.0 | 11.67× faster |
| tile | 3 elements | 1,656.5 | 141.5 | 11.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 140.0 | 11.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,380.0 | 450.0 | 11.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,475.0 | 450.0 | 12.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 550.0 | 12.36× faster |
| nanmin | 3 elements, finite/NaN | 1,585.0 | 127.0 | 12.48× faster |
| nanmax | 3 elements, finite/NaN | 1,579.5 | 126.5 | 12.49× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 160.0 | 12.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 500.0 | 12.60× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,665.0 | 200.0 | 13.32× faster |
| normalize | 3 elements | 1,211.7 | 90.8 | 13.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,875.0 | 660.0 | 13.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| argwhere | 3 elements | 1,415.7 | 104.8 | 13.51× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,705.0 | 565.0 | 13.64× faster |
| 3D vector normalization | pre-existing rows | 1,314.0 | 95.2 | 13.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,950.0 | 500.0 | 13.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 180.0 | 14.00× faster |
| linspace | 3 elements | 2,462.4 | 173.1 | 14.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 500.0 | 14.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,800.0 | 400.0 | 14.50× faster |
| roll | 3 elements | 3,968.0 | 269.5 | 14.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 500.0 | 14.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 500.0 | 14.80× faster |
| Arguments: unique options | 8 elements | 8,315.0 | 560.0 | 14.85× faster |
| Array protocol: contains | 3 int64 elements | 939.1 | 62.4 | 15.05× faster |
| 2D vector normalization | pre-existing rows | 1,335.7 | 88.4 | 15.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| unique: axis=0, return counts | 512 × 2 | 150,015.0 | 9,745.0 | 15.39× faster |
| Arguments: unique equal nan | 8 elements | 4,975.0 | 320.0 | 15.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,360.0 | 340.0 | 15.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 400.0 | 16.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.1 | 400.0 | 16.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,650.0 | 400.0 | 16.62× faster |
| unique: axis=0, return index | 512 × 2 | 156,875.0 | 9,360.0 | 16.76× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 163,595.0 | 9,760.0 | 16.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,540.0 | 310.0 | 17.87× faster |
| Arguments: var correction | 8 × 3, float64 | 5,560.0 | 310.0 | 17.94× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.0 | 315.0 | 18.16× faster |
| Arguments: std correction | 8 × 3, float64 | 5,920.0 | 310.0 | 19.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,880.0 | 305.0 | 19.28× faster |
| std | 3 elements | 5,008.5 | 206.0 | 24.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,190.0 | 700.0 | 25.99× faster |
| isclose | 3 elements | 8,018.5 | 266.0 | 30.14× faster |
| unique | 3 elements | 6,400.0 | 200.3 | 31.95× faster |
| unique: axis=0, return index | 8 × 2 | 14,965.0 | 430.0 | 34.80× faster |
| unique: axis=0, return counts | 8 × 2 | 16,990.0 | 480.0 | 35.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,775.0 | 575.0 | 36.13× faster |
| allclose | 3 elements | 9,295.0 | 183.0 | 50.79× faster |
| cross | 3 elements | 9,830.5 | 103.0 | 95.44× faster |
| 3D vector cross product | pre-existing rows | 9,802.5 | 97.6 | 100.44× faster |
| Array protocol: repr | 3 int64 elements | 11,800.0 | 90.2 | 130.82× faster |
| coplanar | 4 points | 12,540.0 | 65.5 | 191.45× faster |
| coplanar | 1,024 points | 773,065.5 | 1,041.5 | 742.26× faster |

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
