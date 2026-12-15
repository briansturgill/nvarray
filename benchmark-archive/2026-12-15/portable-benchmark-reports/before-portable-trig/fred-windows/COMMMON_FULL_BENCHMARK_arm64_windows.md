# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 13:09 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1846/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| maximum **NumPy wins** | 1,024 elements | 499.2 | 1,937.6 | 3.88× slower |
| minimum **NumPy wins** | 1,024 elements | 501.1 | 1,934.4 | 3.86× slower |
| argmin **NumPy wins** | 1,024 elements | 1,196.5 | 4,033.5 | 3.37× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 450.0 | 1,515.0 | 3.37× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 1,490.0 | 3.31× slower |
| argmax **NumPy wins** | 1,024 elements | 1,193.0 | 3,435.0 | 2.88× slower |
| Array method: min **NumPy wins** | 1,024 elements | 505.1 | 1,407.7 | 2.79× slower |
| Array method: max **NumPy wins** | 1,024 elements | 517.7 | 1,409.3 | 2.72× slower |
| fmax **NumPy wins** | 1,024 elements | 540.5 | 1,367.5 | 2.53× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 900.0 | 2,170.0 | 2.41× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,400.0 | 2.40× slower |
| fmin.different **NumPy wins** | 1,024 elements | 504.0 | 1,209.0 | 2.40× slower |
| trunc **NumPy wins** | 1,024 elements | 445.5 | 1,064.5 | 2.39× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 920.0 | 2,180.0 | 2.37× slower |
| rint **NumPy wins** | 1,024 elements | 447.0 | 1,046.0 | 2.34× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 430.0 | 970.0 | 2.26× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 970.0 | 2.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,740.0 | 2.12× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,660.0 | 2.05× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 865.0 | 1,760.0 | 2.03× slower |
| right shift **NumPy wins** | 1,024 elements | 524.9 | 1,058.0 | 2.02× slower |
| fmin **NumPy wins** | 1,024 elements | 534.0 | 1,074.5 | 2.01× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,150.0 | 1.95× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 545.2 | 1,044.9 | 1.92× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,280.0 | 1.91× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 820.0 | 1,530.0 | 1.87× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 810.0 | 1,500.0 | 1.85× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,830.0 | 1.83× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 4,300.0 | 1.79× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 4,250.0 | 1.77× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,560.0 | 4,520.0 | 1.77× slower |
| ptp **NumPy wins** | 1,024 elements | 1,577.0 | 2,722.0 | 1.73× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,150.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,515.5 | 16,332.0 | 1.72× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,791.5 | 6,434.0 | 1.70× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 690.0 | 1.68× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,300.0 | 1.65× slower |
| isfinite **NumPy wins** | 1,024 elements | 422.0 | 690.0 | 1.64× slower |
| isnan **NumPy wins** | 1,024 elements | 430.5 | 689.5 | 1.60× slower |
| isinf **NumPy wins** | 1,024 elements | 432.0 | 691.5 | 1.60× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,560.0 | 4,070.0 | 1.59× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,500.0 | 1.55× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,390.6 | 2,137.7 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 4,300.0 | 1.51× slower |
| copysign **NumPy wins** | 1,024 elements | 714.5 | 1,073.5 | 1.50× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,250.0 | 1.49× slower |
| left shift **NumPy wins** | 1,024 elements | 506.0 | 731.0 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 919.5 | 1,324.7 | 1.44× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 460.0 | 660.0 | 1.43× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,569.5 | 6,485.0 | 1.42× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,700.0 | 1.42× slower |
| amin **NumPy wins** | 1,024 elements | 991.6 | 1,352.7 | 1.36× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 527.8 | 719.2 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 780.0 | 1,060.0 | 1.36× slower |
| amax **NumPy wins** | 1,024 elements | 999.3 | 1,354.9 | 1.36× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,528.2 | 10,165.0 | 1.35× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,582.1 | 2,136.0 | 1.35× slower |
| divmod **NumPy wins** | 1,024 elements | 7,934.9 | 10,699.5 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,016.4 | 1,356.2 | 1.33× slower |
| divide **NumPy wins** | 1,024 elements | 492.4 | 645.9 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,404.0 | 1,840.3 | 1.31× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,408.3 | 1,840.6 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 495.8 | 645.4 | 1.30× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,198.0 | 10,664.0 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,419.0 | 1,824.2 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 17,800.0 | 1.27× slower |
| sign **NumPy wins** | 1,024 elements | 955.5 | 1,212.9 | 1.27× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 12,817.0 | 16,224.5 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,300.0 | 17,900.0 | 1.25× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,500.0 | 1.25× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 660.0 | 820.0 | 1.24× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,411.6 | 1,735.4 | 1.23× slower |
| signbit **NumPy wins** | 1,024 elements | 405.5 | 498.5 | 1.23× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,909.6 | 2,313.9 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,921.0 | 2,326.1 | 1.21× slower |
| round **NumPy wins** | 1,024 elements | 827.9 | 1,002.3 | 1.21× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,380.0 | 16,170.0 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,424.3 | 1,719.6 | 1.21× slower |
| logical not **NumPy wins** | 1,024 elements | 676.5 | 816.2 | 1.21× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 680.0 | 820.0 | 1.21× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 680.0 | 820.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 17,700.0 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,210.0 | 2,620.0 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 878.5 | 1,038.5 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,100.0 | 17,800.0 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,235.0 | 2,600.0 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 3,500.0 | 1.15× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,400.0 | 1.13× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,785.0 | 14,450.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 627.7 | 704.1 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,520.0 | 13,870.0 | 1.11× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,000.0 | 2,200.0 | 1.10× slower |
| bitwise or **NumPy wins** | 1,024 elements | 477.9 | 525.2 | 1.10× slower |
| bitwise and **NumPy wins** | 1,024 elements | 483.0 | 525.6 | 1.09× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 490.0 | 527.8 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,900.0 | 1.07× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 13,881.5 | 14,871.5 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 9,800.0 | 1.07× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 417.6 | 444.8 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 14,900.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 78.0 | 82.0 | 1.05× slower |
| Array protocol: unpickle **NumPy wins** | 1,024 int64 elements | 2,630.0 | 2,759.0 | 1.05× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 491.9 | 514.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 82.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.0 | 9,600.0 | 1.04× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 493.6 | 514.1 | 1.04× slower |
| operator.xor **NumPy wins** | 1,024 elements | 495.2 | 514.2 | 1.04× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 437.6 | 454.0 | 1.04× slower |
| invert **NumPy wins** | 1,024 elements | 430.8 | 446.8 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 441.6 | 457.1 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 531.7 | 548.3 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 441.8 | 454.1 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,800.0 | 1.03× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 10,150.0 | 10,420.0 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 14,800.0 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,600.0 | 14,950.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 9,400.0 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 446.3 | 455.7 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,700.0 | 1.01× slower |
| logical or **NumPy wins** | 1,024 elements | 1,024.2 | 1,036.2 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,500.0 | 9,600.0 | 1.01× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 438.3 | 440.9 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 451.2 | 453.6 | 1.01× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,106.5 | 2,108.0 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | same speed |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.4 | 51.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| round.decimals | 1,024 elements | 2,144.5 | 2,134.0 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,400.0 | 1.01× faster |
| integer operator.invert | 1,024 elements, int64 | 447.8 | 441.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,200.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,100.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,700.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.5 | 193.3 | 1.02× faster |
| Array method: tolist | 3 elements | 100.9 | 98.6 | 1.02× faster |
| integer not equal | 1,024 elements, int64 | 468.1 | 457.1 | 1.02× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 3,800.0 | 1.03× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 1,560.0 | 1.04× faster |
| integer abs | 1,024 elements, int64 | 429.3 | 413.2 | 1.04× faster |
| integer operator.equal | 1,024 elements, int64 | 457.9 | 440.1 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 457.4 | 439.1 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 9,300.0 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 428.4 | 410.7 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,385.0 | 1.04× faster |
| integer operator.less | 1,024 elements, int64 | 461.5 | 441.2 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.4 | 439.2 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.3 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,850.0 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 2,180.0 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 465.7 | 438.9 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,850.0 | 1.07× faster |
| bitwise not | 1,024 elements | 549.0 | 508.6 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 250.1 | 230.3 | 1.09× faster |
| integer operator.absolute | 1,024 elements, int64 | 441.6 | 404.6 | 1.09× faster |
| sqrt out | 512 elements | 470.0 | 430.0 | 1.09× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,600.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 4,600.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 2,200.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,754.0 | 45,565.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| integer operator.not equal | 1,024 elements, int64 | 490.1 | 438.7 | 1.12× faster |
| log1p | 1,024 elements | 4,864.5 | 4,343.5 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,400.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,778.0 | 50,392.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 137.5 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,535.0 | 2,240.0 | 1.13× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,230.0 | 1.13× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,700.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 2,100.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,999.0 | 10,348.0 | 1.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 5,600.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 176.0 | 151.5 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: transpose | 3 elements | 175.5 | 150.0 | 1.17× faster |
| pow | 1,024 elements | 6,826.9 | 5,808.1 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 5,700.0 | 1.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,400.0 | 1.18× faster |
| power | 1,024 elements | 6,822.4 | 5,771.7 | 1.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 1,150.0 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,250.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,520.0 | 3,760.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,155.0 | 2,610.0 | 1.21× faster |
| hypot | 1,024 elements | 3,042.8 | 2,516.2 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,345.0 | 2,750.0 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 1,600.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 4,250.0 | 1.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 2,000.0 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 2,000.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 455.0 | 370.0 | 1.23× faster |
| count nonzero | 1,024 elements | 576.0 | 467.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.3 | 110.7 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 3,300.0 | 1.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,140.0 | 20,160.0 | 1.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 1,250.0 | 1.25× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 3,340.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.9 | 78.3 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.9 | 78.2 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,215.0 | 20,140.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 3,250.0 | 1.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 9,450.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,697.0 | 1,336.0 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 700.0 | 1.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.0 | 6,300.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,550.0 | 1.29× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,510.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,075.0 | 20,100.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,282.5 | 39,502.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,395.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,885.0 | 4,520.0 | 1.30× faster |
| exp | 1,024 elements | 2,297.5 | 1,764.0 | 1.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,225.0 | 20,090.0 | 1.31× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,250.0 | 9,350.0 | 1.31× faster |
| clip | 1,024 elements | 1,953.2 | 1,490.7 | 1.31× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 970.0 | 740.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,620.5 | 10,386.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,925.0 | 4,510.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,958.0 | 35,740.5 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 6,900.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,645.0 | 20,170.0 | 1.32× faster |
| pow | 3 elements | 268.2 | 203.0 | 1.32× faster |
| power | 3 elements | 268.1 | 202.2 | 1.33× faster |
| subtract | 3 elements | 248.5 | 187.3 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,815.0 | 20,150.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.3 | 1,010.2 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 6,300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 1,020.0 | 1.33× faster |
| log2 | 1,024 elements | 3,116.0 | 2,334.5 | 1.33× faster |
| bincount | 1,024 elements | 1,548.5 | 1,160.0 | 1.33× faster |
| multiply | 3 elements | 248.6 | 186.1 | 1.34× faster |
| remainder | 3 elements | 268.0 | 200.6 | 1.34× faster |
| add | 3 elements | 247.9 | 185.3 | 1.34× faster |
| tan | 1,024 elements | 3,720.2 | 2,778.1 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,020.0 | 20,120.0 | 1.34× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 6,900.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 20,115.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 6,200.0 | 1.35× faster |
| mod | 3 elements | 267.7 | 197.5 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| float64 | scalar 3 | 107.5 | 79.0 | 1.36× faster |
| log | 1,024 elements | 3,138.5 | 2,305.0 | 1.36× faster |
| zeros | 3 elements | 119.2 | 87.2 | 1.37× faster |
| zeros | 1,024 elements | 231.1 | 169.0 | 1.37× faster |
| nvarray | 3 elements | 120.0 | 87.7 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 9,500.0 | 1.37× faster |
| frombuffer.writable | 3 elements | 165.0 | 120.5 | 1.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| float64 | scalar 1,024 | 108.0 | 78.5 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 9,400.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 9,600.0 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,705.0 | 11,290.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 3,245.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 516.9 | 369.2 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 9,700.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 9,200.0 | 1.40× faster |
| cos | 1,024 elements | 3,544.5 | 2,525.2 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 755.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 9,100.0 | 1.41× faster |
| isneginf | 1,024 elements | 1,300.0 | 923.0 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,735.0 | 11,155.0 | 1.41× faster |
| frombuffer | 1,024 elements | 166.5 | 118.0 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 168.0 | 119.0 | 1.41× faster |
| frombuffer | 3 elements | 165.5 | 117.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 521.4 | 368.6 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 9,400.0 | 1.41× faster |
| Array method: reshape | 3 elements | 137.2 | 96.1 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 595.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,915.0 | 11,130.0 | 1.43× faster |
| iterable | 1,024 elements | 111.0 | 77.5 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 3,115.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 9,400.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,700.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| ceil | 1,024 elements | 481.5 | 333.9 | 1.44× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 7,870.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 3,110.0 | 1.45× faster |
| nvarray | 1,024 elements | 230.8 | 159.3 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 1,000.0 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 420.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| remainder | 1,024 elements | 7,467.2 | 5,121.4 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 665.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,500.0 | 1.46× faster |
| empty | 3 elements | 120.4 | 82.3 | 1.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| mod | 1,024 elements | 7,531.2 | 5,098.5 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: exp | 512 × 3, float64 | 3,235.0 | 2,185.0 | 1.48× faster |
| floor divide | 3 elements | 277.3 | 187.0 | 1.48× faster |
| random.seed | seed value | 1,427.0 | 953.5 | 1.50× faster |
| divide | 3 elements | 243.1 | 162.2 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 899.9 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,735.0 | 2,485.0 | 1.50× faster |
| true divide | 3 elements | 242.8 | 160.9 | 1.51× faster |
| interp | 1,024 elements | 4,790.0 | 3,147.5 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,300.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,300.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 6,200.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,015.0 | 660.0 | 1.54× faster |
| 3D vector subtraction | pre-existing rows | 261.0 | 169.7 | 1.54× faster |
| fromiter | 3 elements | 379.0 | 246.0 | 1.54× faster |
| empty | 1,024 elements | 141.2 | 91.6 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| trunc | 3 elements | 253.5 | 164.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,550.0 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 3,100.0 | 1.55× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 2,820.0 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 1,200.0 | 1.55× faster |
| floor | 1,024 elements | 426.6 | 275.2 | 1.55× faster |
| square | 3 elements | 254.0 | 163.5 | 1.55× faster |
| concatenate | 3 elements | 423.5 | 272.5 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.0 | 167.8 | 1.56× faster |
| 2D vector subtraction | pre-existing rows | 260.4 | 167.2 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 8,500.0 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| equal | 1,024 elements | 595.8 | 380.3 | 1.57× faster |
| 3D vector addition | pre-existing rows | 262.5 | 167.3 | 1.57× faster |
| not equal | 1,024 elements | 591.1 | 376.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.9 | 165.9 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 8,000.0 | 1.58× faster |
| less equal | 1,024 elements | 592.0 | 375.7 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,250.0 | 8,400.0 | 1.58× faster |
| sin | 1,024 elements | 4,110.7 | 2,605.5 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,484.5 | 16,152.5 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| arctan | 1,024 elements | 3,591.5 | 2,269.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| less | 1,024 elements | 592.6 | 374.1 | 1.58× faster |
| 2D vector addition | pre-existing rows | 261.6 | 165.1 | 1.58× faster |
| greater | 1,024 elements | 595.6 | 375.5 | 1.59× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,300.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| greater equal | 1,024 elements | 598.3 | 374.2 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| squeeze | 1 × 3 | 248.0 | 155.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,300.0 | 1.60× faster |
| negative | 1,024 elements | 421.2 | 262.4 | 1.61× faster |
| array | 3 elements | 221.2 | 137.7 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| vecdot | 1,024 elements | 878.5 | 545.5 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,050.0 | 8,100.0 | 1.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 243.6 | 151.1 | 1.61× faster |
| copysign | 3 elements | 278.5 | 172.5 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| ndim | 3 elements | 154.5 | 95.5 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 1,991.2 | 1,214.4 | 1.64× faster |
| ndim | 1,024 elements | 155.0 | 94.5 | 1.64× faster |
| var | 1,024 elements | 5,518.5 | 3,361.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| var | 3 elements | 4,640.5 | 2,820.0 | 1.65× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 480.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 6,100.0 | 1.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,690.0 | 1,025.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,964.2 | 2,401.9 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,210.0 | 3,155.0 | 1.65× faster |
| prod | 1,024 elements | 2,170.5 | 1,311.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,650.0 | 1,600.0 | 1.66× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,320.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 3,720.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.0 | 6,600.0 | 1.66× faster |
| fabs | 3 elements | 263.0 | 158.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| absolute | 1,024 elements | 532.9 | 319.5 | 1.67× faster |
| add | 1,024 elements | 493.0 | 294.7 | 1.67× faster |
| empty like | 3 elements | 205.0 | 122.0 | 1.68× faster |
| subtract | 1,024 elements | 491.3 | 292.1 | 1.68× faster |
| Array method: copy | 3 elements | 163.5 | 97.1 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 740.0 | 1.69× faster |
| diagonal | 1 × 3 | 449.0 | 265.5 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,800.0 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 810.0 | 1.69× faster |
| abs | 1,024 elements | 508.2 | 300.4 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,250.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| flip | 3 elements | 336.0 | 198.0 | 1.70× faster |
| rint | 3 elements | 249.0 | 146.5 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,510.0 | 7,360.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,700.0 | 1.70× faster |
| fmax | 3 elements | 288.5 | 169.5 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| atleast 1d | 3 elements | 227.5 | 133.5 | 1.70× faster |
| atleast 1d | 1,024 elements | 227.5 | 133.5 | 1.70× faster |
| arange | 1,024 elements | 451.5 | 264.8 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 247.8 | 144.8 | 1.71× faster |
| expm1 | 1,024 elements | 2,983.5 | 1,742.5 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| sinh | 3 elements | 258.5 | 150.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| multiply | 1,024 elements | 500.7 | 291.2 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 6,100.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| ones | 1,024 elements | 718.8 | 416.8 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| fmin | 3 elements | 291.0 | 168.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Array method: flatten | 3 elements | 166.6 | 96.1 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,400.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| diagonal | 32 × 32 | 463.5 | 267.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 6,100.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,650.0 | 17,060.0 | 1.74× faster |
| integer less | 3 elements, int64 | 247.8 | 142.5 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 580.0 | 1.74× faster |
| rad2deg | 3 elements | 224.5 | 128.7 | 1.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 665.0 | 380.0 | 1.75× faster |
| log | 3 elements | 255.5 | 145.5 | 1.76× faster |
| log1p | 3 elements | 267.0 | 152.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 250.0 | 1.76× faster |
| flip | 1,024 elements | 348.5 | 198.0 | 1.76× faster |
| fmin.different | 3 elements | 256.5 | 145.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| isposinf | 1,024 elements | 1,623.5 | 918.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: left shift | 8 × 3, int64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer greater | 3 elements, int64 | 249.6 | 141.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,750.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 17,060.0 | 1.77× faster |
| integer less equal | 3 elements, int64 | 247.7 | 139.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| expm1 | 3 elements | 260.5 | 146.5 | 1.78× faster |
| size | 1,024 elements | 180.5 | 101.5 | 1.78× faster |
| logical xor | 3 elements | 248.7 | 139.6 | 1.78× faster |
| integer equal | 3 elements, int64 | 251.3 | 141.0 | 1.78× faster |
| exp | 3 elements | 259.5 | 145.5 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| arctan | 3 elements | 261.5 | 146.0 | 1.79× faster |
| integer power | 3 elements, int64 | 246.6 | 137.6 | 1.79× faster |
| integer mod | 3 elements, int64 | 247.4 | 137.6 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| integer not equal | 3 elements, int64 | 253.0 | 140.4 | 1.80× faster |
| log2 | 3 elements | 259.5 | 144.0 | 1.80× faster |
| size | 3 elements | 180.5 | 100.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 249.9 | 138.3 | 1.81× faster |
| log10 | 3 elements | 261.5 | 144.5 | 1.81× faster |
| arcsin | 3 elements | 262.5 | 144.5 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 252.8 | 139.1 | 1.82× faster |
| radians | 3 elements | 227.4 | 125.1 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,650.0 | 1.82× faster |
| not equal | 3 elements | 255.0 | 140.2 | 1.82× faster |
| integer remainder | 3 elements, int64 | 247.9 | 136.1 | 1.82× faster |
| arcsin | 1,024 elements | 4,231.0 | 2,321.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 2,000.0 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,135.0 | 8,840.0 | 1.83× faster |
| bitwise xor | 3 elements | 248.7 | 136.1 | 1.83× faster |
| square | 1,024 elements | 450.0 | 246.0 | 1.83× faster |
| full | 1,024 elements | 662.5 | 362.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 2,100.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| arcsinh | 3 elements | 267.0 | 145.5 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| 3D vector component-wise division | pre-existing rows | 257.2 | 140.0 | 1.84× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.0 | 250.0 | 1.84× faster |
| degrees | 3 elements | 276.6 | 150.3 | 1.84× faster |
| left shift | 3 elements | 246.2 | 133.7 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| equal | 3 elements | 255.9 | 138.8 | 1.84× faster |
| operator.divmod | 3 elements | 563.5 | 305.6 | 1.84× faster |
| greater | 3 elements | 257.3 | 139.5 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 390.0 | 1.85× faster |
| Array method: copy | 1,024 elements | 335.3 | 181.0 | 1.85× faster |
| bitwise or | 3 elements | 248.8 | 134.3 | 1.85× faster |
| bincount | 3 elements | 265.0 | 143.0 | 1.85× faster |
| integer add | 3 elements, int64 | 246.9 | 133.2 | 1.85× faster |
| bitwise and | 3 elements | 247.9 | 133.7 | 1.85× faster |
| less equal | 3 elements | 257.3 | 138.6 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| logical or | 3 elements | 258.4 | 139.0 | 1.86× faster |
| right shift | 3 elements | 246.9 | 132.7 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 1,800.0 | 1.86× faster |
| integer subtract | 3 elements, int64 | 245.9 | 132.1 | 1.86× faster |
| less | 3 elements | 257.0 | 138.0 | 1.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D vector component-wise division | pre-existing rows | 256.8 | 137.1 | 1.87× faster |
| integer divmod | 3 elements, int64 | 544.7 | 290.8 | 1.87× faster |
| greater equal | 3 elements | 260.3 | 138.9 | 1.87× faster |
| Array method: flatten | 1,024 elements | 341.1 | 182.0 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,230.0 | 4,390.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| Array method: astype | 3 elements | 206.8 | 110.2 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,270.0 | 3,860.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 247.1 | 131.1 | 1.88× faster |
| deg2rad | 3 elements | 272.4 | 144.5 | 1.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,749.5 | 927.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 450.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,400.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,850.0 | 1.89× faster |
| isscalar | 1,024 elements | 437.5 | 231.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,300.0 | 4,900.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 475.9 | 250.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 6,400.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| isnan | 3 elements | 249.5 | 130.5 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 810.0 | 1.91× faster |
| integer add | 1,024 elements, int64 | 476.5 | 249.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 555.0 | 290.0 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,769.5 | 924.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,400.0 | 4,900.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| unique | 1,024 elements | 12,388.0 | 6,439.1 | 1.92× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| linspace: dtype=float64 | 512 samples | 3,295.0 | 1,690.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,285.0 | 17,060.0 | 1.95× faster |
| isfinite | 3 elements | 256.0 | 131.0 | 1.95× faster |
| arctan2 | 1,024 elements | 8,681.0 | 4,441.2 | 1.95× faster |
| where | 1,024 elements | 1,104.7 | 564.7 | 1.96× faster |
| isscalar | 3 elements | 443.5 | 226.5 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 120.0 | 1.96× faster |
| sqrt out | 8 elements | 245.0 | 125.0 | 1.96× faster |
| signbit | 3 elements | 257.0 | 131.0 | 1.96× faster |
| isinf | 3 elements | 259.0 | 132.0 | 1.96× faster |
| log10 | 1,024 elements | 4,724.0 | 2,406.5 | 1.96× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,460.0 | 1,760.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 122.0 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 9,160.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,625.0 | 17,010.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| hypot | 3 elements | 250.6 | 126.0 | 1.99× faster |
| around.decimals | 3 elements | 1,418.5 | 711.0 | 2.00× faster |
| arange | 3 elements | 265.3 | 132.7 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| array split | 1,024 elements | 3,843.5 | 1,920.5 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,301.2 | 649.2 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,304.4 | 649.1 | 2.01× faster |
| full like | 1,024 elements | 811.0 | 403.5 | 2.01× faster |
| ceil | 3 elements | 291.3 | 144.7 | 2.01× faster |
| logical and | 3 elements | 259.2 | 128.6 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| operator.floordiv | 3 elements | 260.6 | 127.9 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 7,400.0 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 1,170.0 | 2.04× faster |
| Output reuse: amin | 512 × 3, float64 | 9,270.0 | 4,520.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 7,600.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,400.0 | 2.05× faster |
| copy | 3 elements | 311.5 | 151.5 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,750.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 170.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,150.0 | 7,350.0 | 2.06× faster |
| round.decimals | 3 elements | 1,476.5 | 716.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,500.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 7,550.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 940.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 7,500.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,318.9 | 634.0 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,150.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,225.0 | 3,940.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.less | 3 elements, int64 | 264.1 | 126.2 | 2.09× faster |
| result type | 3 elements | 143.6 | 68.6 | 2.09× faster |
| arccos | 3 elements | 281.9 | 134.5 | 2.10× faster |
| normalize | 1,024 elements | 1,894.2 | 903.7 | 2.10× faster |
| result type | 1,024 elements | 143.7 | 68.5 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,895.0 | 1,380.0 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 771.1 | 366.7 | 2.10× faster |
| integer operator.less equal | 3 elements, int64 | 264.7 | 125.7 | 2.11× faster |
| integer operator.add | 1,024 elements, int64 | 492.4 | 233.7 | 2.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 5,600.0 | 2.11× faster |
| atleast 2d | 1,024 elements | 400.5 | 190.0 | 2.11× faster |
| operator.right shift | 3 elements | 258.2 | 122.4 | 2.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,400.0 | 2.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 5,300.0 | 2.11× faster |
| sinh | 1,024 elements | 4,936.0 | 2,334.0 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| integer operator.equal | 3 elements, int64 | 264.1 | 124.8 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,250.0 | 2,950.0 | 2.12× faster |
| sin out | 512 elements | 2,735.0 | 1,290.0 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.2 | 123.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| operator.left shift | 3 elements | 260.4 | 122.5 | 2.13× faster |
| shape | 3 elements | 166.0 | 78.0 | 2.13× faster |
| minimum | 3 elements | 253.6 | 119.1 | 2.13× faster |
| atleast 2d | 3 elements | 407.0 | 191.0 | 2.13× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,260.0 | 1,060.0 | 2.13× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.6 | 234.2 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 267.0 | 125.1 | 2.13× faster |
| split | 1,024 elements | 4,253.0 | 1,990.0 | 2.14× faster |
| integer operator.greater | 3 elements, int64 | 266.4 | 124.5 | 2.14× faster |
| repeat | 1,024 elements | 1,752.5 | 819.0 | 2.14× faster |
| array split | 3 elements | 3,263.0 | 1,524.0 | 2.14× faster |
| floor | 3 elements | 292.7 | 136.6 | 2.14× faster |
| sin out | 8 elements | 300.0 | 140.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 880.0 | 410.0 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,245.0 | 580.0 | 2.15× faster |
| maximum | 3 elements | 253.0 | 117.8 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 261.5 | 121.7 | 2.15× faster |
| operator.xor | 3 elements | 262.4 | 122.0 | 2.15× faster |
| arctan2 | 3 elements | 269.8 | 125.4 | 2.15× faster |
| copy | 1,024 elements | 502.5 | 233.5 | 2.15× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.0 | 122.2 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| bitwise not | 3 elements | 276.5 | 128.1 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| ones like | 1,024 elements | 966.0 | 445.5 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 269.8 | 124.4 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 261.4 | 120.4 | 2.17× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| concatenate | 1,024 elements | 992.0 | 455.5 | 2.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 3,140.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| sum method: out | 8 × 4 × 3, float64 | 960.0 | 440.0 | 2.18× faster |
| logical not | 3 elements | 230.8 | 105.7 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,207.0 | 552.2 | 2.19× faster |
| cos | 3 elements | 285.1 | 130.4 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 530.0 | 2.19× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 6,700.0 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 4,220.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 3,435.9 | 1,563.3 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| sin | 3 elements | 234.4 | 106.2 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,550.0 | 1,600.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 6,700.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 231.9 | 104.1 | 2.23× faster |
| tan | 3 elements | 239.2 | 107.2 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 6,200.0 | 2.24× faster |
| transpose | 1 × 3 | 277.0 | 123.5 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 789.7 | 351.7 | 2.25× faster |
| positive | 3 elements | 228.1 | 101.5 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 399.9 | 2.25× faster |
| integer absolute | 3 elements, int64 | 228.9 | 101.7 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| integer maximum | 3 elements, int64 | 246.9 | 109.1 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| invert | 3 elements | 229.6 | 101.4 | 2.26× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 3,160.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 260.4 | 114.9 | 2.27× faster |
| integer abs | 3 elements, int64 | 229.4 | 101.2 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 259.9 | 114.6 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 294.0 | 129.5 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,865.0 | 820.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 1,600.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 247.0 | 108.2 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,200.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 261.6 | 114.2 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,815.0 | 4,720.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 233.7 | 101.8 | 2.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 570.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| split | 3 elements | 3,695.5 | 1,606.0 | 2.30× faster |
| sign | 3 elements | 234.2 | 101.5 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 1,330.0 | 2.31× faster |
| transpose | 16 × 64 | 282.0 | 122.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| bool | scalar 1,024 | 177.0 | 76.5 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 430.8 | 185.8 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| bitwise invert | 3 elements | 271.9 | 116.2 | 2.34× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,800.0 | 2.34× faster |
| indices | 32 × 32 | 2,341.5 | 999.5 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| count nonzero | 3 elements | 217.5 | 92.5 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| unravel index | 3 elements | 501.5 | 213.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,800.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,148.8 | 485.0 | 2.37× faster |
| array equiv | 1,024 elements | 1,499.5 | 632.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| bool | scalar 3 | 184.0 | 77.0 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| array equal | 1,024 elements | 1,326.0 | 553.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 6,200.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 97.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,670.0 | 2.41× faster |
| sqrt | 3 elements | 225.3 | 93.3 | 2.41× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,800.0 | 2.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,800.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| negative | 3 elements | 234.2 | 96.6 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 6,100.0 | 2.43× faster |
| absolute | 3 elements | 298.0 | 122.8 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 437.3 | 180.2 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,300.0 | 2.43× faster |
| arccos | 1,024 elements | 5,258.3 | 2,164.3 | 2.43× faster |
| nonzero | 3 elements | 380.5 | 156.5 | 2.43× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,100.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,300.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 7,000.0 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,770.0 | 1,540.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 6,300.0 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 236.1 | 96.2 | 2.45× faster |
| arcsinh | 1,024 elements | 6,717.5 | 2,732.5 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 6,100.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 239.7 | 96.6 | 2.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 385.0 | 2.49× faster |
| frombuffer.offset | 1,024 elements | 334.5 | 134.0 | 2.50× faster |
| isclose | 1,024 elements | 10,768.0 | 4,310.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 242.7 | 97.1 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 243.3 | 97.2 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,600.0 | 2.52× faster |
| fliplr | 1,024 elements | 272.5 | 108.0 | 2.52× faster |
| fliplr | 3 elements | 270.0 | 107.0 | 2.52× faster |
| linspace: dtype=int64 | 512 samples | 4,100.0 | 1,620.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Array method: min | 3 elements | 388.4 | 153.1 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| Array method: max | 3 elements | 384.5 | 151.4 | 2.54× faster |
| abs | 3 elements | 280.1 | 110.1 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| frombuffer.offset | 3 elements | 339.0 | 133.0 | 2.55× faster |
| integer operator.absolute | 3 elements, int64 | 244.2 | 95.7 | 2.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.0 | 605.0 | 2.55× faster |
| take | 1,024 elements | 2,463.0 | 963.5 | 2.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,320.0 | 2,840.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 244.8 | 94.9 | 2.58× faster |
| column stack | 1,024 elements | 2,339.0 | 905.5 | 2.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,075.0 | 415.0 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 248.3 | 95.5 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 695.0 | 2.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,890.0 | 4,520.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 21,380.5 | 8,122.8 | 2.63× faster |
| int64 | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| reshape | 1,024 elements | 448.0 | 169.5 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| divmod | 3 elements | 590.2 | 221.9 | 2.66× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,039.0 | 8,278.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 3,680.0 | 2.67× faster |
| intp | scalar 1,024 | 199.5 | 74.5 | 2.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,600.0 | 2.69× faster |
| array equiv | 3 elements | 1,046.5 | 388.5 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,699.2 | 628.4 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,704.2 | 629.1 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 560.0 | 2.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| Array method: prod | 3 elements | 431.5 | 158.5 | 2.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,350.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 450.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,750.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 265.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| matmul | 1,024 elements | 903.8 | 327.4 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| int64 | scalar 1,024 | 207.5 | 75.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| array equal | 3 elements | 887.0 | 318.5 | 2.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.6 | 181.5 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.6 | 181.5 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.4 | 182.1 | 2.79× faster |
| Output reuse: argmax | 8 × 3, float64 | 655.0 | 235.0 | 2.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,300.0 | 4,770.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| diag | 32 elements | 976.5 | 350.0 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.7 | 181.6 | 2.79× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| unravel index | 1,024 elements | 1,945.5 | 694.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 1,020.0 | 2.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.3 | 180.9 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.3 | 181.2 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,440.0 | 1,570.0 | 2.83× faster |
| allclose | 1,024 elements | 11,947.0 | 4,222.5 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 250.9 | 88.5 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector negation | pre-existing rows | 249.9 | 87.7 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,850.0 | 2,050.0 | 2.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.5 | 176.4 | 2.85× faster |
| Array method: sum | 1,024 elements | 593.4 | 207.7 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.2 | 184.7 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.8 | 185.5 | 2.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,746.6 | 608.7 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,300.0 | 4,630.0 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.0 | 90.5 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.0 | 184.0 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 530.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 573.5 | 198.5 | 2.89× faster |
| random.rand | 3 elements | 404.5 | 140.0 | 2.89× faster |
| Array method: any | 3 elements | 733.0 | 253.5 | 2.89× faster |
| Output reuse: less | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.5 | 184.5 | 2.90× faster |
| reshape | 3 elements | 447.0 | 154.0 | 2.90× faster |
| squared distance | 1,024 elements | 1,380.1 | 475.0 | 2.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.0 | 185.5 | 2.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 438.9 | 150.9 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 775.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| outer | 1,024 elements | 7,243.0 | 2,479.5 | 2.92× faster |
| diag | 3 elements | 747.5 | 255.5 | 2.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 540.0 | 184.1 | 2.93× faster |
| eye | 32 × 32 | 1,025.5 | 349.5 | 2.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| eye | 2 × 2 | 732.0 | 249.0 | 2.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 790.0 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.0 | 172.9 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,000.0 | 2.95× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 530.0 | 2.96× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 750.0 | 2.97× faster |
| matmul | 3 elements | 468.4 | 157.0 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,370.0 | 4,480.0 | 2.98× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 539.4 | 179.8 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 999.9 | 3.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,420.0 | 4,465.0 | 3.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,520.0 | 4,495.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,030.0 | 1,335.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| Array method: astype | 1,024 elements | 646.4 | 213.6 | 3.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,650.0 | 3.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.4 | 176.3 | 3.03× faster |
| column stack | 3 elements | 1,302.0 | 427.5 | 3.05× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | existing row, tuple as left operand | 414.8 | 134.2 | 3.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 415.5 | 134.3 | 3.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 610.0 | 3.11× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 205.0 | 3.12× faster |
| trace | 32 × 32 | 722.0 | 231.0 | 3.13× faster |
| Output reuse: std | 512 × 3, float64 | 14,030.0 | 4,480.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,180.0 | 3.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.0 | 135.4 | 3.14× faster |
| 2D vector addition | existing row, tuple as right operand | 419.1 | 133.5 | 3.14× faster |
| diff | 1,024 elements | 1,546.0 | 491.5 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.5 | 130.4 | 3.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 423.4 | 134.0 | 3.16× faster |
| trace | 1 × 3 | 702.0 | 222.0 | 3.16× faster |
| operator.matmul | 1,024 elements | 912.5 | 288.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| vstack | 3 elements | 1,354.5 | 426.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| determinant | 32 × 32 | 6,323.3 | 1,986.1 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 690.0 | 3.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.6 | 134.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| vstack | 1,024 elements | 1,996.0 | 622.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 730.0 | 3.21× faster |
| broadcast arrays | 1,024 elements | 817.0 | 254.0 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.9 | 138.6 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| linalg.det | 32 × 32 | 6,321.4 | 1,960.9 | 3.22× faster |
| 3D vector addition | existing row, tuple as left operand | 437.5 | 135.5 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,975.0 | 4,310.0 | 3.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 385.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,350.0 | 3.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.1 | 137.3 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.9 | 136.9 | 3.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,125.0 | 4,335.0 | 3.26× faster |
| broadcast arrays | 3 elements | 829.5 | 254.5 | 3.26× faster |
| Arguments: unique equal nan | 512 elements | 7,760.0 | 2,380.0 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,125.0 | 4,310.0 | 3.28× faster |
| 3D vector addition | existing row, tuple as right operand | 443.9 | 135.3 | 3.28× faster |
| integer divide | 3 elements, int64 | 526.4 | 160.3 | 3.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.0 | 136.0 | 3.29× faster |
| diff | 3 elements | 1,285.0 | 390.5 | 3.29× faster |
| integer true divide | 3 elements, int64 | 528.9 | 160.5 | 3.30× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,725.0 | 520.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 417.4 | 125.2 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,710.0 | 510.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,274.3 | 1,272.8 | 3.36× faster |
| vecdot | 3 elements | 435.0 | 128.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 250.0 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 470.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 449.4 | 131.4 | 3.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.matmul | 3 elements, int64 | 463.4 | 134.5 | 3.45× faster |
| rollaxis | 16 × 64 | 513.5 | 149.0 | 3.45× faster |
| dot | 1,024 elements | 828.5 | 240.4 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,520.0 | 3.45× faster |
| positive | 1,024 elements | 640.6 | 185.8 | 3.45× faster |
| Array protocol: iter | 3 int64 elements | 423.6 | 122.7 | 3.45× faster |
| ravel multi index | 3 elements | 620.5 | 179.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,640.0 | 1,335.0 | 3.48× faster |
| inner | 1,024 elements | 968.0 | 277.5 | 3.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.1 | 127.3 | 3.49× faster |
| nonzero | 1,024 elements | 2,961.0 | 847.0 | 3.50× faster |
| empty like | 1,024 elements | 418.0 | 119.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 399.9 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,130.0 | 3.50× faster |
| rollaxis | 1 × 3 | 527.5 | 149.5 | 3.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,700.0 | 480.0 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 670.0 | 3.55× faster |
| distance | 1,024 elements | 1,821.0 | 512.6 | 3.55× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 5,600.0 | 3.55× faster |
| take | 3 elements | 622.0 | 175.0 | 3.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 1,980.0 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.0 | 1,070.0 | 3.57× faster |
| all | 1,024 elements | 1,563.7 | 437.5 | 3.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| identity | 32 × 32 | 1,357.5 | 378.5 | 3.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,180.0 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 5,600.0 | 3.61× faster |
| cross | 1,024 × 3 | 16,557.0 | 4,588.8 | 3.61× faster |
| moveaxis | 16 × 64 | 1,720.0 | 476.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 700.0 | 3.64× faster |
| flatnonzero | 3 elements | 752.5 | 206.5 | 3.64× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,700.0 | 3.65× faster |
| stack | 1,024 elements | 1,924.7 | 526.9 | 3.65× faster |
| moveaxis | 1 × 3 | 1,737.5 | 474.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| where | 3 elements | 490.4 | 133.3 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,900.0 | 3,750.0 | 3.71× faster |
| full like | 3 elements | 622.0 | 167.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,300.0 | 350.0 | 3.71× faster |
| squared length | 1,024 elements | 862.6 | 232.0 | 3.72× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 925.0 | 3.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,900.0 | 3.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| broadcast to | 1,024 elements | 1,476.5 | 395.0 | 3.74× faster |
| flatnonzero | 1,024 elements | 3,353.5 | 897.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| meshgrid | two 32-element vectors | 7,003.5 | 1,867.0 | 3.75× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| full | 3 elements | 483.5 | 128.0 | 3.78× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 790.0 | 207.5 | 3.81× faster |
| stack | 3 elements | 1,330.3 | 348.7 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,395.0 | 1,675.0 | 3.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,860.0 | 485.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| identity | 2 × 2 | 1,059.5 | 276.0 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,460.0 | 3.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 470.0 | 3.85× faster |
| rad2deg | 1,024 elements | 1,208.3 | 313.5 | 3.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 655.0 | 3.88× faster |
| nansum | 1,024 elements, finite/NaN | 4,453.0 | 1,145.0 | 3.89× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| operator.matmul | 3 elements | 466.0 | 119.0 | 3.92× faster |
| broadcast to | 3 elements | 1,491.5 | 380.5 | 3.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,700.0 | 3.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 740.0 | 3.95× faster |
| interp.unordered | 1,024 elements | 41,607.5 | 10,532.0 | 3.95× faster |
| interp.unordered | 3 elements | 644.5 | 162.5 | 3.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 340.0 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 530.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 150.0 | 4.00× faster |
| broadcast shapes | 3 elements | 826.0 | 206.5 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,069.0 | 3,997.4 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 550.0 | 4.04× faster |
| unique: return index | 512 elements | 13,270.0 | 3,280.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,320.0 | 4.06× faster |
| integer operator.true divide | 3 elements, int64 | 568.5 | 139.4 | 4.08× faster |
| ix  | 1,024 elements | 1,486.9 | 362.1 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,565.0 | 380.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Array method: sum | 3 elements | 372.1 | 90.2 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.0 | 430.0 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,320.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 350.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 270.0 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,140.0 | 4.15× faster |
| searchsorted | 3 elements | 606.0 | 146.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| std | 1,024 elements | 5,886.0 | 1,412.5 | 4.17× faster |
| interp | 3 elements | 642.0 | 153.5 | 4.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,680.0 | 640.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,263.5 | 1,008.0 | 4.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 500.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| repeat | 3 elements | 603.5 | 141.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,630.0 | 380.0 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,590.0 | 370.5 | 4.29× faster |
| Array method: all | 3 elements | 653.2 | 151.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 150.0 | 4.33× faster |
| degrees | 1,024 elements | 1,633.5 | 376.1 | 4.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 760.0 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,355.0 | 765.0 | 4.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,142.4 | 259.6 | 4.40× faster |
| 2D vector cross product | pre-existing rows | 313.0 | 70.8 | 4.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 500.0 | 4.47× faster |
| ix  | 3 elements | 1,491.8 | 333.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| expand dims | 3 elements | 1,044.0 | 232.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,275.0 | 6,920.0 | 4.52× faster |
| expand dims | 1,024 elements | 1,052.0 | 232.5 | 4.52× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,265.0 | 720.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| hstack | 1,024 elements | 1,473.7 | 320.8 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,585.0 | 6,830.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| argmax | 3 elements | 672.5 | 144.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,920.0 | 5,950.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 350.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 350.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,664.0 | 775.5 | 4.72× faster |
| Array method: any | 1,024 elements | 1,202.5 | 254.0 | 4.73× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| argmin | 3 elements | 678.5 | 143.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,475.0 | 310.0 | 4.76× faster |
| fabs | 1,024 elements | 1,543.5 | 324.0 | 4.76× faster |
| meshgrid | two 3-element vectors | 6,357.0 | 1,318.0 | 4.82× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,050.0 | 4.82× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 605.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| inner | 3 elements | 522.0 | 107.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| around | 3 elements | 658.5 | 135.5 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,040.0 | 4.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,720.0 | 5,890.0 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,225.0 | 455.0 | 4.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,265.0 | 460.0 | 4.92× faster |
| sum | 1,024 elements | 1,101.4 | 220.8 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 180.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| argsort | 3 elements, non-monotonic | 775.0 | 153.5 | 5.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,900.0 | 570.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 180.0 | 5.11× faster |
| zeros like | 1,024 elements | 873.2 | 169.5 | 5.15× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 180.0 | 5.17× faster |
| array | 1,024 elements | 20,992.5 | 3,965.3 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| Array method: mean | 3 elements | 1,337.0 | 250.0 | 5.35× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 170.0 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,170.0 | 5,180.0 | 5.44× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,290.0 | 5,165.0 | 5.48× faster |
| dot | 3 elements | 392.5 | 71.6 | 5.48× faster |
| 3D vector dot product | pre-existing rows | 395.3 | 72.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,350.0 | 5,150.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,520.0 | 5,150.0 | 5.54× faster |
| argwhere | 1,024 elements | 3,954.3 | 712.4 | 5.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,150.0 | 4,680.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| 2D vector dot product | pre-existing rows | 395.1 | 70.5 | 5.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,285.0 | 585.0 | 5.62× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 210.0 | 5.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,305.0 | 4,680.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| radians | 1,024 elements | 1,210.4 | 211.9 | 5.71× faster |
| round | 3 elements | 605.5 | 106.0 | 5.71× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 445.0 | 5.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,730.0 | 4,645.0 | 5.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,440.0 | 250.0 | 5.76× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| random.uniform | 3 elements | 1,053.0 | 182.0 | 5.79× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,930.0 | 4,640.0 | 5.80× faster |
| zeros like: dtype=int | 8 elements | 755.0 | 130.0 | 5.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| deg2rad | 1,024 elements | 1,538.5 | 259.7 | 5.92× faster |
| Arguments: interp period | 8 elements | 5,850.0 | 980.0 | 5.97× faster |
| ones like | 3 elements | 767.0 | 128.0 | 5.99× faster |
| in-place bitwise or | 3 elements | 599.9 | 100.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.0 | 180.0 | 6.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 845.0 | 140.0 | 6.04× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 915.0 | 6.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,555.0 | 420.0 | 6.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,180.0 | 3,450.0 | 6.14× faster |
| diagflat | 32 elements | 2,500.5 | 407.0 | 6.14× faster |
| ones | 3 elements | 532.8 | 86.6 | 6.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,535.0 | 410.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| unique: return index | 8 elements | 2,770.0 | 440.0 | 6.30× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 165.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| Arguments: unique options | 512 elements | 21,000.0 | 3,290.0 | 6.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 190.0 | 6.42× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 100.0 | 6.50× faster |
| prod | 3 elements | 893.5 | 135.0 | 6.62× faster |
| cumsum | 3 elements | 891.5 | 134.5 | 6.63× faster |
| mean | 1,024 elements | 1,835.0 | 273.5 | 6.71× faster |
| isneginf | 3 elements | 856.5 | 127.0 | 6.74× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 470.0 | 6.79× faster |
| outer | 3 elements | 1,225.5 | 180.5 | 6.79× faster |
| hstack | 3 elements | 971.5 | 142.1 | 6.84× faster |
| ptp | 3 elements | 1,319.5 | 190.0 | 6.94× faster |
| interp.periodic | 3 elements | 5,590.0 | 799.5 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 427.1 | 60.8 | 7.02× faster |
| tile | 1,024 elements | 2,213.5 | 313.0 | 7.07× faster |
| clip | 3 elements | 1,186.1 | 167.3 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 438.3 | 61.6 | 7.12× faster |
| diagflat | 3 elements | 2,218.5 | 310.0 | 7.16× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| any | 3 elements | 1,185.0 | 165.0 | 7.18× faster |
| zeros like | 3 elements | 690.9 | 95.8 | 7.21× faster |
| squared length | 3 elements | 450.2 | 62.3 | 7.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,095.0 | 150.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 165.0 | 7.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,035.0 | 25,350.0 | 7.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,035.0 | 140.0 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,730.0 | 1,720.0 | 7.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| indices | 2 × 2 | 1,531.5 | 203.5 | 7.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,430.0 | 1,650.0 | 7.53× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,540.0 | 1,650.0 | 7.60× faster |
| cumprod | 3 elements | 811.0 | 105.7 | 7.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,055.0 | 135.0 | 7.81× faster |
| amax | 3 elements | 853.0 | 107.5 | 7.93× faster |
| amin | 3 elements | 854.1 | 107.0 | 7.98× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 370.0 | 8.03× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,285.0 | 160.0 | 8.03× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 120.0 | 8.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,230.0 | 150.0 | 8.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 210.0 | 8.24× faster |
| isposinf | 3 elements | 1,040.5 | 123.5 | 8.43× faster |
| sum | 3 elements | 879.5 | 102.1 | 8.61× faster |
| linspace: retstep=True | 8 samples | 2,595.0 | 300.0 | 8.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,745.0 | 200.0 | 8.72× faster |
| linspace: endpoint=False | 8 samples | 2,405.0 | 275.0 | 8.75× faster |
| roll | 1,024 elements | 3,910.5 | 445.0 | 8.79× faster |
| squared distance | 3 elements | 672.5 | 75.8 | 8.87× faster |
| linspace | 1,024 elements | 3,147.8 | 353.9 | 8.89× faster |
| Output reuse: any | 512 × 3, float64 | 4,305.0 | 480.0 | 8.97× faster |
| 3D vector squared distance | pre-existing rows | 675.7 | 75.2 | 8.99× faster |
| distance | 3 elements | 1,088.4 | 117.9 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 699.9 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 670.3 | 71.8 | 9.34× faster |
| 3D vector distance | pre-existing rows | 1,078.3 | 115.3 | 9.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| 2D vector distance | pre-existing rows | 1,082.1 | 113.6 | 9.53× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| Output reuse: all | 512 × 3, float64 | 4,590.0 | 470.0 | 9.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,250.0 | 230.0 | 9.78× faster |
| linalg.norm | 3 elements | 777.2 | 79.4 | 9.79× faster |
| nansum | 3 elements, finite/NaN | 2,276.5 | 231.5 | 9.83× faster |
| random.randint | 3 elements | 2,326.0 | 236.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| any | 1,024 elements | 1,637.5 | 165.5 | 9.89× faster |
| 3D vector length (norm) | pre-existing rows | 777.8 | 78.6 | 9.90× faster |
| all | 3 elements | 1,063.2 | 106.3 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,900.0 | 785.0 | 10.06× faster |
| 2D vector length (norm) | pre-existing rows | 780.5 | 77.0 | 10.14× faster |
| determinant | 3 × 3 | 1,388.9 | 136.1 | 10.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 250.0 | 10.40× faster |
| mean | 3 elements | 1,607.5 | 154.5 | 10.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,780.0 | 170.0 | 10.47× faster |
| linalg.det | 3 × 3 | 1,429.6 | 135.7 | 10.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 650.0 | 10.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 600.0 | 11.58× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| tile | 3 elements | 1,682.5 | 144.0 | 11.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,570.0 | 130.0 | 12.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 450.0 | 12.22× faster |
| unique: return counts | 8 elements | 4,840.0 | 390.0 | 12.41× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 420.0 | 12.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| argwhere | 3 elements | 1,341.5 | 107.2 | 12.51× faster |
| nanmax | 3 elements, finite/NaN | 1,571.0 | 124.0 | 12.67× faster |
| nanmin | 3 elements, finite/NaN | 1,572.0 | 123.5 | 12.73× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,925.0 | 150.0 | 12.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| roll | 3 elements | 3,587.0 | 276.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,325.0 | 635.0 | 13.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| normalize | 3 elements | 1,210.8 | 91.7 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 410.0 | 13.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| linspace | 3 elements | 2,440.8 | 177.5 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 3D vector normalization | pre-existing rows | 1,267.0 | 91.8 | 13.80× faster |
| 2D vector normalization | pre-existing rows | 1,241.8 | 88.7 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,285.0 | 520.0 | 14.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 400.0 | 14.38× faster |
| unique: axis=0, return counts | 512 × 2 | 135,750.0 | 9,265.0 | 14.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 170.0 | 14.82× faster |
| Array protocol: contains | 3 int64 elements | 892.0 | 59.9 | 14.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique options | 8 elements | 8,335.0 | 540.0 | 15.44× faster |
| Arguments: unique equal nan | 8 elements | 4,660.0 | 300.0 | 15.53× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 400.0 | 15.75× faster |
| unique: axis=0, return index | 512 × 2 | 145,670.0 | 8,885.0 | 16.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,160.0 | 9,290.0 | 16.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,420.0 | 320.0 | 16.94× faster |
| Arguments: var correction | 8 × 3, float64 | 5,295.0 | 310.0 | 17.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,290.0 | 290.0 | 18.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 300.0 | 18.93× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 295.0 | 19.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 290.0 | 19.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 300.0 | 20.33× faster |
| std | 3 elements | 4,944.5 | 208.0 | 23.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,255.0 | 700.0 | 24.65× faster |
| isclose | 3 elements | 8,035.5 | 271.5 | 29.60× faster |
| unique: axis=0, return index | 8 × 2 | 13,950.0 | 410.0 | 34.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,610.0 | 565.0 | 34.71× faster |
| unique | 3 elements | 6,700.1 | 191.2 | 35.04× faster |
| unique: axis=0, return counts | 8 × 2 | 15,970.0 | 410.0 | 38.95× faster |
| allclose | 3 elements | 9,063.5 | 183.0 | 49.53× faster |
| 3D vector cross product | pre-existing rows | 9,752.5 | 97.9 | 99.62× faster |
| cross | 3 elements | 9,803.0 | 97.8 | 100.24× faster |
| Array protocol: repr | 3 int64 elements | 11,391.5 | 86.3 | 132.00× faster |
| coplanar | 4 points | 12,503.5 | 66.0 | 189.45× faster |
| coplanar | 1,024 points | 757,601.5 | 988.5 | 766.42× faster |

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
