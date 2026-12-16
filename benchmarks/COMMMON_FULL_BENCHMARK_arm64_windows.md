# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 17:07 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1841/1997**
Median nvarray vs NumPy: **2.17× faster** · Average nvarray vs NumPy: **3.74× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| maximum **NumPy wins** | 1,024 elements | 488.1 | 2,231.3 | 4.57× slower |
| minimum **NumPy wins** | 1,024 elements | 487.9 | 1,936.4 | 3.97× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 440.0 | 1,490.0 | 3.39× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 450.0 | 1,510.0 | 3.36× slower |
| argmin **NumPy wins** | 1,024 elements | 1,205.0 | 4,034.5 | 3.35× slower |
| argmax **NumPy wins** | 1,024 elements | 1,190.0 | 3,439.0 | 2.89× slower |
| Array method: max **NumPy wins** | 1,024 elements | 498.2 | 1,404.2 | 2.82× slower |
| Array method: min **NumPy wins** | 1,024 elements | 498.6 | 1,375.3 | 2.76× slower |
| fmax **NumPy wins** | 1,024 elements | 535.5 | 1,371.0 | 2.56× slower |
| fmin.different **NumPy wins** | 1,024 elements | 497.0 | 1,209.0 | 2.43× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 900.0 | 2,170.0 | 2.41× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 900.0 | 2,170.0 | 2.41× slower |
| trunc **NumPy wins** | 1,024 elements | 444.5 | 1,066.5 | 2.40× slower |
| rint **NumPy wins** | 1,024 elements | 445.0 | 1,064.5 | 2.39× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 420.0 | 975.0 | 2.32× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 420.0 | 970.0 | 2.31× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,400.0 | 2.29× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 430.0 | 970.0 | 2.26× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,740.0 | 2.12× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 850.0 | 1,750.0 | 2.06× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,660.0 | 2.02× slower |
| fmin **NumPy wins** | 1,024 elements | 534.5 | 1,077.5 | 2.02× slower |
| right shift **NumPy wins** | 1,024 elements | 529.8 | 1,058.0 | 2.00× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,150.0 | 1.95× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 547.3 | 1,046.5 | 1.91× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 660.0 | 1,260.0 | 1.91× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 810.0 | 1,530.0 | 1.89× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 810.0 | 1,500.0 | 1.85× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 390.0 | 690.0 | 1.77× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,520.0 | 1.75× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,100.0 | 1.75× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,593.0 | 16,629.5 | 1.73× slower |
| ptp **NumPy wins** | 1,024 elements | 1,577.5 | 2,713.5 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,140.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,794.5 | 6,429.0 | 1.69× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,200.0 | 1.68× slower |
| isfinite **NumPy wins** | 1,024 elements | 414.0 | 691.5 | 1.67× slower |
| isinf **NumPy wins** | 1,024 elements | 417.0 | 690.0 | 1.65× slower |
| isnan **NumPy wins** | 1,024 elements | 421.5 | 690.5 | 1.64× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,070.0 | 1.58× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,500.0 | 1.55× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,434.2 | 2,171.3 | 1.51× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 4,300.0 | 1.51× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,255.0 | 1.49× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 724.5 | 1,071.0 | 1.48× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,600.0 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 920.8 | 1,323.1 | 1.44× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,590.5 | 6,478.0 | 1.41× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 660.0 | 1.40× slower |
| amax **NumPy wins** | 1,024 elements | 967.6 | 1,357.7 | 1.40× slower |
| left shift **NumPy wins** | 1,024 elements | 526.9 | 731.9 | 1.39× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 521.4 | 720.8 | 1.38× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 770.0 | 1,060.0 | 1.38× slower |
| amin **NumPy wins** | 1,024 elements | 975.4 | 1,335.0 | 1.37× slower |
| divmod **NumPy wins** | 1,024 elements | 7,859.8 | 10,654.0 | 1.36× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,519.9 | 10,102.5 | 1.34× slower |
| random.randint **NumPy wins** | 1,024 elements | 7,972.5 | 10,673.5 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,013.2 | 1,355.9 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 487.8 | 648.2 | 1.33× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 3,500.0 | 1.32× slower |
| divide **NumPy wins** | 1,024 elements | 491.6 | 647.9 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,638.1 | 2,143.5 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,406.3 | 1,839.3 | 1.31× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,409.1 | 1,839.3 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,000.0 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,421.5 | 1,824.5 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,700.0 | 1.27× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,700.0 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,700.0 | 1.26× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 990.0 | 1,240.0 | 1.25× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,406.2 | 1,735.3 | 1.23× slower |
| signbit **NumPy wins** | 1,024 elements | 402.5 | 496.5 | 1.23× slower |
| around **NumPy wins** | 1,024 elements | 875.0 | 1,078.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 17,500.0 | 1.22× slower |
| round **NumPy wins** | 1,024 elements | 821.7 | 1,001.4 | 1.22× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,411.4 | 1,719.5 | 1.22× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 680.0 | 820.0 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,935.1 | 2,332.8 | 1.21× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,920.3 | 2,308.6 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 11,900.0 | 1.20× slower |
| logical not **NumPy wins** | 1,024 elements | 679.5 | 816.4 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,600.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,750.0 | 17,600.0 | 1.19× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,365.0 | 15,940.0 | 1.19× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 680.0 | 810.0 | 1.19× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,230.0 | 2,640.0 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 16,200.0 | 1.17× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 690.0 | 810.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,588.0 | 13,200.5 | 1.14× slower |
| sqrt **NumPy wins** | 1,024 elements | 619.6 | 701.5 | 1.13× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,775.0 | 14,440.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| bitwise and **NumPy wins** | 1,024 elements | 468.5 | 527.2 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,295.0 | 2,580.0 | 1.12× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 473.6 | 531.9 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,525.0 | 14,050.0 | 1.12× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 409.6 | 456.9 | 1.12× slower |
| bitwise or **NumPy wins** | 1,024 elements | 474.9 | 527.4 | 1.11× slower |
| round.decimals **NumPy wins** | 1,024 elements | 2,354.5 | 2,604.0 | 1.11× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 480.0 | 515.7 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,900.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 14,900.0 | 1.07× slower |
| bitwise not **NumPy wins** | 1,024 elements | 420.2 | 448.8 | 1.07× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 482.9 | 515.7 | 1.07× slower |
| invert **NumPy wins** | 1,024 elements | 421.2 | 448.9 | 1.07× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 430.3 | 458.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 76.5 | 81.5 | 1.07× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 423.0 | 449.7 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| operator.xor **NumPy wins** | 1,024 elements | 488.3 | 516.8 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 435.5 | 457.9 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 421.7 | 441.5 | 1.05× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 434.2 | 454.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 438.4 | 453.8 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,150.0 | 20,800.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,600.0 | 14,000.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,020.0 | 1.03× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 431.8 | 443.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.0 | 1.03× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 457.7 | 469.3 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,700.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,810.0 | 9,990.0 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,021.4 | 1,036.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,700.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,823.1 | 6,911.4 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,834.4 | 6,909.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,700.0 | 14,800.0 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,712.0 | 4,723.5 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,718.0 | 6,720.0 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 14,600.0 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,050.0 | 14,000.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.6 | 51.4 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.6 | 51.4 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 10,090.0 | 1.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 5,200.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 5,200.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 7,080.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 11,000.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 8,800.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.1 | 193.9 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,920.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,050.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,450.0 | 6,300.0 | 1.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.2 | 438.7 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,100.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 469.5 | 457.9 | 1.03× faster |
| integer abs | 1,024 elements, int64 | 420.2 | 409.7 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 4,360.0 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 450.6 | 438.5 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,060.0 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 451.5 | 439.3 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,345.0 | 11,030.0 | 1.03× faster |
| Array method: tolist | 3 elements | 101.4 | 98.5 | 1.03× faster |
| integer absolute | 1,024 elements, int64 | 421.8 | 409.7 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 4,230.0 | 1.03× faster |
| integer operator.equal | 1,024 elements, int64 | 453.6 | 439.7 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,330.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 4,380.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,700.0 | 1.03× faster |
| sinh | 1,024 elements | 4,923.5 | 4,760.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 4,410.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 4,020.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.4 | 78.3 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 4,355.0 | 1.04× faster |
| arctan2 | 1,024 elements | 8,832.5 | 8,484.9 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 1,565.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,800.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,400.0 | 13,800.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| log1p | 1,024 elements | 4,861.0 | 4,643.0 | 1.05× faster |
| tan | 1,024 elements | 3,714.8 | 3,548.2 | 1.05× faster |
| arcsin | 1,024 elements | 4,227.5 | 4,030.5 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 461.8 | 439.1 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,080.0 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,800.0 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 2,165.0 | 1.05× faster |
| arctan | 1,024 elements | 3,588.5 | 3,403.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,100.0 | 1.05× faster |
| sin | 1,024 elements | 4,113.4 | 3,881.5 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,900.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,900.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,999.9 | 1.06× faster |
| log2 | 1,024 elements | 3,120.5 | 2,935.5 | 1.06× faster |
| log | 1,024 elements | 3,141.5 | 2,955.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| expm1 | 1,024 elements | 2,958.5 | 2,773.0 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| sin out | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 433.8 | 403.5 | 1.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 650.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 206.3 | 191.4 | 1.08× faster |
| cos | 1,024 elements | 2,840.1 | 2,632.1 | 1.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,854.0 | 12,711.0 | 1.09× faster |
| exp | 1,024 elements | 2,296.5 | 2,097.5 | 1.09× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.4 | 438.8 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,890.0 | 45,065.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| arccos | 1,024 elements | 4,554.2 | 4,084.4 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.5 | 1.12× faster |
| sign | 1,024 elements | 946.6 | 842.2 | 1.12× faster |
| around.decimals | 1,024 elements | 2,387.0 | 2,122.5 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,600.0 | 1.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,450.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,500.0 | 1.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 2,230.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 135.5 | 1.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,305.0 | 1,140.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 3,450.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,324.0 | 49,477.5 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,300.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 175.5 | 150.5 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 3 elements | 174.5 | 149.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 11,617.5 | 9,859.3 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 3,750.0 | 1.20× faster |
| hypot | 1,024 elements | 3,033.5 | 2,517.9 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,125.0 | 2,590.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 2,720.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 1,250.0 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,550.0 | 1.23× faster |
| Output reuse: floor | 512 × 3, float64 | 455.0 | 370.0 | 1.23× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 4,200.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 4,200.0 | 1.24× faster |
| interp.periodic | 1,024 elements | 28,456.5 | 22,983.0 | 1.24× faster |
| count nonzero | 1,024 elements | 577.0 | 466.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.3 | 78.4 | 1.24× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 290.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.4 | 78.4 | 1.24× faster |
| Array method: reshape | 1,024 elements | 136.7 | 109.9 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 280.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 320.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,240.0 | 20,140.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,280.0 | 20,140.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,700.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,050.0 | 3,200.0 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,050.0 | 3,200.0 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 700.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,693.5 | 1,328.5 | 1.27× faster |
| pow | 3 elements | 271.7 | 212.1 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,880.0 | 20,100.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,550.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,693.5 | 36,182.5 | 1.29× faster |
| clip | 1,024 elements | 1,918.6 | 1,484.5 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.0 | 20,090.0 | 1.29× faster |
| power | 3 elements | 272.9 | 211.1 | 1.29× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 4,520.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 4,510.0 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,410.0 | 1.30× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 1,020.0 | 1.30× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 230.0 | 1.30× faster |
| fromiter | 1,024 elements | 13,620.5 | 10,440.5 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,012.5 | 38,949.5 | 1.31× faster |
| subtract | 3 elements | 249.4 | 189.5 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,050.0 | 1.32× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 250.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,700.0 | 20,165.0 | 1.32× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.2 | 1,011.5 | 1.33× faster |
| add | 3 elements | 250.2 | 188.6 | 1.33× faster |
| multiply | 3 elements | 251.5 | 189.1 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,900.0 | 20,160.0 | 1.33× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,120.0 | 20,120.0 | 1.35× faster |
| remainder | 3 elements | 272.6 | 202.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,700.0 | 1.35× faster |
| integer minimum | 1,024 elements, int64 | 509.4 | 376.5 | 1.35× faster |
| zeros | 1,024 elements | 229.1 | 169.1 | 1.35× faster |
| zeros | 3 elements | 119.3 | 88.0 | 1.36× faster |
| bincount | 1,024 elements | 1,572.5 | 1,159.5 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,300.0 | 20,110.0 | 1.36× faster |
| mod | 3 elements | 273.2 | 201.1 | 1.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 8,900.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| nvarray | 3 elements | 119.9 | 87.9 | 1.36× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 270.0 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 9,600.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 8,850.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| isneginf | 1,024 elements | 1,275.0 | 920.5 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 511.1 | 368.7 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,835.0 | 11,410.0 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 9,700.0 | 1.39× faster |
| iterable | 3 elements | 108.0 | 77.5 | 1.39× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 9,400.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 9,300.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,500.0 | 1.40× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,990.0 | 11,360.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 9,300.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 425.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 230.0 | 1.41× faster |
| Array method: reshape | 3 elements | 136.7 | 96.7 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 11,160.0 | 1.41× faster |
| frombuffer.writable | 3 elements | 165.5 | 117.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 9,000.0 | 1.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 600.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 280.0 | 195.0 | 1.44× faster |
| frombuffer | 3 elements | 168.0 | 117.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,475.0 | 3,115.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 9,300.0 | 1.44× faster |
| nvarray | 1,024 elements | 233.1 | 161.7 | 1.44× faster |
| frombuffer | 1,024 elements | 167.5 | 116.0 | 1.44× faster |
| empty | 3 elements | 120.2 | 83.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 550.0 | 1.45× faster |
| Arguments: transpose axes | 512 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| floor divide | 3 elements | 277.0 | 189.5 | 1.46× faster |
| square | 3 elements | 245.0 | 167.5 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 173.0 | 118.0 | 1.47× faster |
| remainder | 1,024 elements | 7,507.5 | 5,119.6 | 1.47× faster |
| mod | 1,024 elements | 7,514.2 | 5,113.3 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 9,050.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 670.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,300.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 580.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| divide | 3 elements | 242.9 | 162.9 | 1.49× faster |
| true divide | 3 elements | 243.1 | 162.8 | 1.49× faster |
| random.seed | seed value | 1,429.0 | 953.5 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 599.9 | 400.0 | 1.50× faster |
| ceil | 1,024 elements | 415.6 | 277.1 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 340.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 399.9 | 1.50× faster |
| floor | 1,024 elements | 422.1 | 280.0 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 261.1 | 173.0 | 1.51× faster |
| 3D vector addition | pre-existing rows | 260.7 | 172.6 | 1.51× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.4 | 172.3 | 1.51× faster |
| interp | 1,024 elements | 4,789.0 | 3,153.5 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| 2D vector addition | pre-existing rows | 259.9 | 170.6 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 171.4 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.7 | 170.0 | 1.53× faster |
| less equal | 1,024 elements | 580.9 | 378.2 | 1.54× faster |
| equal | 1,024 elements | 586.2 | 380.4 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| empty | 1,024 elements | 141.2 | 91.4 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,290.2 | 1,481.3 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 8,400.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,550.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| concatenate | 3 elements | 419.5 | 270.0 | 1.55× faster |
| not equal | 1,024 elements | 589.5 | 379.1 | 1.55× faster |
| greater equal | 1,024 elements | 588.2 | 378.2 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| less | 1,024 elements | 589.0 | 378.4 | 1.56× faster |
| greater | 1,024 elements | 589.5 | 378.7 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| negative | 1,024 elements | 412.9 | 264.1 | 1.56× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 455.0 | 290.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,450.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,750.0 | 8,100.0 | 1.57× faster |
| trunc | 3 elements | 260.0 | 165.0 | 1.58× faster |
| absolute | 1,024 elements | 414.9 | 263.3 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| fromiter | 3 elements | 392.0 | 247.5 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,380.0 | 1.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 650.0 | 1.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| ndim | 1,024 elements | 151.5 | 95.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| array | 3 elements | 219.6 | 138.2 | 1.59× faster |
| ndim | 3 elements | 152.0 | 95.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,100.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,150.0 | 1.59× faster |
| fabs | 3 elements | 251.0 | 157.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 7,950.0 | 1.60× faster |
| abs | 1,024 elements | 423.7 | 265.2 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,910.0 | 1,190.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,100.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 8,100.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 3,100.0 | 1.61× faster |
| copysign | 3 elements | 277.5 | 172.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,800.0 | 1.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 1,020.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| vecdot | 1,024 elements | 889.5 | 546.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,300.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| prod | 1,024 elements | 2,143.0 | 1,307.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| var | 1,024 elements | 5,529.5 | 3,359.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| fmin | 3 elements | 282.0 | 171.0 | 1.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.0 | 146.6 | 1.65× faster |
| subtract | 1,024 elements | 487.9 | 295.5 | 1.65× faster |
| add | 1,024 elements | 490.7 | 296.9 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,944.2 | 2,379.2 | 1.66× faster |
| multiply | 1,024 elements | 489.1 | 294.9 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| empty like | 3 elements | 205.0 | 123.5 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,100.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| var | 3 elements | 4,630.0 | 2,757.5 | 1.68× faster |
| arcsinh | 3 elements | 264.5 | 157.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 3,350.0 | 1.69× faster |
| flip | 1,024 elements | 336.5 | 199.5 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| rint | 3 elements | 243.5 | 144.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.7 | 96.8 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 260.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 7,360.0 | 1.70× faster |
| fmax | 3 elements | 290.5 | 171.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,700.0 | 1.70× faster |
| Arguments: take clip | 8 × 3, float64 | 715.0 | 420.0 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,380.0 | 810.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,500.0 | 1.71× faster |
| radians | 3 elements | 232.4 | 135.7 | 1.71× faster |
| atleast 1d | 1,024 elements | 227.0 | 132.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,500.0 | 1.71× faster |
| arange | 1,024 elements | 457.1 | 266.5 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 6,500.0 | 1.72× faster |
| log1p | 3 elements | 256.5 | 149.5 | 1.72× faster |
| atleast 1d | 3 elements | 226.5 | 132.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 250.7 | 145.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 145.0 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 580.0 | 1.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 730.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| diagonal | 1 × 3 | 460.5 | 266.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| Array method: flatten | 3 elements | 167.3 | 96.4 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,900.0 | 8,000.0 | 1.74× faster |
| squeeze | 1 × 3 | 265.0 | 152.5 | 1.74× faster |
| flip | 3 elements | 346.0 | 199.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,750.0 | 1.74× faster |
| isposinf | 1,024 elements | 1,602.0 | 921.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,660.0 | 17,050.0 | 1.74× faster |
| sinh | 3 elements | 264.5 | 152.0 | 1.74× faster |
| arcsin | 3 elements | 258.5 | 148.5 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,800.0 | 1.74× faster |
| ones | 1,024 elements | 728.1 | 417.0 | 1.75× faster |
| rad2deg | 3 elements | 230.9 | 132.2 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 665.0 | 380.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,016.6 | 1,148.7 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,600.0 | 1.76× faster |
| integer less | 3 elements, int64 | 249.2 | 141.6 | 1.76× faster |
| size | 1,024 elements | 180.5 | 102.5 | 1.76× faster |
| arctan | 3 elements | 262.5 | 149.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 255.0 | 1.76× faster |
| integer less equal | 3 elements, int64 | 249.3 | 141.1 | 1.77× faster |
| square | 1,024 elements | 440.0 | 249.0 | 1.77× faster |
| expm1 | 3 elements | 255.5 | 144.5 | 1.77× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 260.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.0 | 195.0 | 1.77× faster |
| deg2rad | 3 elements | 229.2 | 129.4 | 1.77× faster |
| diagonal | 32 × 32 | 477.5 | 269.5 | 1.77× faster |
| integer not equal | 3 elements, int64 | 251.7 | 141.9 | 1.77× faster |
| integer equal | 3 elements, int64 | 249.1 | 140.4 | 1.77× faster |
| size | 3 elements | 181.0 | 102.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,325.0 | 17,060.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| fmin.different | 3 elements | 256.5 | 143.5 | 1.79× faster |
| degrees | 3 elements | 227.2 | 127.1 | 1.79× faster |
| integer greater equal | 3 elements, int64 | 251.3 | 140.5 | 1.79× faster |
| bitwise and | 3 elements | 247.6 | 138.3 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| integer power | 3 elements, int64 | 251.8 | 140.2 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,900.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.5 | 142.3 | 1.80× faster |
| log10 | 3 elements | 261.0 | 144.5 | 1.81× faster |
| not equal | 3 elements | 256.6 | 141.9 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,810.0 | 8,730.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 254.2 | 140.2 | 1.81× faster |
| equal | 3 elements | 255.7 | 140.9 | 1.81× faster |
| exp | 3 elements | 253.5 | 139.5 | 1.82× faster |
| logical xor | 3 elements | 257.4 | 141.6 | 1.82× faster |
| bitwise or | 3 elements | 249.8 | 137.4 | 1.82× faster |
| less equal | 3 elements | 256.7 | 141.1 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 257.4 | 141.0 | 1.83× faster |
| right shift | 3 elements | 252.6 | 138.3 | 1.83× faster |
| integer greater | 3 elements, int64 | 258.4 | 141.1 | 1.83× faster |
| less | 3 elements | 259.2 | 141.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| operator.divmod | 3 elements | 561.5 | 305.3 | 1.84× faster |
| logical or | 3 elements | 260.0 | 141.0 | 1.84× faster |
| integer mod | 3 elements, int64 | 253.1 | 137.2 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,800.0 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| left shift | 3 elements | 254.8 | 137.9 | 1.85× faster |
| integer remainder | 3 elements, int64 | 252.4 | 136.6 | 1.85× faster |
| greater | 3 elements | 262.3 | 141.9 | 1.85× faster |
| log | 3 elements | 251.5 | 136.0 | 1.85× faster |
| bitwise xor | 3 elements | 254.4 | 137.4 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 820.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 510.0 | 1.86× faster |
| greater equal | 3 elements | 263.5 | 141.3 | 1.86× faster |
| integer add | 1,024 elements, int64 | 470.1 | 251.6 | 1.87× faster |
| Array method: astype | 3 elements | 207.1 | 110.8 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| concatenate | 1,024 elements | 871.5 | 465.5 | 1.87× faster |
| log2 | 3 elements | 258.5 | 138.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,860.0 | 1.88× faster |
| integer add | 3 elements, int64 | 252.1 | 134.2 | 1.88× faster |
| Array method: copy | 1,024 elements | 340.9 | 181.4 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 251.3 | 133.3 | 1.89× faster |
| arctan2 | 3 elements | 278.4 | 147.6 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| signbit | 3 elements | 248.5 | 131.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,850.0 | 1.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,753.5 | 925.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,325.0 | 4,390.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 252.3 | 133.0 | 1.90× faster |
| Array method: flatten | 1,024 elements | 345.1 | 181.9 | 1.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| full | 1,024 elements | 687.0 | 361.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,203.8 | 632.4 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| isnan | 3 elements | 253.0 | 132.0 | 1.92× faster |
| sqrt out | 8 elements | 240.0 | 125.0 | 1.92× faster |
| integer subtract | 1,024 elements, int64 | 479.2 | 249.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,783.0 | 927.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| unique | 1,024 elements | 12,426.0 | 6,437.8 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| isfinite | 3 elements | 257.5 | 133.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| where | 1,024 elements | 1,091.9 | 562.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| array split | 1,024 elements | 3,892.0 | 1,998.0 | 1.95× faster |
| isscalar | 1,024 elements | 441.5 | 226.5 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,275.0 | 17,060.0 | 1.95× faster |
| integer divmod | 3 elements, int64 | 566.9 | 289.2 | 1.96× faster |
| arange | 3 elements | 263.9 | 134.6 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| isinf | 3 elements | 257.0 | 131.0 | 1.96× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,670.0 | 1.96× faster |
| bincount | 3 elements | 278.5 | 141.5 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,040.0 | 9,150.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,800.0 | 1.98× faster |
| logical and | 3 elements | 259.5 | 130.9 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,725.0 | 17,010.0 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 1,190.0 | 1.98× faster |
| normalize | 1,024 elements | 1,935.2 | 973.4 | 1.99× faster |
| hypot | 3 elements | 251.5 | 126.2 | 1.99× faster |
| isscalar | 3 elements | 438.5 | 219.5 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 250.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 165.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,550.0 | 1,775.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,300.2 | 650.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,301.0 | 650.1 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 4,700.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,800.0 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 1,900.0 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 7,500.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,850.0 | 7,800.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 305.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 243.0 | 119.5 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| ceil | 3 elements | 232.3 | 114.1 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,202.8 | 1,571.2 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 7,500.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| operator.floordiv | 3 elements | 267.2 | 130.6 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 7,500.0 | 2.05× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.1 | 127.4 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 7,700.0 | 2.05× faster |
| full like | 1,024 elements | 822.0 | 400.5 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 482.0 | 234.1 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,510.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,450.0 | 7,500.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,900.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| integer minimum | 3 elements, int64 | 252.6 | 122.4 | 2.06× faster |
| floor | 3 elements | 236.1 | 114.4 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.1 | 126.9 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 940.0 | 2.07× faster |
| operator.left shift | 3 elements | 264.3 | 127.2 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,315.1 | 632.9 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 7,550.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 3,940.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| round.decimals | 3 elements | 1,486.0 | 713.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 1,415.0 | 2.08× faster |
| copy | 3 elements | 318.0 | 152.5 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 767.5 | 367.7 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 489.6 | 234.3 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 1,060.0 | 2.09× faster |
| result type | 1,024 elements | 143.3 | 68.4 | 2.10× faster |
| integer operator.equal | 3 elements, int64 | 264.2 | 125.8 | 2.10× faster |
| result type | 3 elements | 143.5 | 68.3 | 2.10× faster |
| operator.right shift | 3 elements | 265.5 | 126.2 | 2.10× faster |
| integer operator.not equal | 3 elements, int64 | 265.9 | 126.3 | 2.11× faster |
| integer operator.greater | 3 elements, int64 | 265.8 | 126.1 | 2.11× faster |
| atleast 2d | 3 elements | 400.5 | 190.0 | 2.11× faster |
| operator.xor | 3 elements | 266.4 | 126.3 | 2.11× faster |
| atleast 2d | 1,024 elements | 400.0 | 189.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 450.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| minimum | 3 elements | 252.4 | 119.1 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 265.9 | 125.4 | 2.12× faster |
| maximum | 3 elements | 253.4 | 119.3 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| integer operator.greater equal | 3 elements, int64 | 268.1 | 126.0 | 2.13× faster |
| integer operator.less equal | 3 elements, int64 | 269.8 | 126.2 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,450.0 | 2.14× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 265.2 | 123.9 | 2.14× faster |
| repeat | 1,024 elements | 1,758.5 | 821.5 | 2.14× faster |
| ones like | 1,024 elements | 957.5 | 445.5 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| shape | 1,024 elements | 167.0 | 77.5 | 2.15× faster |
| copy | 1,024 elements | 516.5 | 238.5 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| shape | 3 elements | 169.0 | 78.0 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 264.7 | 122.0 | 2.17× faster |
| split | 1,024 elements | 4,255.5 | 1,955.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 205.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 4,220.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.9 | 353.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 285.0 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 285.0 | 2.21× faster |
| sin | 3 elements | 237.2 | 107.3 | 2.21× faster |
| arccos | 3 elements | 238.7 | 107.7 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 259.8 | 117.2 | 2.22× faster |
| tan | 3 elements | 236.4 | 106.4 | 2.22× faster |
| integer positive | 1,024 elements, int64 | 415.5 | 187.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| cos | 3 elements | 230.9 | 103.4 | 2.23× faster |
| integer operator.subtract | 3 elements, int64 | 262.8 | 117.6 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| array split | 3 elements | 3,341.5 | 1,494.5 | 2.24× faster |
| integer negative | 3 elements, int64 | 230.0 | 102.6 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 231.4 | 102.7 | 2.25× faster |
| integer operator.add | 3 elements, int64 | 263.7 | 117.0 | 2.25× faster |
| bitwise invert | 3 elements | 230.4 | 102.2 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 385.0 | 170.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| transpose | 1 × 3 | 275.5 | 121.5 | 2.27× faster |
| integer maximum | 3 elements, int64 | 249.4 | 109.8 | 2.27× faster |
| invert | 3 elements | 232.2 | 102.2 | 2.27× faster |
| positive | 3 elements | 233.7 | 102.8 | 2.27× faster |
| bitwise not | 3 elements | 232.2 | 102.1 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 1,600.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| sign | 3 elements | 237.6 | 103.9 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| bool | scalar 1,024 | 177.5 | 77.5 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,770.0 | 4,690.0 | 2.30× faster |
| logical not | 3 elements | 239.7 | 104.3 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 231.0 | 100.2 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| unravel index | 3 elements | 501.0 | 216.5 | 2.31× faster |
| transpose | 16 × 64 | 282.0 | 121.5 | 2.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 560.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 1,310.0 | 2.34× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.5 | 129.0 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,840.0 | 780.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,136.9 | 481.6 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 233.3 | 98.8 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,500.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,550.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| integer absolute | 3 elements, int64 | 237.9 | 100.2 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| count nonzero | 3 elements | 219.0 | 92.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 233.8 | 98.1 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| abs | 3 elements | 233.0 | 97.0 | 2.40× faster |
| sqrt | 3 elements | 225.2 | 93.7 | 2.40× faster |
| split | 3 elements | 3,740.5 | 1,556.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,670.0 | 2.42× faster |
| array equal | 1,024 elements | 1,337.0 | 552.5 | 2.42× faster |
| bool | scalar 3 | 184.0 | 76.0 | 2.42× faster |
| frombuffer.offset | 1,024 elements | 323.5 | 133.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 6,100.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| column stack | 1,024 elements | 2,213.0 | 909.0 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,730.0 | 1,530.0 | 2.44× faster |
| array equiv | 1,024 elements | 1,501.0 | 615.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,150.0 | 2.44× faster |
| absolute | 3 elements | 236.5 | 96.9 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 440.1 | 180.2 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,350.0 | 2,600.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,150.0 | 6,200.0 | 2.44× faster |
| indices | 32 × 32 | 2,440.0 | 997.5 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 6,990.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| isclose | 1,024 elements | 10,624.5 | 4,303.5 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 390.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,100.0 | 2.48× faster |
| Array method: min | 3 elements | 378.5 | 152.4 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 150.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 241.7 | 96.6 | 2.50× faster |
| negative | 3 elements | 237.5 | 94.7 | 2.51× faster |
| take | 1,024 elements | 2,466.0 | 983.0 | 2.51× faster |
| frombuffer.offset | 3 elements | 337.5 | 134.5 | 2.51× faster |
| 3D vector unary plus | pre-existing rows | 244.9 | 97.5 | 2.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,610.0 | 2.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 610.0 | 2.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,345.0 | 2,890.0 | 2.54× faster |
| Array method: max | 3 elements | 379.6 | 149.2 | 2.54× faster |
| divmod | 3 elements | 581.2 | 228.1 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 715.0 | 280.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 245.6 | 96.0 | 2.56× faster |
| nonzero | 3 elements | 396.0 | 154.5 | 2.56× faster |
| fliplr | 1,024 elements | 270.5 | 105.5 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 246.8 | 95.8 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 246.1 | 95.2 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 244.7 | 93.7 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,800.0 | 4,510.0 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,075.0 | 410.0 | 2.62× faster |
| allclose | 1,024 elements | 11,859.0 | 4,520.5 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,291.0 | 7,349.3 | 2.62× faster |
| fliplr | 3 elements | 276.5 | 105.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,587.0 | 7,422.6 | 2.64× faster |
| intp | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 17,850.0 | 6,750.0 | 2.64× faster |
| reshape | 1,024 elements | 444.5 | 168.0 | 2.65× faster |
| int64 | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 700.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| empty like | 1,024 elements | 325.0 | 121.0 | 2.69× faster |
| integer true divide | 1,024 elements, int64 | 1,692.9 | 629.7 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| integer divide | 1,024 elements, int64 | 1,699.1 | 629.7 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| array equiv | 3 elements | 1,056.0 | 389.0 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.5 | 185.4 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.8 | 187.3 | 2.74× faster |
| diag | 32 elements | 968.0 | 352.5 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.2 | 185.7 | 2.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 590.0 | 2.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.8 | 183.6 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 145.0 | 2.76× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 550.0 | 2.76× faster |
| int64 | scalar 3 | 206.0 | 74.5 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| matmul | 1,024 elements | 903.6 | 326.3 | 2.77× faster |
| 3D vector negation | pre-existing rows | 249.3 | 90.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 582.2 | 208.9 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.7 | 183.6 | 2.79× faster |
| Array method: prod | 3 elements | 475.5 | 170.5 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,701.7 | 609.8 | 2.79× faster |
| intp | scalar 3 | 208.5 | 74.5 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,335.0 | 4,760.0 | 2.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 235.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.4 | 184.9 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,255.0 | 1,510.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,100.0 | 2.82× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 1,010.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.9 | 188.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 935.0 | 330.0 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,120.0 | 4,620.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.2 | 189.0 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,900.0 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.0 | 90.5 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.8 | 179.7 | 2.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.0 | 188.0 | 2.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.2 | 187.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 580.5 | 203.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 255.0 | 89.1 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| Array method: any | 3 elements | 729.0 | 254.0 | 2.87× faster |
| diag | 3 elements | 739.0 | 257.0 | 2.88× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| array equal | 3 elements | 923.0 | 319.5 | 2.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 537.7 | 185.1 | 2.90× faster |
| unravel index | 1,024 elements | 2,034.0 | 700.0 | 2.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.4 | 177.3 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 540.1 | 185.4 | 2.91× faster |
| outer | 1,024 elements | 7,232.0 | 2,481.5 | 2.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 770.0 | 2.92× faster |
| column stack | 3 elements | 1,255.5 | 427.5 | 2.94× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,900.0 | 3,700.0 | 2.95× faster |
| eye | 2 × 2 | 717.5 | 243.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,255.0 | 4,480.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,320.0 | 4,500.0 | 2.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.4 | 179.5 | 2.96× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 790.0 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,255.0 | 4,470.0 | 2.97× faster |
| squared distance | 1,024 elements | 1,445.4 | 486.9 | 2.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.4 | 180.4 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| random.rand | 3 elements | 413.5 | 139.0 | 2.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 440.0 | 147.7 | 2.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 413.5 | 137.9 | 3.00× faster |
| vstack | 1,024 elements | 1,877.5 | 626.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| eye | 32 × 32 | 1,038.5 | 345.5 | 3.01× faster |
| reshape | 3 elements | 465.5 | 154.5 | 3.01× faster |
| matmul | 3 elements | 474.2 | 157.3 | 3.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| Array method: astype | 1,024 elements | 645.7 | 213.5 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,050.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,900.0 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 910.0 | 300.0 | 3.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 750.0 | 3.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 422.9 | 139.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| operator.matmul | 1,024 elements | 891.5 | 291.5 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.6 | 136.9 | 3.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,690.0 | 550.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 2,050.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,740.0 | 4,470.0 | 3.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 605.0 | 3.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,865.0 | 605.0 | 3.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.6 | 134.8 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,050.0 | 3.10× faster |
| 2D vector addition | existing row, tuple as right operand | 421.7 | 136.1 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 490.0 | 3.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,160.0 | 1,340.0 | 3.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.4 | 137.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| diff | 1,024 elements | 1,547.0 | 494.5 | 3.13× faster |
| Arguments: take clip | 512 × 3, float64 | 3,695.0 | 1,180.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,480.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D vector addition | existing row, tuple as left operand | 426.1 | 135.5 | 3.14× faster |
| trace | 32 × 32 | 717.0 | 227.5 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 3D vector addition | existing row, tuple as right operand | 437.5 | 138.3 | 3.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 440.2 | 139.1 | 3.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.1 | 140.2 | 3.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 740.0 | 3.18× faster |
| around.decimals | 3 elements | 2,208.5 | 695.0 | 3.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 431.2 | 135.6 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.0 | 138.7 | 3.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 485.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,805.0 | 4,310.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,200.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,875.0 | 4,320.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,875.0 | 4,320.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,230.0 | 690.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.4 | 139.0 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.0 | 1,360.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 385.0 | 118.7 | 3.24× faster |
| linalg.det | 32 × 32 | 6,344.6 | 1,955.7 | 3.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.3 | 128.0 | 3.24× faster |
| Arguments: unique equal nan | 512 elements | 7,690.0 | 2,370.0 | 3.24× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 200.0 | 3.25× faster |
| trace | 1 × 3 | 702.0 | 216.0 | 3.25× faster |
| integer divide | 3 elements, int64 | 532.1 | 163.7 | 3.25× faster |
| determinant | 32 × 32 | 6,323.3 | 1,940.6 | 3.26× faster |
| 3D vector addition | existing row, tuple as left operand | 447.2 | 137.1 | 3.26× faster |
| vstack | 3 elements | 1,386.5 | 424.5 | 3.27× faster |
| broadcast arrays | 1,024 elements | 820.0 | 250.0 | 3.28× faster |
| integer true divide | 3 elements, int64 | 532.9 | 162.4 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| diff | 3 elements | 1,284.0 | 389.0 | 3.30× faster |
| broadcast arrays | 3 elements | 823.0 | 249.0 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 560.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 520.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise xor | 3 elements | 500.0 | 150.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,242.2 | 1,271.4 | 3.34× faster |
| meshgrid | two 32-element vectors | 7,001.0 | 2,096.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,850.0 | 2,050.0 | 3.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.5 | 130.2 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 380.0 | 3.37× faster |
| ravel multi index | 3 elements | 611.0 | 180.0 | 3.39× faster |
| integer operator.matmul | 3 elements, int64 | 464.5 | 136.7 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,755.0 | 515.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| positive | 1,024 elements | 642.5 | 187.8 | 3.42× faster |
| rollaxis | 16 × 64 | 510.5 | 148.5 | 3.44× faster |
| rollaxis | 1 × 3 | 511.0 | 148.5 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,270.0 | 1,530.0 | 3.44× faster |
| dot | 1,024 elements | 831.2 | 241.1 | 3.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,340.0 | 3.45× faster |
| flatnonzero | 3 elements | 730.0 | 211.0 | 3.46× faster |
| inner | 1,024 elements | 954.0 | 275.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,250.0 | 1,800.0 | 3.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 480.0 | 3.48× faster |
| distance | 1,024 elements | 1,795.9 | 515.8 | 3.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 460.0 | 3.50× faster |
| nonzero | 1,024 elements | 2,964.0 | 846.0 | 3.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,990.0 | 3.53× faster |
| moveaxis | 16 × 64 | 1,679.0 | 475.0 | 3.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.0 | 675.0 | 3.54× faster |
| vecdot | 3 elements | 450.0 | 127.0 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,985.0 | 1,120.0 | 3.56× faster |
| moveaxis | 1 × 3 | 1,676.5 | 471.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| take | 3 elements | 635.0 | 178.0 | 3.57× faster |
| cross | 1,024 × 3 | 16,762.0 | 4,689.9 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,830.0 | 1,070.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,180.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| all | 1,024 elements | 1,576.3 | 436.2 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| where | 3 elements | 483.1 | 132.7 | 3.64× faster |
| stack | 1,024 elements | 1,914.1 | 525.1 | 3.65× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.0 | 940.0 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| flatnonzero | 1,024 elements | 3,327.5 | 902.5 | 3.69× faster |
| identity | 32 × 32 | 1,380.0 | 373.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| squared length | 1,024 elements | 857.0 | 230.2 | 3.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| full like | 3 elements | 627.5 | 167.0 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,460.0 | 3.78× faster |
| integer operator.true divide | 3 elements, int64 | 544.9 | 143.7 | 3.79× faster |
| operator.matmul | 3 elements | 465.0 | 122.5 | 3.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,360.0 | 1,670.0 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 215.0 | 3.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,399.5 | 1,153.5 | 3.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,655.0 | 1,220.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 796.5 | 208.0 | 3.83× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 430.0 | 3.84× faster |
| degrees | 1,024 elements | 1,205.7 | 311.4 | 3.87× faster |
| rad2deg | 1,024 elements | 1,206.0 | 311.4 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| identity | 2 × 2 | 1,061.0 | 272.5 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| full | 3 elements | 494.5 | 126.5 | 3.91× faster |
| broadcast shapes | 3 elements | 813.5 | 208.0 | 3.91× faster |
| Array protocol: repr | 1,024 int64 elements | 15,786.0 | 4,021.2 | 3.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 460.0 | 3.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| stack | 3 elements | 1,334.0 | 337.2 | 3.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 740.0 | 3.96× faster |
| interp.unordered | 3 elements | 645.0 | 162.5 | 3.97× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,150.0 | 2,800.0 | 3.98× faster |
| unique: return index | 512 elements | 13,035.0 | 3,270.0 | 3.99× faster |
| std | 1,024 elements | 5,945.5 | 1,487.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,325.0 | 1,330.0 | 4.00× faster |
| broadcast to | 1,024 elements | 1,506.5 | 375.0 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 530.0 | 4.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| broadcast to | 3 elements | 1,496.5 | 367.5 | 4.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 380.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,390.0 | 1,320.0 | 4.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 540.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,650.0 | 400.0 | 4.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 699.9 | 4.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 615.0 | 4.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 270.0 | 4.15× faster |
| searchsorted | 3 elements | 612.0 | 147.5 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| Array method: sum | 3 elements | 377.7 | 90.6 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 510.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| interp | 3 elements | 654.0 | 155.0 | 4.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 450.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,291.0 | 1,012.5 | 4.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| repeat | 3 elements | 601.5 | 141.5 | 4.25× faster |
| Array method: all | 3 elements | 642.6 | 150.9 | 4.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 510.0 | 4.29× faster |
| ix  | 1,024 elements | 1,481.8 | 344.6 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,740.0 | 630.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,132.6 | 259.8 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 375.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 3 elements | 1,461.0 | 329.9 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| Array method: mean | 1,024 elements | 1,684.5 | 379.5 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 314.0 | 70.4 | 4.46× faster |
| argmin | 3 elements | 669.5 | 149.0 | 4.49× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,370.0 | 750.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| expand dims | 3 elements | 1,030.5 | 229.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,225.0 | 6,920.0 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,390.0 | 750.0 | 4.52× faster |
| expand dims | 1,024 elements | 1,036.5 | 229.0 | 4.53× faster |
| argmax | 3 elements | 675.0 | 149.0 | 4.53× faster |
| interp.unordered | 1,024 elements | 48,584.0 | 10,692.5 | 4.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 720.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,655.0 | 6,880.0 | 4.60× faster |
| hstack | 1,024 elements | 1,494.4 | 321.0 | 4.66× faster |
| ravel multi index | 1,024 elements | 3,696.5 | 793.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,985.0 | 5,965.0 | 4.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Array method: any | 1,024 elements | 1,214.0 | 253.0 | 4.80× faster |
| fabs | 1,024 elements | 1,544.0 | 321.5 | 4.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 600.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| meshgrid | two 3-element vectors | 6,317.5 | 1,305.0 | 4.84× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,880.0 | 2,040.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,040.0 | 4.85× faster |
| inner | 3 elements | 518.0 | 106.5 | 4.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,655.0 | 5,890.0 | 4.87× faster |
| around | 3 elements | 662.0 | 136.0 | 4.87× faster |
| sum | 1,024 elements | 1,089.6 | 219.2 | 4.97× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 185.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,280.0 | 450.0 | 5.07× faster |
| argsort | 3 elements, non-monotonic | 778.5 | 153.0 | 5.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,240.0 | 440.0 | 5.09× faster |
| zeros like | 1,024 elements | 870.1 | 170.8 | 5.09× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 145.0 | 5.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 450.0 | 5.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,885.0 | 560.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,245.0 | 5,215.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector dot product | pre-existing rows | 388.8 | 74.1 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| array | 1,024 elements | 20,979.5 | 3,994.1 | 5.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,280.0 | 5,170.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D vector dot product | pre-existing rows | 383.6 | 71.8 | 5.34× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,730.0 | 5,160.0 | 5.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,815.0 | 5,170.0 | 5.38× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,210.0 | 4,680.0 | 5.39× faster |
| Array method: mean | 3 elements | 1,373.0 | 254.5 | 5.39× faster |
| Output reuse: amin | 8 × 3, float64 | 1,295.0 | 240.0 | 5.40× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,420.0 | 4,680.0 | 5.43× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 470.0 | 5.49× faster |
| dot | 3 elements | 406.4 | 74.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| argwhere | 1,024 elements | 3,974.7 | 712.6 | 5.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,920.0 | 4,630.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,170.0 | 4,630.0 | 5.65× faster |
| radians | 1,024 elements | 1,203.8 | 212.6 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,202.5 | 212.2 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| round | 3 elements | 620.2 | 108.8 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,255.0 | 570.0 | 5.71× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 250.0 | 5.84× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,075.0 | 180.0 | 5.97× faster |
| ones like | 3 elements | 772.5 | 129.0 | 5.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 350.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,535.0 | 910.0 | 6.08× faster |
| ones | 3 elements | 543.2 | 89.2 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,010.0 | 3,440.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index | 8 elements | 2,745.0 | 440.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 550.0 | 6.27× faster |
| diagflat | 32 elements | 2,562.0 | 407.5 | 6.29× faster |
| Arguments: interp period | 8 elements | 5,820.0 | 920.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 20,845.0 | 3,290.0 | 6.34× faster |
| random.uniform | 3 elements | 1,131.5 | 178.5 | 6.34× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,615.0 | 410.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,630.0 | 410.0 | 6.41× faster |
| cumsum | 3 elements | 885.5 | 136.5 | 6.49× faster |
| outer | 3 elements | 1,200.0 | 182.5 | 6.58× faster |
| prod | 3 elements | 895.5 | 136.0 | 6.58× faster |
| mean | 1,024 elements | 1,832.5 | 277.0 | 6.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 270.0 | 6.63× faster |
| isneginf | 3 elements | 838.5 | 126.0 | 6.65× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 130.0 | 6.69× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| 3D vector squared length | pre-existing rows | 432.7 | 62.9 | 6.88× faster |
| any | 3 elements | 1,155.0 | 167.5 | 6.90× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 460.0 | 6.91× faster |
| hstack | 3 elements | 968.9 | 139.8 | 6.93× faster |
| clip | 3 elements | 1,172.6 | 168.3 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| diagflat | 3 elements | 2,196.0 | 313.5 | 7.00× faster |
| squared length | 3 elements | 442.5 | 62.9 | 7.03× faster |
| ptp | 3 elements | 1,358.5 | 193.0 | 7.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 442.9 | 62.4 | 7.10× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| zeros like | 3 elements | 685.1 | 96.2 | 7.12× faster |
| tile | 1,024 elements | 2,269.5 | 318.5 | 7.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| interp.periodic | 3 elements | 5,833.5 | 797.5 | 7.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,190.0 | 160.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,820.0 | 1,710.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 190,910.0 | 25,430.0 | 7.51× faster |
| isposinf | 3 elements | 1,033.5 | 137.0 | 7.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,505.0 | 1,650.0 | 7.58× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.0 | 1,650.0 | 7.58× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 130.0 | 7.62× faster |
| cumprod | 3 elements | 801.7 | 104.1 | 7.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 360.0 | 7.75× faster |
| amax | 3 elements | 841.4 | 106.8 | 7.88× faster |
| indices | 2 × 2 | 1,561.0 | 198.0 | 7.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| amin | 3 elements | 854.4 | 106.8 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,295.0 | 160.0 | 8.09× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| linspace: dtype=bool | 8 samples | 2,950.0 | 360.0 | 8.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 255.0 | 8.27× faster |
| sum | 3 elements | 869.1 | 101.8 | 8.54× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 270.0 | 8.81× faster |
| 3D vector squared distance | pre-existing rows | 674.7 | 76.4 | 8.83× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 290.0 | 8.90× faster |
| roll | 1,024 elements | 3,850.0 | 432.5 | 8.90× faster |
| linspace | 1,024 elements | 3,170.1 | 353.5 | 8.97× faster |
| squared distance | 3 elements | 680.4 | 75.5 | 9.01× faster |
| nansum | 3 elements, finite/NaN | 2,220.5 | 244.5 | 9.08× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| 2D vector squared distance | pre-existing rows | 679.8 | 73.1 | 9.30× faster |
| 3D vector distance | pre-existing rows | 1,070.7 | 115.1 | 9.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| distance | 3 elements | 1,079.1 | 114.7 | 9.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D vector distance | pre-existing rows | 1,081.7 | 114.0 | 9.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| random.randint | 3 elements | 2,304.0 | 237.5 | 9.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,965.0 | 820.0 | 9.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,240.0 | 230.0 | 9.74× faster |
| any | 1,024 elements | 1,636.0 | 167.5 | 9.77× faster |
| 3D vector length (norm) | pre-existing rows | 770.0 | 78.5 | 9.81× faster |
| mean | 3 elements | 1,570.0 | 160.0 | 9.81× faster |
| linalg.norm | 3 elements | 775.3 | 78.3 | 9.90× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 465.0 | 9.94× faster |
| 2D vector length (norm) | pre-existing rows | 767.8 | 76.8 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| all | 3 elements | 1,075.4 | 105.6 | 10.18× faster |
| determinant | 3 × 3 | 1,394.6 | 135.8 | 10.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| linalg.det | 3 × 3 | 1,407.3 | 136.1 | 10.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 650.0 | 10.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,240.0 | 190.0 | 11.79× faster |
| tile | 3 elements | 1,695.0 | 143.0 | 11.85× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 430.0 | 12.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 500.0 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 500.0 | 12.50× faster |
| argwhere | 3 elements | 1,334.2 | 106.0 | 12.59× faster |
| unique: return counts | 8 elements | 4,775.0 | 375.0 | 12.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 200.0 | 12.75× faster |
| nanmax | 3 elements, finite/NaN | 1,588.5 | 123.5 | 12.86× faster |
| normalize | 3 elements | 1,198.2 | 92.7 | 12.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| roll | 3 elements | 3,533.0 | 267.5 | 13.21× faster |
| 3D vector normalization | pre-existing rows | 1,238.7 | 93.4 | 13.26× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,670.0 | 200.0 | 13.35× faster |
| nanmin | 3 elements, finite/NaN | 1,576.5 | 118.0 | 13.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 410.0 | 13.51× faster |
| linspace | 3 elements | 2,423.2 | 178.2 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,450.0 | 400.0 | 13.62× faster |
| 2D vector normalization | pre-existing rows | 1,246.2 | 90.9 | 13.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 140.0 | 13.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,285.0 | 600.0 | 13.81× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 450.0 | 13.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,265.0 | 520.0 | 13.97× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| unique: axis=0, return counts | 512 × 2 | 136,665.0 | 9,270.0 | 14.74× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,530.0 | 170.0 | 14.88× faster |
| Array protocol: contains | 3 int64 elements | 893.6 | 59.7 | 14.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| Arguments: unique options | 8 elements | 8,200.0 | 530.0 | 15.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: unique equal nan | 8 elements | 4,720.0 | 300.0 | 15.73× faster |
| unique: axis=0, return index | 512 × 2 | 146,495.0 | 8,930.0 | 16.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,840.0 | 9,340.0 | 16.58× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,500.0 | 330.0 | 16.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 350.0 | 16.71× faster |
| Arguments: var correction | 8 × 3, float64 | 5,300.0 | 310.0 | 17.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 350.0 | 17.43× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 290.0 | 18.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.0 | 310.0 | 18.47× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 300.0 | 18.73× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,635.0 | 290.0 | 19.43× faster |
| std | 3 elements | 5,055.0 | 207.0 | 24.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,260.0 | 640.0 | 26.97× faster |
| unique | 3 elements | 5,200.0 | 190.0 | 27.37× faster |
| isclose | 3 elements | 7,886.0 | 270.0 | 29.21× faster |
| unique: axis=0, return index | 8 × 2 | 14,115.0 | 400.0 | 35.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,640.0 | 540.0 | 36.37× faster |
| unique: axis=0, return counts | 8 × 2 | 16,040.0 | 410.0 | 39.12× faster |
| allclose | 3 elements | 8,988.0 | 181.0 | 49.66× faster |
| 3D vector cross product | pre-existing rows | 9,711.0 | 97.3 | 99.80× faster |
| cross | 3 elements | 9,790.5 | 96.6 | 101.35× faster |
| Array protocol: repr | 3 int64 elements | 11,396.0 | 87.9 | 129.65× faster |
| coplanar | 4 points | 12,270.0 | 66.0 | 185.91× faster |
| coplanar | 1,024 points | 748,539.0 | 989.0 | 756.86× faster |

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
