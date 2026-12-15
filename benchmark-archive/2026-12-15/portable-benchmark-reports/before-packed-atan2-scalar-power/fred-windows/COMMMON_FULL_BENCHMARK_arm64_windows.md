# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 13:30 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1852/1997**
Median nvarray vs NumPy: **2.24× faster** · Average nvarray vs NumPy: **3.76× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| minimum **NumPy wins** | 1,024 elements | 502.0 | 2,075.7 | 4.13× slower |
| maximum **NumPy wins** | 1,024 elements | 513.3 | 1,937.8 | 3.78× slower |
| argmin **NumPy wins** | 1,024 elements | 1,199.5 | 4,038.5 | 3.37× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,510.0 | 3.28× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,490.0 | 3.24× slower |
| argmax **NumPy wins** | 1,024 elements | 1,196.0 | 3,431.0 | 2.87× slower |
| Array method: max **NumPy wins** | 1,024 elements | 515.6 | 1,404.7 | 2.72× slower |
| Array method: min **NumPy wins** | 1,024 elements | 511.6 | 1,373.0 | 2.68× slower |
| fmax **NumPy wins** | 1,024 elements | 534.0 | 1,374.0 | 2.57× slower |
| fmin.different **NumPy wins** | 1,024 elements | 499.5 | 1,218.5 | 2.44× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 900.0 | 2,170.0 | 2.41× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,180.0 | 2.40× slower |
| trunc **NumPy wins** | 1,024 elements | 454.0 | 1,066.0 | 2.35× slower |
| rint **NumPy wins** | 1,024 elements | 447.0 | 1,042.5 | 2.33× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 420.0 | 970.0 | 2.31× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 975.0 | 2.22× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 450.0 | 980.0 | 2.18× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,740.0 | 2.12× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,300.0 | 2.09× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,655.0 | 2.04× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 870.0 | 1,770.0 | 2.03× slower |
| fmin **NumPy wins** | 1,024 elements | 533.0 | 1,078.0 | 2.02× slower |
| right shift **NumPy wins** | 1,024 elements | 531.5 | 1,059.4 | 1.99× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,270.0 | 1.90× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 810.0 | 1,530.0 | 1.89× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 563.8 | 1,048.0 | 1.86× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 810.0 | 1,500.0 | 1.85× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,830.0 | 1.83× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,585.0 | 4,670.0 | 1.81× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 4,300.0 | 1.79× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 665.0 | 1,150.0 | 1.73× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 400.0 | 690.0 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,566.0 | 16,328.5 | 1.71× slower |
| ptp **NumPy wins** | 1,024 elements | 1,601.5 | 2,724.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,845.5 | 6,428.0 | 1.67× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,575.0 | 4,225.0 | 1.64× slower |
| isfinite **NumPy wins** | 1,024 elements | 424.0 | 690.5 | 1.63× slower |
| isinf **NumPy wins** | 1,024 elements | 437.0 | 700.0 | 1.60× slower |
| isnan **NumPy wins** | 1,024 elements | 434.5 | 693.5 | 1.60× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 960.0 | 1,500.0 | 1.56× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,250.0 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 4,250.0 | 1.49× slower |
| copysign **NumPy wins** | 1,024 elements | 722.5 | 1,076.0 | 1.49× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,250.0 | 1.49× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,394.8 | 2,073.8 | 1.49× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| left shift **NumPy wins** | 1,024 elements | 512.6 | 735.6 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 926.8 | 1,325.1 | 1.43× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,633.0 | 6,477.5 | 1.40× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,520.4 | 2,123.2 | 1.40× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,650.0 | 1.38× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 475.0 | 650.0 | 1.37× slower |
| amax **NumPy wins** | 1,024 elements | 992.1 | 1,352.0 | 1.36× slower |
| divmod **NumPy wins** | 1,024 elements | 7,890.9 | 10,720.0 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 785.0 | 1,060.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,504.1 | 10,127.5 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,006.2 | 1,355.8 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| amin **NumPy wins** | 1,024 elements | 993.4 | 1,332.1 | 1.34× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 549.3 | 724.8 | 1.32× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,400.0 | 1.31× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,168.5 | 10,652.0 | 1.30× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,414.2 | 1,839.6 | 1.30× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,419.9 | 1,840.2 | 1.30× slower |
| true divide **NumPy wins** | 1,024 elements | 503.8 | 651.5 | 1.29× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,840.5 | 15,279.0 | 1.29× slower |
| divide **NumPy wins** | 1,024 elements | 501.9 | 647.4 | 1.29× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 3,400.0 | 1.28× slower |
| sign **NumPy wins** | 1,024 elements | 954.6 | 1,213.6 | 1.27× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,438.4 | 1,824.5 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 17,650.0 | 1.25× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 670.0 | 830.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,300.0 | 17,700.0 | 1.24× slower |
| signbit **NumPy wins** | 1,024 elements | 402.0 | 497.0 | 1.24× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 670.0 | 820.0 | 1.22× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 670.0 | 820.0 | 1.22× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,421.9 | 1,734.6 | 1.22× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,906.2 | 2,320.8 | 1.22× slower |
| logical not **NumPy wins** | 1,024 elements | 675.3 | 815.9 | 1.21× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,390.0 | 16,150.0 | 1.21× slower |
| round **NumPy wins** | 1,024 elements | 831.1 | 1,002.0 | 1.21× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,922.2 | 2,306.0 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,190.0 | 2,620.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 17,500.0 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 875.0 | 1,036.0 | 1.18× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,454.6 | 1,718.5 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,100.0 | 17,500.0 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,450.0 | 1.15× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,260.0 | 2,570.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,785.0 | 14,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,400.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 626.9 | 704.8 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,515.0 | 13,960.0 | 1.12× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,450.0 | 1.11× slower |
| bitwise or **NumPy wins** | 1,024 elements | 478.2 | 529.0 | 1.11× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 483.3 | 527.7 | 1.09× slower |
| bitwise and **NumPy wins** | 1,024 elements | 484.8 | 527.8 | 1.09× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 750.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,850.0 | 14,700.0 | 1.06× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 421.6 | 447.3 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 9,700.0 | 1.05× slower |
| invert **NumPy wins** | 1,024 elements | 426.5 | 447.3 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 428.1 | 447.2 | 1.04× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 446.1 | 463.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 430.5 | 447.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 443.8 | 457.1 | 1.03× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 14,577.5 | 14,987.5 | 1.03× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 10,140.0 | 10,390.0 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,014.7 | 1,036.2 | 1.02× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 446.0 | 453.1 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,600.0 | 1.01× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,088.5 | 2,112.5 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 449.2 | 454.3 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 9,300.0 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 453.0 | 457.9 | 1.01× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 437.4 | 440.7 | 1.01× slower |
| operator.xor **NumPy wins** | 1,024 elements | 514.7 | 518.5 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 514.0 | 516.4 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 14,600.0 | same speed |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,700.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.6 | 51.6 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| integer operator.bitwise or | 1,024 elements, int64 | 517.3 | 516.2 | 1.00× faster |
| round.decimals | 1,024 elements | 2,141.0 | 2,135.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.1 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 197.1 | 194.6 | 1.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 14,600.0 | 1.01× faster |
| Array method: tolist | 3 elements | 100.2 | 98.5 | 1.02× faster |
| integer operator.invert | 1,024 elements, int64 | 449.2 | 441.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,100.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,100.0 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,460.0 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 470.6 | 455.7 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.2 | 78.2 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 1,560.0 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 430.0 | 412.8 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,500.0 | 1.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,800.0 | 1.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 9,200.0 | 1.05× faster |
| integer abs | 1,024 elements, int64 | 437.4 | 413.0 | 1.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 2,165.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 207.7 | 194.5 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,800.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,800.0 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 478.6 | 440.1 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 480.4 | 440.1 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 483.2 | 440.8 | 1.10× faster |
| integer operator.greater | 1,024 elements, int64 | 482.9 | 440.0 | 1.10× faster |
| integer operator.less | 1,024 elements, int64 | 485.4 | 440.1 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,744.5 | 45,991.0 | 1.10× faster |
| integer operator.absolute | 1,024 elements, int64 | 449.5 | 406.5 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,197.0 | 50,411.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.5 | 1.12× faster |
| count nonzero | 1,024 elements | 584.0 | 519.5 | 1.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,400.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,600.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,500.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 136.5 | 1.14× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,750.0 | 1.15× faster |
| integer operator.not equal | 1,024 elements, int64 | 505.7 | 440.3 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.0 | 2,230.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,536.0 | 9,967.3 | 1.16× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 3,100.0 | 1.16× faster |
| Array method: transpose | 3 elements | 172.0 | 147.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 171.5 | 146.5 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,400.0 | 1.18× faster |
| pow | 1,024 elements | 6,835.0 | 5,785.9 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 1,150.0 | 1.18× faster |
| power | 1,024 elements | 6,842.2 | 5,779.8 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 3,460.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| hypot | 1,024 elements | 3,046.7 | 2,515.4 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 2,720.0 | 1.21× faster |
| exp | 1,024 elements | 2,298.5 | 1,888.5 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 4,100.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 2,000.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,200.0 | 2,590.0 | 1.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 1,250.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.1 | 109.9 | 1.25× faster |
| Array method: ravel | 3 elements | 97.7 | 78.3 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.7 | 78.3 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,200.0 | 20,140.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,245.0 | 20,130.0 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 3,620.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,708.0 | 1,334.5 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 700.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,550.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,510.0 | 1.29× faster |
| subtract | 3 elements | 248.8 | 192.4 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,095.0 | 20,100.0 | 1.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,085.0 | 20,090.0 | 1.30× faster |
| multiply | 3 elements | 247.7 | 190.6 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,875.0 | 4,510.0 | 1.30× faster |
| add | 3 elements | 248.3 | 190.6 | 1.30× faster |
| fromiter | 1,024 elements | 13,613.5 | 10,443.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,698.5 | 39,655.5 | 1.30× faster |
| log | 1,024 elements | 3,147.0 | 2,409.0 | 1.31× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,430.0 | 1.31× faster |
| pow | 3 elements | 268.5 | 204.6 | 1.31× faster |
| power | 3 elements | 268.6 | 204.6 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,540.0 | 20,170.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,340.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,141.0 | 35,714.5 | 1.32× faster |
| clip | 1,024 elements | 1,957.1 | 1,482.5 | 1.32× faster |
| float64 | scalar 1,024 | 103.0 | 78.0 | 1.32× faster |
| bincount | 1,024 elements | 1,536.0 | 1,158.5 | 1.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 9,200.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,735.0 | 20,150.0 | 1.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 9,100.0 | 1.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 1,030.0 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.7 | 1,011.4 | 1.34× faster |
| frombuffer.writable | 3 elements | 158.0 | 118.0 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,960.0 | 20,130.0 | 1.34× faster |
| mod | 3 elements | 268.7 | 200.5 | 1.34× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| nvarray | 3 elements | 119.3 | 88.5 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,165.0 | 20,120.0 | 1.35× faster |
| zeros | 1,024 elements | 231.3 | 171.2 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 185.0 | 1.35× faster |
| remainder | 3 elements | 269.5 | 199.3 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,500.0 | 9,200.0 | 1.36× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 3,305.0 | 1.37× faster |
| zeros | 3 elements | 119.3 | 86.9 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,950.0 | 1,400.0 | 1.39× faster |
| log2 | 1,024 elements | 3,122.0 | 2,240.5 | 1.39× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| frombuffer | 1,024 elements | 165.0 | 118.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 280.0 | 200.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 499.9 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 9,200.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 519.0 | 370.1 | 1.40× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| nvarray | 1,024 elements | 231.4 | 163.8 | 1.41× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,290.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 9,400.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 9,400.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 8,900.0 | 1.42× faster |
| empty | 3 elements | 119.7 | 84.5 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 11,110.0 | 1.42× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,550.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 525.5 | 368.6 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| frombuffer | 3 elements | 165.5 | 116.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,675.0 | 10,975.0 | 1.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 175.0 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 420.0 | 1.43× faster |
| isneginf | 1,024 elements | 1,318.5 | 922.0 | 1.43× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 7,910.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,050.0 | 9,100.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,475.0 | 3,120.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 8,850.0 | 1.44× faster |
| Array method: reshape | 3 elements | 136.9 | 95.3 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 170.5 | 118.5 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 9,100.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,700.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,500.0 | 1.44× faster |
| divide | 3 elements | 242.5 | 167.6 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,202.1 | 1,521.6 | 1.45× faster |
| floor divide | 3 elements | 270.7 | 186.9 | 1.45× faster |
| true divide | 3 elements | 242.7 | 167.4 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 550.0 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,920.0 | 10,920.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,500.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| mod | 1,024 elements | 7,497.7 | 5,119.4 | 1.46× faster |
| remainder | 1,024 elements | 7,497.8 | 5,116.1 | 1.47× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 300.0 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 985.0 | 670.0 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 500.0 | 340.0 | 1.47× faster |
| arctan | 1,024 elements | 3,596.0 | 2,438.5 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,150.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,500.0 | 1.49× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.5 | 174.9 | 1.49× faster |
| fromiter | 3 elements | 366.0 | 245.5 | 1.49× faster |
| 2D vector component-wise multiplication | pre-existing rows | 258.1 | 172.1 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,500.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 500.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| random.seed | seed value | 1,435.0 | 953.0 | 1.51× faster |
| 3D vector addition | pre-existing rows | 262.1 | 173.9 | 1.51× faster |
| 2D vector addition | pre-existing rows | 260.6 | 172.8 | 1.51× faster |
| interp | 1,024 elements | 4,785.0 | 3,155.0 | 1.52× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.0 | 300.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| floor | 1,024 elements | 423.9 | 276.4 | 1.53× faster |
| ceil | 1,024 elements | 422.9 | 275.5 | 1.54× faster |
| square | 3 elements | 260.5 | 169.0 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 660.0 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 1,190.0 | 1.55× faster |
| 3D vector subtraction | pre-existing rows | 275.7 | 177.7 | 1.55× faster |
| trunc | 3 elements | 256.5 | 165.0 | 1.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| equal | 1,024 elements | 590.1 | 376.6 | 1.57× faster |
| empty | 1,024 elements | 141.4 | 90.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| less | 1,024 elements | 592.4 | 376.6 | 1.57× faster |
| not equal | 1,024 elements | 592.5 | 376.6 | 1.57× faster |
| 2D vector subtraction | pre-existing rows | 276.3 | 175.6 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,406.0 | 16,141.5 | 1.57× faster |
| less equal | 1,024 elements | 593.5 | 377.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,000.0 | 1.58× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,490.0 | 1.58× faster |
| greater | 1,024 elements | 595.2 | 377.4 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| greater equal | 1,024 elements | 593.9 | 375.5 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 7,900.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,280.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,200.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 8,200.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| copysign | 3 elements | 274.0 | 172.5 | 1.59× faster |
| fmin | 3 elements | 285.5 | 179.5 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| array | 3 elements | 221.5 | 139.1 | 1.59× faster |
| negative | 1,024 elements | 420.5 | 263.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| concatenate | 3 elements | 440.5 | 275.0 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,795.7 | 2,365.8 | 1.60× faster |
| abs | 1,024 elements | 425.2 | 264.6 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,400.0 | 1.61× faster |
| absolute | 1,024 elements | 425.8 | 264.8 | 1.61× faster |
| ndim | 3 elements | 152.0 | 94.5 | 1.61× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 3,830.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| vecdot | 1,024 elements | 874.5 | 541.5 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| expm1 | 1,024 elements | 3,015.0 | 1,866.0 | 1.62× faster |
| ndim | 1,024 elements | 153.0 | 94.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 7,650.0 | 1.62× faster |
| var | 3 elements | 4,583.5 | 2,826.5 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 225.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 7,900.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 5,900.0 | 1.63× faster |
| squeeze | 1 × 3 | 248.5 | 152.5 | 1.63× faster |
| fmax | 3 elements | 283.0 | 173.5 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 6,100.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 7,600.0 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.5 | 147.4 | 1.63× faster |
| var | 1,024 elements | 5,466.5 | 3,342.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,100.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| fabs | 3 elements | 260.0 | 158.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| prod | 1,024 elements | 2,153.5 | 1,305.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,450.0 | 3,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 7,800.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 810.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 5,750.0 | 1.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,720.0 | 1,030.0 | 1.67× faster |
| Array method: copy | 3 elements | 164.3 | 98.2 | 1.67× faster |
| subtract | 1,024 elements | 493.7 | 295.0 | 1.67× faster |
| diagonal | 1 × 3 | 451.5 | 269.5 | 1.68× faster |
| add | 1,024 elements | 496.6 | 295.2 | 1.68× faster |
| diagonal | 32 × 32 | 453.5 | 269.5 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| Array method: flatten | 3 elements | 165.4 | 97.8 | 1.69× faster |
| empty like | 3 elements | 205.5 | 121.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 7,360.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 1,948.7 | 1,147.5 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 500.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 500.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,450.0 | 3,200.0 | 1.70× faster |
| log1p | 1,024 elements | 4,863.0 | 2,851.5 | 1.71× faster |
| multiply | 1,024 elements | 503.4 | 294.5 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 730.0 | 1.71× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 252.2 | 147.1 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,400.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,400.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| arange | 1,024 elements | 454.6 | 264.4 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| ones | 1,024 elements | 717.4 | 416.8 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| atleast 1d | 3 elements | 227.5 | 132.0 | 1.72× faster |
| arcsin | 1,024 elements | 4,235.0 | 2,456.0 | 1.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,625.0 | 17,180.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,600.1 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,600.1 | 1.73× faster |
| arctan | 3 elements | 258.5 | 149.5 | 1.73× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 185.0 | 1.73× faster |
| atleast 1d | 1,024 elements | 227.5 | 131.5 | 1.73× faster |
| expm1 | 3 elements | 257.0 | 148.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| flip | 3 elements | 343.0 | 197.0 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 580.0 | 1.74× faster |
| fmin.different | 3 elements | 256.0 | 147.0 | 1.74× faster |
| rint | 3 elements | 247.5 | 142.0 | 1.74× faster |
| exp | 3 elements | 250.5 | 143.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 455.0 | 260.0 | 1.75× faster |
| flip | 1,024 elements | 343.0 | 196.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 399.9 | 1.75× faster |
| integer not equal | 3 elements, int64 | 250.1 | 142.7 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,700.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,700.0 | 1.75× faster |
| sinh | 3 elements | 258.5 | 147.0 | 1.76× faster |
| logical xor | 3 elements | 248.0 | 140.8 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,900.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,950.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 17,150.0 | 1.77× faster |
| integer equal | 3 elements, int64 | 251.8 | 142.5 | 1.77× faster |
| left shift | 3 elements | 245.7 | 139.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer less equal | 3 elements, int64 | 252.3 | 142.4 | 1.77× faster |
| integer less | 3 elements, int64 | 252.9 | 142.3 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| square | 1,024 elements | 451.0 | 253.5 | 1.78× faster |
| degrees | 3 elements | 229.0 | 128.5 | 1.78× faster |
| less | 3 elements | 254.7 | 142.8 | 1.78× faster |
| right shift | 3 elements | 246.5 | 138.2 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| isposinf | 1,024 elements | 1,643.0 | 920.5 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| bitwise or | 3 elements | 249.3 | 139.2 | 1.79× faster |
| integer greater | 3 elements, int64 | 256.0 | 142.7 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,700.0 | 1.79× faster |
| logical or | 3 elements | 254.8 | 141.9 | 1.80× faster |
| integer pow | 3 elements, int64 | 251.6 | 140.1 | 1.80× faster |
| less equal | 3 elements | 257.2 | 143.0 | 1.80× faster |
| rad2deg | 3 elements | 231.2 | 128.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| bitwise and | 3 elements | 248.1 | 137.8 | 1.80× faster |
| deg2rad | 3 elements | 228.3 | 126.5 | 1.80× faster |
| greater | 3 elements | 256.5 | 142.1 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,805.0 | 8,750.0 | 1.81× faster |
| bitwise xor | 3 elements | 248.4 | 137.5 | 1.81× faster |
| equal | 3 elements | 257.5 | 142.5 | 1.81× faster |
| log | 3 elements | 258.5 | 143.0 | 1.81× faster |
| not equal | 3 elements | 256.9 | 142.0 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 256.8 | 141.9 | 1.81× faster |
| arcsinh | 3 elements | 263.0 | 145.0 | 1.81× faster |
| full | 1,024 elements | 658.0 | 362.5 | 1.82× faster |
| size | 3 elements | 182.5 | 100.5 | 1.82× faster |
| integer remainder | 3 elements, int64 | 252.8 | 139.2 | 1.82× faster |
| integer mod | 3 elements, int64 | 252.7 | 139.1 | 1.82× faster |
| radians | 3 elements | 229.0 | 125.7 | 1.82× faster |
| log2 | 3 elements | 261.5 | 143.5 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 395.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 775.0 | 425.0 | 1.82× faster |
| size | 1,024 elements | 182.5 | 100.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| log10 | 3 elements | 265.0 | 144.5 | 1.83× faster |
| log1p | 3 elements | 271.5 | 148.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| integer power | 3 elements, int64 | 256.7 | 139.6 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| arcsin | 3 elements | 269.5 | 146.0 | 1.85× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,075.0 | 3,830.0 | 1.85× faster |
| operator.divmod | 3 elements | 561.3 | 303.8 | 1.85× faster |
| Array method: flatten | 1,024 elements | 336.4 | 181.8 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 250.6 | 135.1 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| 3D vector component-wise division | pre-existing rows | 272.3 | 146.1 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,850.0 | 1.86× faster |
| Array method: astype | 3 elements | 207.8 | 111.4 | 1.87× faster |
| sin out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| Array method: copy | 1,024 elements | 338.6 | 181.2 | 1.87× faster |
| integer add | 3 elements, int64 | 250.6 | 134.0 | 1.87× faster |
| integer multiply | 3 elements, int64 | 251.8 | 134.3 | 1.87× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,840.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| isinf | 3 elements | 249.5 | 133.0 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 271.5 | 144.1 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,280.0 | 4,390.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 810.0 | 1.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,756.5 | 928.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| bincount | 3 elements | 275.0 | 144.5 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,763.5 | 925.0 | 1.91× faster |
| signbit | 3 elements | 249.0 | 130.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| unique | 1,024 elements | 12,300.5 | 6,431.4 | 1.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| sin out | 512 elements | 2,730.0 | 1,420.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| concatenate | 1,024 elements | 885.0 | 460.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer add | 1,024 elements, int64 | 486.8 | 252.1 | 1.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,240.0 | 17,210.0 | 1.93× faster |
| arctan2 | 1,024 elements | 8,675.4 | 4,489.5 | 1.93× faster |
| isscalar | 3 elements | 435.5 | 225.0 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 488.1 | 251.8 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| isscalar | 1,024 elements | 441.5 | 227.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,350.0 | 2,750.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| logical and | 3 elements | 253.9 | 130.2 | 1.95× faster |
| linspace: dtype=float64 | 512 samples | 3,305.0 | 1,690.0 | 1.96× faster |
| isfinite | 3 elements | 255.5 | 130.5 | 1.96× faster |
| ceil | 3 elements | 229.3 | 117.0 | 1.96× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 1,770.0 | 1.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,565.0 | 17,110.0 | 1.96× faster |
| isnan | 3 elements | 261.0 | 133.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,040.0 | 9,180.0 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,086.9 | 1,569.3 | 1.97× faster |
| floor | 3 elements | 230.6 | 117.1 | 1.97× faster |
| where | 1,024 elements | 1,108.4 | 559.1 | 1.98× faster |
| greater equal | 3 elements | 282.0 | 142.2 | 1.98× faster |
| integer divmod | 3 elements, int64 | 569.5 | 286.9 | 1.99× faster |
| log10 | 1,024 elements | 4,725.5 | 2,378.5 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 120.5 | 1.99× faster |
| hypot | 3 elements | 251.3 | 125.7 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,700.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 399.9 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,450.0 | 4,700.0 | 2.01× faster |
| array split | 1,024 elements | 3,842.5 | 1,908.5 | 2.01× faster |
| sinh | 1,024 elements | 4,940.5 | 2,451.0 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 565.0 | 280.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,900.0 | 2.02× faster |
| repeat | 1,024 elements | 1,659.0 | 820.0 | 2.02× faster |
| full like | 1,024 elements | 807.5 | 399.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,314.5 | 649.5 | 2.02× faster |
| arange | 3 elements | 269.9 | 133.3 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,314.7 | 649.3 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 1,180.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,880.0 | 1,420.0 | 2.03× faster |
| round.decimals | 3 elements | 1,462.0 | 718.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,600.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,150.0 | 7,400.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 7,600.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,400.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,520.0 | 2.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 4,500.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| atleast 2d | 3 elements | 393.5 | 191.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 4,600.0 | 2.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,175.0 | 2,990.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,600.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,350.0 | 2.07× faster |
| copy | 3 elements | 312.5 | 151.0 | 2.07× faster |
| arccos | 3 elements | 233.7 | 112.6 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,935.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,600.0 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 7,300.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 940.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,610.0 | 2.09× faster |
| minimum | 3 elements | 252.7 | 120.9 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| arctan2 | 3 elements | 267.5 | 127.8 | 2.09× faster |
| atleast 2d | 1,024 elements | 402.0 | 191.5 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,333.9 | 635.2 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| normalize | 1,024 elements | 1,901.1 | 904.5 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 263.9 | 125.5 | 2.10× faster |
| around.decimals | 3 elements | 1,470.0 | 698.0 | 2.11× faster |
| cos | 3 elements | 232.9 | 110.5 | 2.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 185.0 | 2.11× faster |
| ones like | 1,024 elements | 936.0 | 444.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| maximum | 3 elements | 254.0 | 120.3 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| tan | 3 elements | 236.1 | 111.4 | 2.12× faster |
| result type | 1,024 elements | 143.5 | 67.7 | 2.12× faster |
| result type | 3 elements | 143.6 | 67.7 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,650.0 | 2.12× faster |
| operator.floordiv | 3 elements | 279.3 | 131.6 | 2.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 1,060.0 | 2.12× faster |
| integer multiply | 1,024 elements, int64 | 786.9 | 370.7 | 2.12× faster |
| sin | 3 elements | 236.9 | 111.6 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| integer operator.remainder | 3 elements, int64 | 265.3 | 124.8 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 506.2 | 237.8 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 295.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,450.0 | 2.14× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 580.0 | 2.14× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| shape | 1,024 elements | 167.0 | 78.0 | 2.14× faster |
| copy | 1,024 elements | 499.0 | 233.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| bitwise not | 3 elements | 228.7 | 106.7 | 2.14× faster |
| operator.right shift | 3 elements | 274.8 | 128.2 | 2.14× faster |
| shape | 3 elements | 169.0 | 78.5 | 2.15× faster |
| integer negative | 3 elements, int64 | 227.8 | 105.8 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| bitwise invert | 3 elements | 228.9 | 106.2 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 3,160.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| split | 1,024 elements | 4,285.0 | 1,976.0 | 2.17× faster |
| invert | 3 elements | 230.2 | 106.1 | 2.17× faster |
| integer positive | 3 elements, int64 | 230.2 | 106.0 | 2.17× faster |
| logical not | 3 elements | 230.1 | 105.9 | 2.17× faster |
| operator.left shift | 3 elements | 276.6 | 127.0 | 2.18× faster |
| integer absolute | 3 elements, int64 | 229.8 | 105.4 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.8 | 126.8 | 2.18× faster |
| operator.xor | 3 elements | 277.1 | 126.8 | 2.19× faster |
| cos | 1,024 elements | 2,842.4 | 1,299.4 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.subtract | 1,024 elements, int64 | 520.3 | 237.8 | 2.19× faster |
| positive | 3 elements | 231.1 | 105.6 | 2.19× faster |
| linalg.norm | 1,024 elements | 1,210.5 | 552.8 | 2.19× faster |
| array split | 3 elements | 3,282.5 | 1,499.0 | 2.19× faster |
| integer abs | 3 elements, int64 | 231.1 | 105.4 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,275.0 | 4,220.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| integer operator.add | 3 elements, int64 | 264.3 | 119.9 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.6 | 126.8 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| integer operator.less equal | 3 elements, int64 | 282.4 | 127.4 | 2.22× faster |
| sign | 3 elements | 233.0 | 104.9 | 2.22× faster |
| integer operator.not equal | 3 elements, int64 | 281.3 | 126.6 | 2.22× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,300.0 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 282.4 | 126.9 | 2.23× faster |
| integer operator.multiply | 3 elements, int64 | 263.6 | 118.3 | 2.23× faster |
| integer minimum | 3 elements, int64 | 249.4 | 111.7 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 284.3 | 126.8 | 2.24× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,300.0 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 286.8 | 127.0 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 286.5 | 126.8 | 2.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| indices | 32 × 32 | 2,262.5 | 1,000.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 750.0 | 2.27× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 4,000.0 | 2.27× faster |
| integer operator.multiply | 1,024 elements, int64 | 807.0 | 354.4 | 2.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,600.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 248.8 | 109.2 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 810.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,815.0 | 4,720.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| bool | scalar 1,024 | 177.0 | 77.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 4,000.0 | 2.30× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,155.0 | 3,100.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 304.0 | 131.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| transpose | 16 × 64 | 276.5 | 119.5 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 434.1 | 187.3 | 2.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 565.0 | 2.32× faster |
| integer operator.subtract | 3 elements, int64 | 278.1 | 119.9 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 1,325.0 | 2.32× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 4,000.0 | 2.33× faster |
| unravel index | 3 elements | 502.5 | 216.0 | 2.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,950.0 | 2.33× faster |
| transpose | 1 × 3 | 279.5 | 120.0 | 2.33× faster |
| abs | 3 elements | 232.7 | 99.9 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 233.3 | 100.1 | 2.33× faster |
| sqrt | 3 elements | 226.1 | 97.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 699.9 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| count nonzero | 3 elements | 220.5 | 94.5 | 2.33× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| arcsinh | 1,024 elements | 6,719.5 | 2,855.0 | 2.35× faster |
| array equiv | 1,024 elements | 1,486.5 | 631.5 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,550.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 234.1 | 99.3 | 2.36× faster |
| split | 3 elements | 3,736.0 | 1,583.0 | 2.36× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,600.0 | 2.36× faster |
| absolute | 3 elements | 235.8 | 99.8 | 2.36× faster |
| Array method: all | 1,024 elements | 1,135.9 | 480.7 | 2.36× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,550.0 | 650.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| bool | scalar 3 | 183.0 | 76.5 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| array equal | 1,024 elements | 1,322.5 | 550.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,200.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 240.4 | 100.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,400.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 6,200.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,035.0 | 1,670.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,150.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 699.9 | 2.43× faster |
| column stack | 1,024 elements | 2,232.0 | 918.5 | 2.43× faster |
| 2D vector unary plus | pre-existing rows | 243.9 | 100.2 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 240.1 | 98.4 | 2.44× faster |
| negative | 3 elements | 235.4 | 96.4 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,755.0 | 1,535.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,850.0 | 2,800.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 443.1 | 180.7 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 6,980.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 630.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| isclose | 1,024 elements | 10,645.5 | 4,315.5 | 2.47× faster |
| nonzero | 3 elements | 384.0 | 155.5 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 240.5 | 97.1 | 2.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,400.0 | 2.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 4,800.0 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 243.6 | 98.2 | 2.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 244.8 | 97.8 | 2.50× faster |
| frombuffer.offset | 3 elements | 333.0 | 133.0 | 2.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 4,700.0 | 2.51× faster |
| fliplr | 3 elements | 262.0 | 104.0 | 2.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| linspace: dtype=int64 | 512 samples | 4,110.0 | 1,630.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| Array protocol: iter | 1,024 int64 elements | 19,364.0 | 7,647.3 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 150.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,663.0 | 7,718.1 | 2.55× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 415.0 | 2.55× faster |
| take | 1,024 elements | 2,458.0 | 961.5 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,600.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,650.0 | 2.57× faster |
| Array method: max | 3 elements | 387.0 | 150.6 | 2.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,445.0 | 2,895.0 | 2.57× faster |
| fliplr | 1,024 elements | 266.5 | 103.5 | 2.57× faster |
| Array method: min | 3 elements | 388.0 | 150.2 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 342.5 | 132.5 | 2.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,200.0 | 2.59× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 3,790.0 | 2.59× faster |
| tan | 1,024 elements | 3,717.5 | 1,434.4 | 2.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,300.0 | 2.63× faster |
| array equiv | 3 elements | 1,052.5 | 399.5 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| reshape | 1,024 elements | 448.0 | 169.5 | 2.64× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| diag | 32 elements | 967.0 | 363.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 610.0 | 2.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,600.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| divmod | 3 elements | 596.1 | 222.1 | 2.68× faster |
| intp | scalar 3 | 200.0 | 74.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Array method: prod | 3 elements | 439.5 | 163.5 | 2.69× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,160.0 | 4,520.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 690.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 560.0 | 2.71× faster |
| 3D vector negation | pre-existing rows | 249.1 | 91.7 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.9 | 187.2 | 2.73× faster |
| integer divide | 1,024 elements, int64 | 1,728.8 | 631.7 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,550.0 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.3 | 187.0 | 2.75× faster |
| int64 | scalar 1,024 | 205.0 | 74.5 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.3 | 184.2 | 2.75× faster |
| integer true divide | 1,024 elements, int64 | 1,739.8 | 631.3 | 2.76× faster |
| 2D vector negation | pre-existing rows | 252.1 | 91.4 | 2.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.0 | 185.5 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,350.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| int64 | scalar 3 | 206.5 | 74.5 | 2.77× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.4 | 184.9 | 2.78× faster |
| allclose | 1,024 elements | 11,744.5 | 4,220.0 | 2.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.5 | 185.2 | 2.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 780.0 | 280.0 | 2.79× faster |
| matmul | 1,024 elements | 910.4 | 326.8 | 2.79× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,000.0 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,954.0 | 693.0 | 2.82× faster |
| Output reuse: less | 8 × 3, float64 | 395.0 | 140.0 | 2.82× faster |
| Array method: any | 3 elements | 721.0 | 255.0 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.8 | 189.7 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.8 | 187.1 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| squared distance | 1,024 elements | 1,358.8 | 479.0 | 2.84× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 1,015.0 | 2.84× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,800.0 | 2.84× faster |
| Array method: sum | 1,024 elements | 590.8 | 207.7 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| array equal | 3 elements | 901.0 | 316.5 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.1 | 188.9 | 2.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,715.0 | 4,790.0 | 2.86× faster |
| column stack | 3 elements | 1,247.5 | 435.0 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,280.0 | 4,630.0 | 2.87× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 4,200.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| diag | 3 elements | 742.0 | 258.5 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 538.0 | 187.2 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,000.0 | 2.88× faster |
| sin | 1,024 elements | 4,107.9 | 1,426.2 | 2.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,761.5 | 611.0 | 2.88× faster |
| where(condition): 2d | 512 × 2 | 4,240.0 | 1,470.0 | 2.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.6 | 186.7 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.8 | 187.1 | 2.89× faster |
| vstack | 1,024 elements | 1,869.0 | 646.5 | 2.89× faster |
| random.rand | 3 elements | 399.0 | 138.0 | 2.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.9 | 179.4 | 2.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,250.0 | 2.89× faster |
| reshape | 3 elements | 446.5 | 154.0 | 2.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.7 | 175.1 | 2.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 770.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 530.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 585.5 | 200.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 439.7 | 149.4 | 2.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 800.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.5 | 90.0 | 2.95× faster |
| outer | 1,024 elements | 7,380.5 | 2,500.5 | 2.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 421.4 | 142.7 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D vector addition | existing row, tuple as right operand | 420.5 | 142.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,345.0 | 4,485.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,310.0 | 4,470.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.0 | 177.9 | 2.98× faster |
| matmul | 3 elements | 467.8 | 156.8 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 543.1 | 182.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,440.0 | 4,500.0 | 2.99× faster |
| Array method: astype | 1,024 elements | 636.0 | 212.6 | 2.99× faster |
| eye | 2 × 2 | 731.5 | 244.5 | 2.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.2 | 140.9 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,020.0 | 1,340.0 | 3.00× faster |
| eye | 32 × 32 | 1,045.0 | 347.5 | 3.01× faster |
| vstack | 3 elements | 1,332.0 | 441.0 | 3.02× faster |
| 2D vector addition | existing row, tuple as left operand | 424.4 | 140.5 | 3.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 437.2 | 144.4 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 925.0 | 305.0 | 3.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 500.0 | 3.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 610.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,775.0 | 4,485.0 | 3.07× faster |
| 3D vector addition | existing row, tuple as right operand | 440.0 | 143.1 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 438.5 | 142.4 | 3.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.0 | 610.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 210.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 899.9 | 3.11× faster |
| Arguments: take clip | 512 × 3, float64 | 3,680.0 | 1,180.0 | 3.12× faster |
| 3D vector addition | existing row, tuple as left operand | 442.5 | 141.6 | 3.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.3 | 142.2 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| operator.matmul | 1,024 elements | 901.5 | 287.0 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| trace | 32 × 32 | 724.5 | 230.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.1 | 141.8 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| diff | 1,024 elements | 1,578.5 | 494.5 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 490.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 382.3 | 119.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,925.0 | 4,320.0 | 3.22× faster |
| Arguments: reshape copy | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,550.0 | 3.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 730.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,980.0 | 4,320.0 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 385.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,080.0 | 4,330.0 | 3.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.2 | 135.6 | 3.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.8 | 144.0 | 3.26× faster |
| Arguments: unique equal nan | 512 elements | 7,685.0 | 2,360.0 | 3.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,600.0 | 3.26× faster |
| broadcast arrays | 3 elements | 822.5 | 251.5 | 3.27× faster |
| diff | 3 elements | 1,260.5 | 385.0 | 3.27× faster |
| broadcast arrays | 1,024 elements | 823.5 | 251.5 | 3.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,260.0 | 690.0 | 3.28× faster |
| integer true divide | 3 elements, int64 | 535.0 | 163.1 | 3.28× faster |
| determinant | 32 × 32 | 6,431.1 | 1,958.5 | 3.28× faster |
| integer divide | 3 elements, int64 | 533.6 | 162.5 | 3.28× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.2 | 143.8 | 3.28× faster |
| linalg.det | 32 × 32 | 6,432.3 | 1,953.8 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| trace | 1 × 3 | 726.5 | 218.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| inner | 1,024 elements | 949.0 | 284.5 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| ravel multi index | 3 elements | 618.5 | 184.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,282.2 | 1,272.6 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 439.4 | 130.2 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 468.3 | 138.5 | 3.38× faster |
| arccos | 1,024 elements | 4,359.3 | 1,285.9 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| dot | 1,024 elements | 825.3 | 242.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,745.0 | 510.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 510.0 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,525.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| positive | 1,024 elements | 645.0 | 186.9 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 460.0 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,610.0 | 1,330.0 | 3.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,700.0 | 490.0 | 3.47× faster |
| distance | 1,024 elements | 1,792.0 | 516.2 | 3.47× faster |
| nonzero | 1,024 elements | 2,944.5 | 847.5 | 3.47× faster |
| rollaxis | 16 × 64 | 510.5 | 146.5 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,130.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 699.9 | 200.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 680.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,895.0 | 540.0 | 3.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,900.0 | 3.51× faster |
| empty like | 1,024 elements | 415.0 | 118.0 | 3.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.2 | 132.1 | 3.53× faster |
| integer operator.matmul | 3 elements, int64 | 477.7 | 135.2 | 3.53× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| rollaxis | 1 × 3 | 522.5 | 146.5 | 3.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| vecdot | 3 elements | 437.5 | 122.0 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 1,980.0 | 3.59× faster |
| all | 1,024 elements | 1,567.4 | 436.4 | 3.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,180.0 | 3.59× faster |
| take | 3 elements | 623.5 | 173.5 | 3.59× faster |
| stack | 1,024 elements | 1,886.7 | 524.9 | 3.59× faster |
| identity | 32 × 32 | 1,359.0 | 378.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 700.0 | 3.64× faster |
| moveaxis | 1 × 3 | 1,734.0 | 475.5 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| moveaxis | 16 × 64 | 1,730.5 | 470.5 | 3.68× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 930.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,850.0 | 3.72× faster |
| flatnonzero | 3 elements | 763.5 | 205.0 | 3.72× faster |
| flatnonzero | 1,024 elements | 3,354.5 | 899.0 | 3.73× faster |
| cross | 1,024 × 3 | 16,679.0 | 4,465.4 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 750.0 | 200.0 | 3.75× faster |
| where | 3 elements | 489.7 | 129.9 | 3.77× faster |
| squared length | 1,024 elements | 866.1 | 229.6 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,665.0 | 440.0 | 3.78× faster |
| full | 3 elements | 485.0 | 128.0 | 3.79× faster |
| meshgrid | two 32-element vectors | 6,980.5 | 1,836.5 | 3.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,650.0 | 2,800.0 | 3.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,405.0 | 1,680.0 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| full like | 3 elements | 623.0 | 163.0 | 3.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,245.0 | 8,160.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,685.0 | 1,220.0 | 3.84× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,545.0 | 1,440.0 | 3.85× faster |
| identity | 2 × 2 | 1,053.0 | 272.5 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| broadcast to | 1,024 elements | 1,479.5 | 382.5 | 3.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,424.0 | 1,143.0 | 3.87× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,840.0 | 7,190.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| degrees | 1,024 elements | 1,210.8 | 311.9 | 3.88× faster |
| interp.unordered | 1,024 elements | 41,857.5 | 10,778.0 | 3.88× faster |
| broadcast shapes | 3 elements | 817.0 | 210.0 | 3.89× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,525.0 | 8,100.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| rad2deg | 1,024 elements | 1,214.9 | 311.3 | 3.90× faster |
| integer operator.true divide | 3 elements, int64 | 558.3 | 143.0 | 3.90× faster |
| operator.matmul | 3 elements | 460.5 | 117.5 | 3.92× faster |
| Array protocol: repr | 1,024 int64 elements | 15,706.0 | 3,993.9 | 3.93× faster |
| broadcast to | 3 elements | 1,488.5 | 378.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,150.0 | 799.9 | 3.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 650.0 | 3.94× faster |
| interp.unordered | 3 elements | 640.5 | 162.0 | 3.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 460.0 | 3.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,935.0 | 740.0 | 3.97× faster |
| stack | 3 elements | 1,345.5 | 339.1 | 3.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 340.0 | 3.97× faster |
| broadcast shapes | 1,024 elements | 826.5 | 208.0 | 3.97× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 150.0 | 4.00× faster |
| unique: return index | 512 elements | 13,205.0 | 3,300.0 | 4.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,710.0 | 7,140.0 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 550.0 | 4.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 525.0 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 850.0 | 210.0 | 4.05× faster |
| searchsorted | 3 elements | 599.5 | 148.0 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 380.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,320.0 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,140.0 | 280.0 | 4.07× faster |
| std | 1,024 elements | 5,853.0 | 1,426.5 | 4.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,150.0 | 4.12× faster |
| interp | 3 elements | 631.0 | 153.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.0 | 1,320.0 | 4.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| repeat | 3 elements | 579.5 | 139.0 | 4.17× faster |
| Array method: sum | 3 elements | 375.4 | 90.0 | 4.17× faster |
| Array method: mean | 1,024 elements | 1,532.5 | 365.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,266.5 | 1,009.0 | 4.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 500.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Array method: all | 3 elements | 639.2 | 149.3 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| ix  | 1,024 elements | 1,462.2 | 340.1 | 4.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 630.0 | 4.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,133.2 | 259.8 | 4.36× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,640.0 | 375.0 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| hstack | 1,024 elements | 1,447.0 | 326.5 | 4.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 750.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 314.3 | 70.5 | 4.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 500.0 | 4.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 750.0 | 4.47× faster |
| ix  | 3 elements | 1,463.9 | 327.3 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,041.0 | 230.0 | 4.53× faster |
| inner | 3 elements | 521.5 | 115.0 | 4.53× faster |
| expand dims | 3 elements | 1,042.0 | 229.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 4,400.0 | 4.59× faster |
| argmin | 3 elements | 667.0 | 144.0 | 4.63× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 4,400.0 | 4.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 299.9 | 4.67× faster |
| ravel multi index | 1,024 elements | 3,665.0 | 781.0 | 4.69× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 700.0 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,970.0 | 630.0 | 4.71× faster |
| fabs | 1,024 elements | 1,541.5 | 325.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 305.0 | 4.79× faster |
| argmax | 3 elements | 663.0 | 138.5 | 4.79× faster |
| Array method: any | 1,024 elements | 1,216.0 | 252.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,040.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,910.0 | 2,040.0 | 4.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 450.0 | 4.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 460.0 | 4.89× faster |
| meshgrid | two 3-element vectors | 6,341.5 | 1,294.0 | 4.90× faster |
| argsort | 3 elements, non-monotonic | 763.5 | 154.5 | 4.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,245.0 | 450.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| around | 3 elements | 677.5 | 135.5 | 5.00× faster |
| sum | 1,024 elements | 1,095.3 | 218.2 | 5.02× faster |
| zeros like | 1,024 elements | 869.3 | 170.8 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 450.0 | 5.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=bool | 8 elements | 775.0 | 150.0 | 5.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.0 | 180.0 | 5.19× faster |
| Output reuse: logical xor | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 920.0 | 175.0 | 5.26× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,920.0 | 550.0 | 5.31× faster |
| Array method: mean | 3 elements | 1,312.0 | 247.0 | 5.31× faster |
| array | 1,024 elements | 20,975.5 | 3,942.4 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,880.0 | 5,190.0 | 5.37× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,020.0 | 5,210.0 | 5.38× faster |
| zeros like: dtype=int | 512 elements | 920.0 | 170.0 | 5.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| 3D vector dot product | pre-existing rows | 392.8 | 72.5 | 5.42× faster |
| zeros like: dtype=float | 8 elements | 760.0 | 140.0 | 5.43× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,220.0 | 5,150.0 | 5.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,280.0 | 5,150.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 590.0 | 5.50× faster |
| dot | 3 elements | 400.6 | 72.4 | 5.53× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,905.0 | 4,660.0 | 5.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,965.0 | 4,670.0 | 5.56× faster |
| 2D vector dot product | pre-existing rows | 397.0 | 71.4 | 5.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| argwhere | 1,024 elements | 3,998.4 | 711.1 | 5.62× faster |
| radians | 1,024 elements | 1,211.6 | 215.4 | 5.62× faster |
| deg2rad | 1,024 elements | 1,214.8 | 214.9 | 5.65× faster |
| round | 3 elements | 609.4 | 107.6 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,730.0 | 4,640.0 | 5.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,900.0 | 4,640.0 | 5.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 440.0 | 5.83× faster |
| ones like | 3 elements | 750.0 | 127.5 | 5.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| ones | 3 elements | 527.3 | 89.2 | 5.91× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 250.0 | 5.92× faster |
| zeros like: dtype=int | 8 elements | 770.0 | 130.0 | 5.92× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 140.0 | 5.93× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| random.uniform | 3 elements | 1,081.5 | 180.0 | 6.01× faster |
| Arguments: interp period | 8 elements | 5,870.0 | 970.0 | 6.05× faster |
| unique: return index | 8 elements | 2,730.0 | 450.0 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 140.0 | 6.07× faster |
| Output reuse: prod | 8 × 3, float64 | 1,155.0 | 190.0 | 6.08× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,540.0 | 910.0 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,970.0 | 3,435.0 | 6.10× faster |
| diagflat | 32 elements | 2,560.0 | 417.0 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,540.0 | 410.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,560.0 | 410.0 | 6.24× faster |
| Arguments: unique options | 512 elements | 20,585.0 | 3,280.0 | 6.28× faster |
| cumsum | 3 elements | 872.5 | 137.5 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 185.0 | 6.59× faster |
| isneginf | 3 elements | 834.5 | 126.5 | 6.60× faster |
| outer | 3 elements | 1,213.5 | 183.0 | 6.63× faster |
| hstack | 3 elements | 957.1 | 143.7 | 6.66× faster |
| tile | 1,024 elements | 2,122.0 | 317.5 | 6.68× faster |
| mean | 1,024 elements | 1,808.5 | 270.0 | 6.70× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 270.0 | 6.70× faster |
| prod | 3 elements | 885.5 | 129.5 | 6.84× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 470.0 | 6.85× faster |
| ptp | 3 elements | 1,332.0 | 192.5 | 6.92× faster |
| interp.periodic | 3 elements | 5,534.0 | 796.5 | 6.95× faster |
| clip | 3 elements | 1,177.8 | 168.6 | 6.99× faster |
| zeros like | 3 elements | 690.1 | 98.7 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| squared length | 3 elements | 435.7 | 62.2 | 7.00× faster |
| 3D vector squared length | pre-existing rows | 434.4 | 62.0 | 7.01× faster |
| diagflat | 3 elements | 2,230.5 | 312.0 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 433.5 | 60.5 | 7.17× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| any | 3 elements | 1,167.0 | 162.0 | 7.20× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,085.0 | 25,445.0 | 7.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 140.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,710.0 | 1,720.0 | 7.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,650.0 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,460.0 | 1,650.0 | 7.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| indices | 2 × 2 | 1,508.0 | 198.0 | 7.62× faster |
| cumprod | 3 elements | 821.9 | 105.6 | 7.78× faster |
| amin | 3 elements | 854.0 | 107.5 | 7.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 160.0 | 8.00× faster |
| amax | 3 elements | 864.1 | 107.3 | 8.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,215.0 | 150.0 | 8.10× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 210.0 | 8.29× faster |
| Arguments: index memoryview | 8 × 3, float64 | 995.0 | 120.0 | 8.29× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 360.0 | 8.31× faster |
| isposinf | 3 elements | 1,052.0 | 122.5 | 8.59× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| linspace: retstep=True | 8 samples | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 878.6 | 101.3 | 8.67× faster |
| roll | 1,024 elements | 3,876.5 | 446.5 | 8.68× faster |
| linspace | 1,024 elements | 3,170.9 | 356.6 | 8.89× faster |
| linspace: endpoint=False | 8 samples | 2,420.0 | 270.0 | 8.96× faster |
| squared distance | 3 elements | 681.5 | 75.6 | 9.01× faster |
| 3D vector squared distance | pre-existing rows | 679.3 | 74.9 | 9.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,885.0 | 860.0 | 9.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| distance | 3 elements | 1,087.5 | 116.7 | 9.32× faster |
| 3D vector distance | pre-existing rows | 1,075.3 | 115.2 | 9.33× faster |
| 2D vector distance | pre-existing rows | 1,078.4 | 114.6 | 9.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D vector squared distance | pre-existing rows | 677.6 | 71.5 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| nansum | 3 elements, finite/NaN | 2,211.5 | 231.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,240.0 | 230.0 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 470.0 | 9.79× faster |
| linalg.norm | 3 elements | 779.1 | 78.5 | 9.92× faster |
| 3D vector length (norm) | pre-existing rows | 780.7 | 78.5 | 9.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 250.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 650.0 | 10.08× faster |
| any | 1,024 elements | 1,635.0 | 162.0 | 10.09× faster |
| 2D vector length (norm) | pre-existing rows | 780.7 | 76.9 | 10.15× faster |
| all | 3 elements | 1,075.0 | 105.5 | 10.19× faster |
| random.randint | 3 elements | 2,364.5 | 231.0 | 10.24× faster |
| determinant | 3 × 3 | 1,402.1 | 135.8 | 10.32× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,760.0 | 170.0 | 10.35× faster |
| mean | 3 elements | 1,574.5 | 151.5 | 10.39× faster |
| linalg.det | 3 × 3 | 1,443.2 | 136.2 | 10.60× faster |
| Output reuse: mean | 8 × 3, float64 | 2,215.0 | 200.0 | 11.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| tile | 3 elements | 1,700.5 | 143.5 | 11.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| unique: return counts | 8 elements | 4,800.0 | 390.0 | 12.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,215.0 | 420.0 | 12.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| argwhere | 3 elements | 1,338.1 | 106.7 | 12.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 150.0 | 12.73× faster |
| nanmax | 3 elements, finite/NaN | 1,563.5 | 121.5 | 12.87× faster |
| nanmin | 3 elements, finite/NaN | 1,579.0 | 122.5 | 12.89× faster |
| normalize | 3 elements | 1,207.1 | 93.4 | 12.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| roll | 3 elements | 3,564.0 | 273.5 | 13.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,690.0 | 205.0 | 13.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,340.0 | 630.0 | 13.24× faster |
| Output reuse: std | 8 × 3, float64 | 5,570.0 | 420.0 | 13.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,650.0 | 500.0 | 13.30× faster |
| 3D vector normalization | pre-existing rows | 1,262.0 | 94.0 | 13.43× faster |
| linspace | 3 elements | 2,430.6 | 179.0 | 13.58× faster |
| 2D vector normalization | pre-existing rows | 1,260.3 | 92.2 | 13.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,250.0 | 515.0 | 14.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| unique: axis=0, return counts | 512 × 2 | 135,855.0 | 9,250.0 | 14.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| Array protocol: contains | 3 int64 elements | 888.2 | 59.3 | 14.98× faster |
| Arguments: unique equal nan | 8 elements | 4,770.0 | 310.0 | 15.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: unique options | 8 elements | 8,360.0 | 535.0 | 15.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| unique: axis=0, return index | 512 × 2 | 145,335.0 | 8,975.0 | 16.19× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,110.0 | 9,295.0 | 16.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,475.0 | 320.0 | 17.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 350.0 | 17.14× faster |
| Arguments: var correction | 8 × 3, float64 | 5,330.0 | 310.0 | 17.19× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 290.0 | 18.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,670.0 | 300.0 | 18.90× faster |
| Arguments: std correction | 8 × 3, float64 | 5,675.0 | 300.0 | 18.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,670.0 | 290.0 | 19.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| std | 3 elements | 4,881.0 | 209.5 | 23.30× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,245.0 | 670.0 | 25.74× faster |
| unique | 3 elements | 5,000.0 | 192.6 | 25.96× faster |
| isclose | 3 elements | 8,045.0 | 272.5 | 29.52× faster |
| unique: axis=0, return index | 8 × 2 | 14,115.0 | 410.0 | 34.43× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,465.0 | 560.0 | 34.76× faster |
| unique: axis=0, return counts | 8 × 2 | 16,020.0 | 420.0 | 38.14× faster |
| allclose | 3 elements | 8,972.5 | 180.5 | 49.71× faster |
| 3D vector cross product | pre-existing rows | 9,688.5 | 102.2 | 94.80× faster |
| cross | 3 elements | 9,794.5 | 100.9 | 97.07× faster |
| Array protocol: repr | 3 int64 elements | 11,237.0 | 86.2 | 130.36× faster |
| coplanar | 4 points | 12,483.0 | 66.5 | 187.71× faster |
| coplanar | 1,024 points | 748,849.5 | 989.0 | 757.18× faster |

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
