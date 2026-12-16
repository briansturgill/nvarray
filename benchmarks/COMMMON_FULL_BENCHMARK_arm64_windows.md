# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 18:20 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1855/1997**
Median nvarray vs NumPy: **2.27× faster** · Average nvarray vs NumPy: **3.89× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,221.0 | 4,045.5 | 3.31× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,490.0 | 3.24× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 1,510.0 | 3.21× slower |
| maximum **NumPy wins** | 1,024 elements | 515.4 | 1,496.4 | 2.90× slower |
| argmax **NumPy wins** | 1,024 elements | 1,216.5 | 3,492.5 | 2.87× slower |
| minimum **NumPy wins** | 1,024 elements | 521.7 | 1,495.8 | 2.87× slower |
| Array method: max **NumPy wins** | 1,024 elements | 545.1 | 1,402.2 | 2.57× slower |
| Array method: min **NumPy wins** | 1,024 elements | 540.1 | 1,372.8 | 2.54× slower |
| fmax **NumPy wins** | 1,024 elements | 550.5 | 1,377.0 | 2.50× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,400.0 | 2.40× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,990.0 | 2.37× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,985.0 | 2.36× slower |
| fmin.different **NumPy wins** | 1,024 elements | 527.0 | 1,215.5 | 2.31× slower |
| rint **NumPy wins** | 1,024 elements | 462.5 | 1,044.5 | 2.26× slower |
| trunc **NumPy wins** | 1,024 elements | 476.5 | 1,069.0 | 2.24× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 445.0 | 980.0 | 2.20× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,300.0 | 2.09× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,760.0 | 2.05× slower |
| fmin **NumPy wins** | 1,024 elements | 554.0 | 1,078.0 | 1.95× slower |
| right shift **NumPy wins** | 1,024 elements | 549.6 | 1,057.3 | 1.92× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 581.2 | 1,046.2 | 1.80× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,270.0 | 1.79× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,570.0 | 4,520.0 | 1.76× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,543.5 | 16,623.5 | 1.74× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 690.0 | 1.68× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,866.5 | 6,432.0 | 1.66× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,145.0 | 1.61× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,376.3 | 2,184.4 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,080.0 | 1.58× slower |
| ptp **NumPy wins** | 1,024 elements | 1,752.0 | 2,725.0 | 1.56× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 980.0 | 1,500.0 | 1.53× slower |
| isnan **NumPy wins** | 1,024 elements | 456.5 | 696.5 | 1.53× slower |
| isinf **NumPy wins** | 1,024 elements | 454.0 | 691.0 | 1.52× slower |
| isfinite **NumPy wins** | 1,024 elements | 455.5 | 691.5 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 850.0 | 1,255.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 749.0 | 1,083.0 | 1.45× slower |
| divmod **NumPy wins** | 1,024 elements | 7,886.2 | 10,981.5 | 1.39× slower |
| logical xor **NumPy wins** | 1,024 elements | 951.8 | 1,322.4 | 1.39× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,573.5 | 2,182.8 | 1.39× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 650.0 | 1.38× slower |
| left shift **NumPy wins** | 1,024 elements | 530.7 | 731.7 | 1.38× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,729.5 | 6,506.0 | 1.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 840.0 | 1,150.0 | 1.37× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 850.0 | 1,145.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,525.6 | 10,115.0 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,065.0 | 1.33× slower |
| amax **NumPy wins** | 1,024 elements | 1,021.7 | 1,353.4 | 1.32× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 3,500.0 | 1.32× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,000.0 | 1.30× slower |
| amin **NumPy wins** | 1,024 elements | 1,022.2 | 1,327.7 | 1.30× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,419.6 | 1,841.1 | 1.30× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,424.0 | 1,841.6 | 1.29× slower |
| logical and **NumPy wins** | 1,024 elements | 1,050.9 | 1,355.4 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,800.0 | 1.28× slower |
| divide **NumPy wins** | 1,024 elements | 515.7 | 660.8 | 1.28× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 564.6 | 720.1 | 1.28× slower |
| true divide **NumPy wins** | 1,024 elements | 522.5 | 661.4 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 17,700.0 | 1.26× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,444.0 | 1,824.3 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,300.0 | 18,000.0 | 1.26× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,250.0 | 1.25× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 930.0 | 1,150.0 | 1.24× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 940.0 | 1,160.0 | 1.23× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,460.0 | 16,540.0 | 1.23× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,426.6 | 1,736.3 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 12,000.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| signbit **NumPy wins** | 1,024 elements | 421.5 | 504.0 | 1.20× slower |
| round **NumPy wins** | 1,024 elements | 839.6 | 1,002.4 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 17,500.0 | 1.19× slower |
| logical not **NumPy wins** | 1,024 elements | 688.7 | 816.4 | 1.19× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,968.2 | 2,321.4 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,961.9 | 2,304.6 | 1.17× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,464.1 | 1,719.4 | 1.17× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,815.0 | 15,015.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,100.0 | 17,600.0 | 1.17× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,275.0 | 2,620.0 | 1.15× slower |
| around **NumPy wins** | 1,024 elements | 902.5 | 1,037.0 | 1.15× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 710.0 | 810.0 | 1.14× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 720.0 | 820.0 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,270.0 | 2,565.0 | 1.13× slower |
| random.randint **NumPy wins** | 1,024 elements | 9,473.5 | 10,700.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 720.0 | 810.0 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,525.0 | 13,955.0 | 1.11× slower |
| sqrt **NumPy wins** | 1,024 elements | 640.4 | 702.7 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 15,300.0 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 15,200.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 15,100.0 | 1.09× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 3,450.0 | 1.08× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 494.5 | 527.1 | 1.07× slower |
| bitwise and **NumPy wins** | 1,024 elements | 494.6 | 526.9 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,200.0 | 15,100.0 | 1.06× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 425.6 | 447.9 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 15,100.0 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 459.3 | 479.5 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 15,100.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 15,000.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 21,000.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,550.0 | 14,000.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,100.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,840.0 | 7,030.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,600.0 | 15,000.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.5 | 80.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,825.0 | 9,990.0 | 1.02× slower |
| invert **NumPy wins** | 1,024 elements | 441.1 | 447.3 | 1.01× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 454.5 | 458.4 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,863.7 | 6,920.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,863.0 | 6,918.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 79.0 | 79.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 51.6 | 1.01× slower |
| bitwise not **NumPy wins** | 1,024 elements | 444.7 | 447.3 | 1.01× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 443.1 | 444.0 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,200.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,800.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| log10 | 1,024 elements | 4,728.5 | 4,725.5 | 1.00× faster |
| arcsinh | 1,024 elements | 6,738.5 | 6,725.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.5 | 51.4 | 1.00× faster |
| integer equal | 1,024 elements, int64 | 456.0 | 454.6 | 1.00× faster |
| logical or | 1,024 elements | 1,040.6 | 1,035.6 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 10,080.0 | 1.01× faster |
| integer less | 1,024 elements, int64 | 458.0 | 454.1 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,185.0 | 7,090.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| integer operator.negative | 1,024 elements, int64 | 449.1 | 441.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 11,000.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,200.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| arccos | 1,024 elements | 4,285.5 | 4,198.4 | 1.02× faster |
| integer greater | 1,024 elements, int64 | 463.8 | 454.2 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 527.4 | 515.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 6,920.0 | 1.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 527.7 | 515.6 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 8,200.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,686.6 | 8,479.4 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 6,030.0 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,060.0 | 1.03× faster |
| operator.xor | 1,024 elements | 530.6 | 516.2 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 8,700.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,370.0 | 11,030.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,495.0 | 4,360.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.1 | 193.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 4,230.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 9,000.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,510.0 | 5,330.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 4,380.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,000.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,185.0 | 4,030.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,410.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 4,360.0 | 1.04× faster |
| sinh | 1,024 elements | 4,988.5 | 4,780.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,100.0 | 1.04× faster |
| around.decimals | 1,024 elements | 2,215.5 | 2,118.5 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,090.0 | 1.05× faster |
| log1p | 1,024 elements | 4,880.0 | 4,646.5 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,950.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,244.0 | 4,034.0 | 1.05× faster |
| round.decimals | 1,024 elements | 2,247.5 | 2,135.5 | 1.05× faster |
| bitwise or | 1,024 elements | 592.9 | 560.8 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| arctan | 1,024 elements | 3,608.5 | 3,403.5 | 1.06× faster |
| Array method: tolist | 3 elements | 104.5 | 98.5 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 483.2 | 454.9 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,499.9 | 8,000.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 10,900.0 | 1.06× faster |
| sin | 1,024 elements | 4,134.7 | 3,877.4 | 1.07× faster |
| tan | 1,024 elements | 3,725.9 | 3,486.5 | 1.07× faster |
| sin out | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 6,300.0 | 1.07× faster |
| log2 | 1,024 elements | 3,145.0 | 2,932.0 | 1.07× faster |
| log | 1,024 elements | 3,163.0 | 2,947.0 | 1.07× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,680.0 | 1,560.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.2 | 77.9 | 1.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,700.0 | 1.08× faster |
| expm1 | 1,024 elements | 2,993.0 | 2,767.0 | 1.08× faster |
| integer absolute | 1,024 elements, int64 | 445.0 | 411.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,800.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,800.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,700.0 | 1.09× faster |
| cos | 1,024 elements | 2,861.4 | 2,635.9 | 1.09× faster |
| integer abs | 1,024 elements, int64 | 446.2 | 410.4 | 1.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,370.0 | 2,170.0 | 1.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 2,150.0 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,740.0 | 46,042.5 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 213.7 | 193.0 | 1.11× faster |
| exp | 1,024 elements | 2,328.5 | 2,097.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| sqrt out | 512 elements | 480.0 | 430.0 | 1.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 491.2 | 439.3 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,650.0 | 1.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,050.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,254.0 | 50,123.5 | 1.12× faster |
| integer operator.less | 1,024 elements, int64 | 494.4 | 440.5 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 495.8 | 440.5 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,450.0 | 1.13× faster |
| integer operator.greater | 1,024 elements, int64 | 499.2 | 439.6 | 1.14× faster |
| integer operator.invert | 1,024 elements, int64 | 506.8 | 443.9 | 1.14× faster |
| integer operator.absolute | 1,024 elements, int64 | 460.9 | 402.8 | 1.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| sign | 1,024 elements | 967.0 | 839.9 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,926.0 | 10,317.5 | 1.16× faster |
| integer operator.equal | 1,024 elements, int64 | 505.9 | 437.3 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.5 | 138.5 | 1.17× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,650.0 | 1.18× faster |
| Array method: transpose | 3 elements | 173.5 | 147.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,665.0 | 2,230.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.0 | 101.0 | 1.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 527.4 | 439.8 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 3,760.0 | 1.20× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 1,150.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 330.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 4,200.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,200.0 | 1.21× faster |
| hypot | 1,024 elements | 3,061.5 | 2,516.5 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 4,100.0 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 173.0 | 141.5 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,550.0 | 1.23× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,180.0 | 2,590.0 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,250.0 | 1.23× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 4,100.0 | 1.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,375.0 | 2,740.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.0 | 20,150.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,205.0 | 20,140.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| count nonzero | 1,024 elements | 593.5 | 467.0 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 115.0 | 90.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 100.2 | 78.3 | 1.28× faster |
| Array method: ravel | 3 elements | 100.1 | 78.2 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,900.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,920.0 | 20,090.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,960.0 | 20,100.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,605.0 | 1,240.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,686.0 | 39,860.0 | 1.30× faster |
| Array method: prod | 1,024 elements | 1,732.0 | 1,335.5 | 1.30× faster |
| Output reuse: log10 | 8 × 3, float64 | 365.0 | 280.0 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 915.0 | 700.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 1,600.0 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,655.0 | 20,170.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,000.0 | 4,530.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,548.0 | 35,813.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,825.0 | 20,155.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| clip | 1,024 elements | 1,974.5 | 1,480.6 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,030.0 | 4,510.0 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,000.0 | 20,140.0 | 1.34× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| bincount | 1,024 elements | 1,568.0 | 1,162.5 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 270.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,250.0 | 5,350.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,270.0 | 20,120.0 | 1.36× faster |
| fromiter | 1,024 elements | 14,115.5 | 10,407.0 | 1.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 699.9 | 1.36× faster |
| Array method: reshape | 1,024 elements | 151.1 | 111.2 | 1.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,400.0 | 1,030.0 | 1.36× faster |
| pow | 3 elements | 289.0 | 210.5 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 2,000.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.5 | 1.38× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 120.5 | 1.38× faster |
| iterable | 3 elements | 107.5 | 78.0 | 1.38× faster |
| float64 | scalar 3 | 109.0 | 79.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.0 | 250.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 1,050.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| power | 3 elements | 291.4 | 210.9 | 1.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,398.9 | 1,010.6 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 9,500.0 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,050.0 | 750.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,050.0 | 11,420.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 9,450.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,765.0 | 11,180.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 9,700.0 | 1.41× faster |
| frombuffer.writable | 3 elements | 167.5 | 118.5 | 1.41× faster |
| add | 3 elements | 267.2 | 188.7 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 9,700.0 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 3,120.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 9,200.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,795.0 | 11,000.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 750.0 | 1.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| subtract | 3 elements | 269.2 | 186.2 | 1.45× faster |
| multiply | 3 elements | 268.5 | 185.7 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 9,400.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 9,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,700.0 | 9,400.0 | 1.46× faster |
| float64 | scalar 1,024 | 114.5 | 78.5 | 1.46× faster |
| frombuffer | 1,024 elements | 169.0 | 115.5 | 1.46× faster |
| zeros | 1,024 elements | 244.8 | 167.3 | 1.46× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| isneginf | 1,024 elements | 1,355.5 | 922.5 | 1.47× faster |
| remainder | 3 elements | 293.2 | 199.1 | 1.47× faster |
| integer minimum | 1,024 elements, int64 | 544.3 | 369.6 | 1.47× faster |
| mod | 3 elements | 293.1 | 199.0 | 1.47× faster |
| remainder | 1,024 elements | 7,514.2 | 5,100.5 | 1.47× faster |
| mod | 1,024 elements | 7,512.3 | 5,098.5 | 1.47× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| frombuffer | 3 elements | 170.0 | 115.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| flip | 1,024 elements | 346.0 | 233.5 | 1.48× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 175.0 | 1.49× faster |
| interp | 1,024 elements | 4,850.0 | 3,241.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| random.seed | seed value | 1,436.5 | 953.0 | 1.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 905.0 | 600.0 | 1.51× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 910.0 | 590.0 | 1.54× faster |
| nvarray | 1,024 elements | 246.4 | 159.4 | 1.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,340.0 | 1,510.0 | 1.55× faster |
| nvarray | 3 elements | 134.7 | 86.6 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 530.0 | 340.0 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,270.3 | 1,454.7 | 1.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,015.0 | 650.0 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,785.0 | 2,420.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,300.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,500.0 | 1.57× faster |
| Array method: reshape | 3 elements | 150.8 | 96.2 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| floor | 1,024 elements | 432.5 | 274.7 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 8,550.0 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| zeros | 3 elements | 134.9 | 85.2 | 1.58× faster |
| ceil | 1,024 elements | 438.3 | 276.6 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 8,500.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| floor divide | 3 elements | 295.3 | 185.0 | 1.60× faster |
| empty | 3 elements | 134.9 | 84.4 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,875.0 | 1,170.0 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,838.0 | 2,386.5 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,700.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| interp.periodic | 1,024 elements | 26,181.5 | 16,153.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 8,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 8,200.0 | 1.62× faster |
| less equal | 1,024 elements | 609.7 | 375.4 | 1.62× faster |
| not equal | 1,024 elements | 609.5 | 375.2 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| equal | 1,024 elements | 611.0 | 375.8 | 1.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| trunc | 3 elements | 272.5 | 167.0 | 1.63× faster |
| ndim | 3 elements | 156.0 | 95.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,000.0 | 1.64× faster |
| square | 3 elements | 268.0 | 163.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| ndim | 1,024 elements | 157.0 | 95.5 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| negative | 1,024 elements | 432.9 | 263.1 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.8 | 170.7 | 1.65× faster |
| prod | 1,024 elements | 2,182.5 | 1,319.0 | 1.65× faster |
| greater equal | 1,024 elements | 622.3 | 375.7 | 1.66× faster |
| less | 1,024 elements | 625.3 | 376.1 | 1.66× faster |
| concatenate | 3 elements | 447.5 | 269.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 630.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 299.9 | 1.67× faster |
| greater | 1,024 elements | 627.0 | 375.4 | 1.67× faster |
| abs | 1,024 elements | 439.9 | 262.8 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,150.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| vecdot | 1,024 elements | 914.0 | 545.0 | 1.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.6 | 168.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 3,300.0 | 1.68× faster |
| absolute | 1,024 elements | 443.0 | 262.6 | 1.69× faster |
| 3D vector addition | pre-existing rows | 285.3 | 169.1 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| divide | 3 elements | 270.2 | 160.1 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| squeeze | 1 × 3 | 258.5 | 152.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D vector addition | pre-existing rows | 283.8 | 167.1 | 1.70× faster |
| fromiter | 3 elements | 413.0 | 243.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,000.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 7,360.0 | 1.70× faster |
| true divide | 3 elements | 272.3 | 159.9 | 1.70× faster |
| add | 1,024 elements | 506.0 | 296.9 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| subtract | 1,024 elements | 504.6 | 295.8 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,760.0 | 1,030.0 | 1.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 251.0 | 146.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 740.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 185.0 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 17,125.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 335.0 | 1.73× faster |
| integer maximum | 1,024 elements, int64 | 642.6 | 370.8 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,600.0 | 6,100.0 | 1.74× faster |
| 3D vector subtraction | pre-existing rows | 296.8 | 170.4 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,550.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| array | 3 elements | 237.9 | 136.3 | 1.75× faster |
| multiply | 1,024 elements | 512.6 | 293.1 | 1.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,850.0 | 6,200.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 1,963.5 | 1,121.0 | 1.75× faster |
| atleast 1d | 3 elements | 233.0 | 133.0 | 1.75× faster |
| copysign | 3 elements | 307.5 | 175.5 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,350.0 | 5,900.0 | 1.75× faster |
| empty | 1,024 elements | 158.5 | 89.9 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,430.0 | 810.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,300.0 | 17,130.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| atleast 1d | 1,024 elements | 236.0 | 133.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 298.3 | 167.7 | 1.78× faster |
| fabs | 3 elements | 278.5 | 156.5 | 1.78× faster |
| Array method: copy | 3 elements | 172.2 | 96.6 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| flip | 3 elements | 355.5 | 199.0 | 1.79× faster |
| var | 1,024 elements | 6,097.5 | 3,410.5 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 380.0 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,040.0 | 580.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| arange | 1,024 elements | 478.2 | 264.2 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 270.0 | 1.81× faster |
| fmax | 3 elements | 306.0 | 168.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 6,600.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,000.0 | 6,600.0 | 1.82× faster |
| var | 3 elements | 5,162.5 | 2,835.5 | 1.82× faster |
| diagonal | 1 × 3 | 484.5 | 266.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,990.0 | 8,775.0 | 1.82× faster |
| fmin | 3 elements | 309.0 | 169.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 510.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,350.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,800.0 | 1.83× faster |
| diagonal | 32 × 32 | 487.5 | 266.5 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,000.0 | 1.83× faster |
| ones | 1,024 elements | 767.8 | 417.9 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 255.0 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| Array method: flatten | 3 elements | 176.8 | 95.6 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 5,800.0 | 1.85× faster |
| integer floor divide | 3 elements, int64 | 265.1 | 142.9 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| isscalar | 1,024 elements | 436.0 | 232.5 | 1.88× faster |
| isposinf | 1,024 elements | 1,731.0 | 921.5 | 1.88× faster |
| size | 3 elements | 190.0 | 101.0 | 1.88× faster |
| empty like | 3 elements | 228.0 | 121.0 | 1.88× faster |
| size | 1,024 elements | 190.5 | 101.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| unique | 1,024 elements | 12,507.5 | 6,606.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 4,390.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| arcsinh | 3 elements | 294.5 | 154.0 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 810.0 | 1.91× faster |
| integer less equal | 3 elements, int64 | 267.5 | 139.7 | 1.91× faster |
| bincount | 3 elements | 276.5 | 144.0 | 1.92× faster |
| sinh | 3 elements | 291.0 | 151.5 | 1.92× faster |
| arcsin | 3 elements | 281.5 | 146.5 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 255.0 | 1.92× faster |
| integer not equal | 3 elements, int64 | 268.2 | 139.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| integer power | 3 elements, int64 | 264.4 | 137.4 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| rint | 3 elements | 274.5 | 142.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| degrees | 3 elements | 241.0 | 124.8 | 1.93× faster |
| rad2deg | 3 elements | 241.6 | 125.0 | 1.93× faster |
| square | 1,024 elements | 477.5 | 247.0 | 1.93× faster |
| integer less | 3 elements, int64 | 266.8 | 137.9 | 1.93× faster |
| unique: return counts | 512 elements | 7,490.0 | 3,870.0 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 268.0 | 138.4 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,280.0 | 17,180.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| integer add | 1,024 elements, int64 | 489.5 | 252.6 | 1.94× faster |
| integer greater | 3 elements, int64 | 269.5 | 139.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 491.9 | 250.3 | 1.97× faster |
| full | 1,024 elements | 709.5 | 361.0 | 1.97× faster |
| integer pow | 3 elements, int64 | 270.3 | 137.5 | 1.97× faster |
| arctan | 3 elements | 290.0 | 147.5 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,110.0 | 9,190.0 | 1.97× faster |
| integer mod | 3 elements, int64 | 266.1 | 134.9 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,720.0 | 17,090.0 | 1.97× faster |
| integer remainder | 3 elements, int64 | 266.7 | 135.1 | 1.97× faster |
| integer equal | 3 elements, int64 | 272.9 | 138.1 | 1.98× faster |
| log1p | 3 elements | 289.5 | 146.5 | 1.98× faster |
| expm1 | 3 elements | 282.0 | 142.5 | 1.98× faster |
| Array method: astype | 3 elements | 216.9 | 109.6 | 1.98× faster |
| fmin.different | 3 elements | 280.5 | 141.5 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 290.0 | 1.98× faster |
| right shift | 3 elements | 265.7 | 133.4 | 1.99× faster |
| deg2rad | 3 elements | 242.6 | 121.8 | 1.99× faster |
| equal | 3 elements | 275.7 | 138.3 | 1.99× faster |
| radians | 3 elements | 241.8 | 121.2 | 2.00× faster |
| less equal | 3 elements | 275.7 | 138.1 | 2.00× faster |
| logical xor | 3 elements | 274.7 | 137.5 | 2.00× faster |
| bitwise and | 3 elements | 270.9 | 135.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 250.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 165.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 130.0 | 2.00× faster |
| not equal | 3 elements | 276.5 | 138.2 | 2.00× faster |
| left shift | 3 elements | 266.9 | 133.4 | 2.00× faster |
| operator.divmod | 3 elements | 603.0 | 300.8 | 2.00× faster |
| log10 | 3 elements | 283.5 | 141.0 | 2.01× faster |
| integer add | 3 elements, int64 | 267.3 | 132.8 | 2.01× faster |
| exp | 3 elements | 279.0 | 138.5 | 2.01× faster |
| Array method: copy | 1,024 elements | 364.9 | 180.8 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,162.5 | 1,562.5 | 2.02× faster |
| signbit | 3 elements | 275.5 | 136.0 | 2.03× faster |
| Array method: flatten | 1,024 elements | 365.0 | 180.1 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,515.0 | 1,730.0 | 2.03× faster |
| integer power | 1,024 elements, int64 | 1,322.1 | 649.7 | 2.03× faster |
| logical or | 3 elements | 279.3 | 137.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| integer subtract | 3 elements, int64 | 265.3 | 130.0 | 2.04× faster |
| integer pow | 1,024 elements, int64 | 1,327.1 | 650.2 | 2.04× faster |
| where | 1,024 elements | 1,152.1 | 564.0 | 2.04× faster |
| isscalar | 3 elements | 458.0 | 223.5 | 2.05× faster |
| bitwise xor | 3 elements | 273.8 | 133.6 | 2.05× faster |
| log2 | 3 elements | 280.0 | 136.5 | 2.05× faster |
| greater | 3 elements | 285.7 | 139.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 1,680.0 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,510.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 7,800.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 7,800.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 7,800.0 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,912.5 | 926.5 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,750.0 | 2.06× faster |
| greater equal | 3 elements | 285.9 | 138.4 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,600.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 7,550.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| log | 3 elements | 281.0 | 135.5 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 7,600.0 | 2.08× faster |
| integer divmod | 3 elements, int64 | 592.2 | 284.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 5,000.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,620.0 | 2.08× faster |
| arctan2 | 3 elements | 290.8 | 139.7 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 272.1 | 130.6 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 7,500.0 | 2.09× faster |
| less | 3 elements | 288.4 | 138.2 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,230.0 | 3,940.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| bitwise or | 3 elements | 291.5 | 139.1 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,940.0 | 925.0 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 610.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,920.0 | 1,390.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 295.0 | 140.4 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,900.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,700.0 | 2.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,341.9 | 635.1 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,520.0 | 1,190.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| array split | 1,024 elements | 4,056.0 | 1,914.0 | 2.12× faster |
| ceil | 3 elements | 244.5 | 115.2 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| squeeze | 1 × 16 × 64 | 254.0 | 119.5 | 2.13× faster |
| concatenate | 1,024 elements | 977.0 | 459.5 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,150.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 294.9 | 137.8 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 700.0 | 2.14× faster |
| normalize | 1,024 elements | 1,969.1 | 918.8 | 2.14× faster |
| atleast 2d | 3 elements | 404.5 | 188.5 | 2.15× faster |
| isinf | 3 elements | 280.5 | 130.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| integer operator.add | 1,024 elements, int64 | 508.1 | 235.7 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| atleast 2d | 1,024 elements | 406.5 | 188.5 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 940.0 | 2.16× faster |
| integer multiply | 1,024 elements, int64 | 796.3 | 368.0 | 2.16× faster |
| full like | 1,024 elements | 867.5 | 400.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| floor | 3 elements | 245.4 | 112.7 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 530.0 | 2.19× faster |
| shape | 1,024 elements | 174.0 | 79.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| split | 1,024 elements | 4,382.5 | 1,999.5 | 2.19× faster |
| arange | 3 elements | 290.2 | 132.2 | 2.20× faster |
| repeat | 1,024 elements | 1,805.5 | 821.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 750.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| hypot | 3 elements | 271.4 | 123.2 | 2.20× faster |
| isfinite | 3 elements | 287.5 | 130.5 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 4,210.0 | 2.21× faster |
| isnan | 3 elements | 287.5 | 130.0 | 2.21× faster |
| Output reuse: vecdot | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,550.0 | 1,600.0 | 2.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,360.0 | 1,060.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 440.0 | 2.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| shape | 3 elements | 179.5 | 80.0 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 528.4 | 235.1 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,000.0 | 2.25× faster |
| result type | 1,024 elements | 153.0 | 68.0 | 2.25× faster |
| result type | 3 elements | 152.3 | 67.5 | 2.26× faster |
| copy | 1,024 elements | 524.5 | 232.0 | 2.26× faster |
| linalg.norm | 1,024 elements | 1,251.2 | 553.1 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| unravel index | 3 elements | 546.5 | 241.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| minimum | 3 elements | 270.7 | 118.9 | 2.28× faster |
| array split | 3 elements | 3,435.5 | 1,507.5 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| logical and | 3 elements | 289.2 | 126.7 | 2.28× faster |
| ones like | 1,024 elements | 1,013.5 | 444.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 275.2 | 119.4 | 2.30× faster |
| round.decimals | 3 elements | 1,544.0 | 669.5 | 2.31× faster |
| maximum | 3 elements | 270.0 | 117.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| tan | 3 elements | 249.4 | 107.7 | 2.32× faster |
| copy | 3 elements | 345.5 | 149.0 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 817.4 | 352.5 | 2.32× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,400.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 435.9 | 187.7 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,850.0 | 2.32× faster |
| invert | 3 elements | 244.1 | 105.0 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 285.9 | 122.8 | 2.33× faster |
| operator.floordiv | 3 elements | 297.1 | 127.5 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: add | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 280.8 | 120.1 | 2.34× faster |
| bitwise not | 3 elements | 245.5 | 105.0 | 2.34× faster |
| integer negative | 3 elements, int64 | 243.0 | 103.9 | 2.34× faster |
| sin | 3 elements | 251.7 | 107.3 | 2.35× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.5 | 130.0 | 2.35× faster |
| Arguments: interp period | 512 elements | 11,150.0 | 4,740.0 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| positive | 3 elements | 245.3 | 104.1 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bitwise invert | 3 elements | 247.5 | 105.0 | 2.36× faster |
| around.decimals | 3 elements | 1,580.5 | 669.0 | 2.36× faster |
| integer positive | 3 elements, int64 | 247.1 | 104.4 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 297.5 | 125.6 | 2.37× faster |
| logical not | 3 elements | 248.4 | 104.8 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| arccos | 3 elements | 254.7 | 106.9 | 2.38× faster |
| transpose | 16 × 64 | 286.5 | 120.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| split | 3 elements | 3,839.0 | 1,606.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,915.0 | 800.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 6,600.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 6,600.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 6,600.0 | 2.39× faster |
| operator.right shift | 3 elements | 295.3 | 123.2 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,400.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| indices | 32 × 32 | 2,407.5 | 1,001.0 | 2.41× faster |
| transpose | 1 × 3 | 290.0 | 120.5 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,550.0 | 2.41× faster |
| integer abs | 3 elements, int64 | 244.6 | 101.3 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 298.9 | 123.5 | 2.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 301.7 | 124.5 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 299.9 | 123.7 | 2.42× faster |
| cos | 3 elements | 249.2 | 102.7 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| operator.xor | 3 elements | 298.3 | 122.8 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 301.0 | 123.8 | 2.43× faster |
| integer minimum | 3 elements, int64 | 265.7 | 109.1 | 2.44× faster |
| integer operator.multiply | 3 elements, int64 | 281.4 | 115.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| integer operator.add | 3 elements, int64 | 282.1 | 115.7 | 2.44× faster |
| sign | 3 elements | 250.2 | 102.5 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| count nonzero | 3 elements | 229.5 | 94.0 | 2.44× faster |
| operator.left shift | 3 elements | 300.1 | 122.9 | 2.44× faster |
| integer absolute | 3 elements, int64 | 247.5 | 101.3 | 2.44× faster |
| Array method: all | 1,024 elements | 1,172.8 | 479.8 | 2.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,370.0 | 560.0 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 302.3 | 123.5 | 2.45× faster |
| integer operator.bitwise and | 3 elements, int64 | 300.1 | 122.6 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| integer operator.bitwise or | 3 elements, int64 | 300.5 | 122.6 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 6,990.0 | 2.46× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 1,320.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,800.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,550.0 | 6,300.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| array equiv | 1,024 elements | 1,591.0 | 637.5 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 463.0 | 183.3 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 750.0 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 333.5 | 131.5 | 2.54× faster |
| array equal | 1,024 elements | 1,410.5 | 556.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| column stack | 1,024 elements | 2,358.0 | 925.0 | 2.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,700.0 | 2.56× faster |
| linspace: dtype=bool | 512 samples | 3,940.0 | 1,540.0 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 295.6 | 115.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| frombuffer.offset | 3 elements | 339.0 | 131.5 | 2.58× faster |
| sqrt | 3 elements | 239.1 | 92.7 | 2.58× faster |
| bool | scalar 1,024 | 199.5 | 77.0 | 2.59× faster |
| isclose | 1,024 elements | 11,195.5 | 4,310.0 | 2.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| fliplr | 1,024 elements | 279.0 | 107.0 | 2.61× faster |
| abs | 3 elements | 251.7 | 96.5 | 2.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,450.0 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| 3D vector absolute value | pre-existing rows | 251.9 | 96.3 | 2.62× faster |
| absolute | 3 elements | 253.3 | 96.6 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| bool | scalar 3 | 201.0 | 76.5 | 2.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 600.0 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,300.0 | 1,630.0 | 2.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,740.0 | 2,930.0 | 2.64× faster |
| take | 1,024 elements | 2,544.5 | 962.5 | 2.64× faster |
| negative | 3 elements | 248.6 | 94.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,490.0 | 7,350.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D vector absolute value | pre-existing rows | 253.3 | 95.4 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 258.2 | 97.2 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 258.5 | 96.9 | 2.67× faster |
| 3D vector unary plus | pre-existing rows | 258.9 | 96.8 | 2.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,110.0 | 4,510.0 | 2.69× faster |
| fliplr | 3 elements | 286.0 | 106.5 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 700.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 245.0 | 2.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,066.0 | 7,422.6 | 2.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 610.0 | 2.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.negative | 3 elements, int64 | 259.0 | 95.4 | 2.71× faster |
| divmod | 3 elements | 599.3 | 220.6 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,350.0 | 2.72× faster |
| Array method: max | 3 elements | 415.0 | 152.3 | 2.72× faster |
| nonzero | 3 elements | 421.0 | 154.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| reshape | 1,024 elements | 465.0 | 169.5 | 2.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,250.0 | 4,100.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: min | 3 elements | 415.2 | 149.8 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,850.0 | 2,100.0 | 2.79× faster |
| integer operator.absolute | 3 elements, int64 | 260.6 | 93.5 | 2.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,600.0 | 2.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| integer divide | 1,024 elements, int64 | 1,768.7 | 631.5 | 2.80× faster |
| integer true divide | 1,024 elements, int64 | 1,771.4 | 632.4 | 2.80× faster |
| integer operator.invert | 3 elements, int64 | 270.8 | 96.5 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,600.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 265.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,550.0 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 425.0 | 150.0 | 2.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,570.0 | 4,785.0 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| reshape | 3 elements | 480.0 | 168.5 | 2.85× faster |
| allclose | 1,024 elements | 12,284.0 | 4,300.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,610.0 | 560.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,280.0 | 445.0 | 2.88× faster |
| matmul | 1,024 elements | 931.4 | 323.5 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 90.5 | 2.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 350.0 | 2.89× faster |
| array equiv | 3 elements | 1,122.0 | 388.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| column stack | 3 elements | 1,306.0 | 451.5 | 2.89× faster |
| diag | 32 elements | 1,027.0 | 355.0 | 2.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| where(condition): 2d | 512 × 2 | 4,275.0 | 1,470.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| unravel index | 1,024 elements | 2,029.5 | 697.5 | 2.91× faster |
| Output reuse: var | 512 × 3, float64 | 13,485.0 | 4,630.0 | 2.91× faster |
| outer | 1,024 elements | 7,241.0 | 2,475.0 | 2.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,787.6 | 610.5 | 2.93× faster |
| array equal | 3 elements | 945.5 | 321.0 | 2.95× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 1,020.0 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,280.0 | 430.0 | 2.98× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 955.0 | 320.0 | 2.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 549.5 | 183.6 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Array method: any | 3 elements | 775.5 | 258.0 | 3.01× faster |
| Array method: sum | 1,024 elements | 624.9 | 207.6 | 3.01× faster |
| Array method: prod | 3 elements | 491.5 | 162.5 | 3.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,535.0 | 4,470.0 | 3.03× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,425.0 | 800.0 | 3.03× faster |
| Arguments: var correction | 512 × 3, float64 | 13,580.0 | 4,480.0 | 3.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,665.0 | 4,500.0 | 3.04× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 770.0 | 3.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,080.0 | 1,340.0 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| intp | scalar 3 | 229.0 | 75.0 | 3.05× faster |
| intp | scalar 1,024 | 229.0 | 75.0 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 795.0 | 260.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| int64 | scalar 3 | 229.5 | 75.0 | 3.06× faster |
| 3D vector negation | pre-existing rows | 266.3 | 86.9 | 3.06× faster |
| 2D vector negation | pre-existing rows | 264.7 | 86.3 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 563.9 | 183.5 | 3.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 559.1 | 181.9 | 3.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 559.9 | 182.1 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 565.7 | 183.8 | 3.08× faster |
| random.rand | 3 elements | 429.5 | 139.5 | 3.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 568.5 | 184.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,700.0 | 550.0 | 3.09× faster |
| Array method: astype | 1,024 elements | 661.5 | 213.6 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| int64 | scalar 1,024 | 231.5 | 74.5 | 3.11× faster |
| vstack | 1,024 elements | 1,940.0 | 624.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| eye | 32 × 32 | 1,080.0 | 347.0 | 3.11× faster |
| diag | 3 elements | 799.0 | 256.5 | 3.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 465.1 | 149.2 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 14,000.0 | 4,490.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,490.0 | 3.13× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 585.8 | 186.6 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: searchsorted right | 8 elements | 665.0 | 210.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,585.0 | 500.0 | 3.17× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 1,170.0 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 740.0 | 3.18× faster |
| squared distance | 1,024 elements | 1,515.0 | 476.2 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 562.6 | 176.3 | 3.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 586.9 | 183.8 | 3.19× faster |
| diff | 1,024 elements | 1,603.0 | 501.5 | 3.20× faster |
| 3D vector addition | indexed row, tuple as right operand | 587.9 | 183.8 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 594.6 | 185.5 | 3.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 560.5 | 174.7 | 3.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 591.9 | 184.4 | 3.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 610.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| operator.matmul | 1,024 elements | 927.5 | 287.5 | 3.23× faster |
| sort | 3 elements, non-monotonic | 639.0 | 198.0 | 3.23× faster |
| 3D vector addition | indexed row, tuple as left operand | 589.9 | 182.7 | 3.23× faster |
| vstack | 3 elements | 1,383.5 | 428.0 | 3.23× faster |
| linalg.det | 32 × 32 | 6,414.4 | 1,974.9 | 3.25× faster |
| determinant | 32 × 32 | 6,387.8 | 1,962.2 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,975.0 | 605.0 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 575.4 | 176.2 | 3.27× faster |
| eye | 2 × 2 | 789.0 | 241.5 | 3.27× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 582.4 | 178.2 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 490.0 | 3.29× faster |
| Arguments: std correction | 512 × 3, float64 | 14,205.0 | 4,320.0 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,250.0 | 4,330.0 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,350.0 | 3.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,235.0 | 4,310.0 | 3.30× faster |
| matmul | 3 elements | 506.8 | 153.4 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 450.0 | 3.33× faster |
| Arguments: unique equal nan | 512 elements | 7,945.0 | 2,380.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 530.0 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| Array protocol: iter | 3 int64 elements | 400.3 | 119.4 | 3.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,450.0 | 730.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,310.0 | 390.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| broadcast arrays | 3 elements | 856.0 | 254.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,287.8 | 1,272.0 | 3.37× faster |
| broadcast arrays | 1,024 elements | 860.0 | 253.5 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 560.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| diff | 3 elements | 1,332.5 | 387.5 | 3.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,350.0 | 680.0 | 3.46× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,990.0 | 1,150.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| trace | 32 × 32 | 791.5 | 227.0 | 3.49× faster |
| 2D vector addition | existing row, tuple as left operand | 471.8 | 135.3 | 3.49× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 472.2 | 135.2 | 3.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,330.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| nonzero | 1,024 elements | 2,973.5 | 848.0 | 3.51× faster |
| 2D vector addition | existing row, tuple as right operand | 475.6 | 135.6 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,340.0 | 1,520.0 | 3.51× faster |
| 2D vector subtraction | existing row, tuple as right operand | 480.0 | 136.6 | 3.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 481.6 | 136.8 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 482.3 | 136.6 | 3.53× faster |
| positive | 1,024 elements | 658.9 | 186.5 | 3.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 490.3 | 138.6 | 3.54× faster |
| dot | 1,024 elements | 852.7 | 240.1 | 3.55× faster |
| 3D vector addition | existing row, tuple as right operand | 488.7 | 137.3 | 3.56× faster |
| inner | 1,024 elements | 983.5 | 276.0 | 3.56× faster |
| Output reuse: stack | 8 × 3, float64 | 1,640.0 | 460.0 | 3.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 483.5 | 135.2 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| trace | 1 × 3 | 770.0 | 214.5 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,235.0 | 2,015.0 | 3.59× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,070.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,717.0 | 477.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| rollaxis | 1 × 3 | 530.0 | 147.0 | 3.61× faster |
| 3D vector addition | existing row, tuple as left operand | 494.0 | 136.8 | 3.61× faster |
| sort | 1,024 elements, non-monotonic, repeated | 14,341.0 | 3,958.5 | 3.62× faster |
| integer true divide | 3 elements, int64 | 573.5 | 158.3 | 3.62× faster |
| integer divide | 3 elements, int64 | 574.0 | 158.4 | 3.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,280.0 | 1,180.0 | 3.63× faster |
| distance | 1,024 elements | 1,860.0 | 512.8 | 3.63× faster |
| rollaxis | 16 × 64 | 535.0 | 147.0 | 3.64× faster |
| stack | 1,024 elements | 1,933.4 | 531.1 | 3.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.0 | 950.0 | 3.65× faster |
| moveaxis | 16 × 64 | 1,744.0 | 476.0 | 3.66× faster |
| take | 3 elements | 640.5 | 174.5 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| 3D vector subtraction | existing row, tuple as left operand | 505.6 | 137.1 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 480.3 | 130.2 | 3.69× faster |
| flatnonzero | 1,024 elements | 3,402.0 | 917.5 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,900.0 | 3.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,515.0 | 675.0 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 492.4 | 132.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| cross | 1,024 × 3 | 16,537.0 | 4,399.8 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 3D vector subtraction | existing row, tuple as right operand | 521.7 | 138.4 | 3.77× faster |
| ravel multi index | 3 elements | 680.5 | 180.5 | 3.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 440.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| identity | 32 × 32 | 1,409.5 | 370.5 | 3.80× faster |
| all | 1,024 elements | 1,663.9 | 435.9 | 3.82× faster |
| empty like | 1,024 elements | 456.0 | 119.0 | 3.83× faster |
| integer operator.matmul | 3 elements, int64 | 515.9 | 134.3 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| squared length | 1,024 elements | 885.6 | 230.3 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 484.9 | 126.0 | 3.85× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 494.2 | 128.2 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 350.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,575.0 | 1,445.0 | 3.86× faster |
| flatnonzero | 3 elements | 799.5 | 207.0 | 3.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 2,800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,515.0 | 1,680.0 | 3.88× faster |
| vecdot | 3 elements | 477.0 | 122.0 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| degrees | 1,024 elements | 1,229.2 | 311.6 | 3.94× faster |
| rad2deg | 1,024 elements | 1,229.7 | 310.0 | 3.97× faster |
| nansum | 1,024 elements, finite/NaN | 4,540.5 | 1,144.0 | 3.97× faster |
| where | 3 elements | 530.2 | 132.8 | 3.99× faster |
| Array protocol: repr | 1,024 int64 elements | 15,993.0 | 4,002.8 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| meshgrid | two 32-element vectors | 7,442.0 | 1,855.5 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,410.0 | 1,340.0 | 4.04× faster |
| unique: return index | 512 elements | 13,290.0 | 3,290.0 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 660.0 | 4.08× faster |
| identity | 2 × 2 | 1,099.0 | 269.0 | 4.09× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,145.0 | 280.0 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 380.0 | 4.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 740.0 | 4.11× faster |
| stack | 3 elements | 1,379.7 | 335.4 | 4.11× faster |
| interp.unordered | 1,024 elements | 43,818.5 | 10,633.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| std | 1,024 elements | 6,951.5 | 1,684.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 210.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,535.0 | 1,330.0 | 4.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,140.0 | 4.17× faster |
| interp.unordered | 3 elements | 673.5 | 161.5 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 335.0 | 4.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 460.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| operator.matmul | 3 elements | 496.5 | 118.0 | 4.21× faster |
| searchsorted | 3 elements | 613.5 | 145.5 | 4.22× faster |
| broadcast shapes | 1,024 elements | 868.5 | 205.5 | 4.23× faster |
| broadcast to | 1,024 elements | 1,543.0 | 364.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,286.0 | 1,008.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 540.0 | 4.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 210.0 | 4.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 520.0 | 4.29× faster |
| full like | 3 elements | 698.0 | 162.5 | 4.30× faster |
| broadcast to | 3 elements | 1,565.5 | 362.5 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 603.2 | 139.6 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,865.0 | 430.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| broadcast shapes | 3 elements | 897.5 | 204.5 | 4.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 380.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| ix  | 1,024 elements | 1,527.3 | 342.7 | 4.46× faster |
| full | 3 elements | 554.0 | 124.0 | 4.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 500.0 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,200.0 | 6,940.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| Array method: mean | 1,024 elements | 1,662.5 | 368.5 | 4.51× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,845.0 | 630.0 | 4.52× faster |
| repeat | 3 elements | 637.5 | 140.5 | 4.54× faster |
| expand dims | 1,024 elements | 1,053.0 | 231.5 | 4.55× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,485.0 | 765.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,635.0 | 6,920.0 | 4.57× faster |
| ravel multi index | 1,024 elements | 3,707.5 | 810.5 | 4.57× faster |
| expand dims | 3 elements | 1,066.5 | 233.0 | 4.58× faster |
| Array method: all | 3 elements | 683.4 | 149.1 | 4.58× faster |
| Array method: sum | 3 elements | 413.3 | 89.9 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,520.0 | 760.0 | 4.63× faster |
| hstack | 1,024 elements | 1,544.7 | 333.5 | 4.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,325.0 | 500.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 150.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.0 | 5,980.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 350.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| interp | 3 elements | 759.5 | 160.5 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ix  | 3 elements | 1,572.7 | 330.0 | 4.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,243.2 | 259.5 | 4.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,670.0 | 5,940.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| argmax | 3 elements | 685.0 | 141.5 | 4.84× faster |
| Array method: any | 1,024 elements | 1,257.0 | 259.5 | 4.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,395.0 | 700.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| fabs | 1,024 elements | 1,573.0 | 323.0 | 4.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,510.0 | 310.0 | 4.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,960.0 | 2,040.0 | 4.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,960.0 | 2,040.0 | 4.88× faster |
| 2D vector cross product | pre-existing rows | 347.1 | 70.3 | 4.94× faster |
| argmin | 3 elements | 699.0 | 140.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,065.0 | 610.0 | 5.02× faster |
| around | 3 elements | 675.5 | 134.0 | 5.04× faster |
| meshgrid | two 3-element vectors | 6,605.5 | 1,303.0 | 5.07× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 185.0 | 5.14× faster |
| inner | 3 elements | 544.5 | 105.5 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 460.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 450.0 | 5.23× faster |
| sum | 1,024 elements | 1,138.6 | 217.4 | 5.24× faster |
| array | 1,024 elements | 21,007.5 | 3,984.4 | 5.27× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 180.0 | 5.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,824.0 | 2,807.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 960.0 | 180.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| zeros like | 1,024 elements | 918.1 | 170.6 | 5.38× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,115.0 | 5,210.0 | 5.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,140.0 | 5,200.0 | 5.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.0 | 550.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,415.0 | 5,160.0 | 5.51× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,470.0 | 5,160.0 | 5.52× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 175.0 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| argwhere | 1,024 elements | 4,085.2 | 715.0 | 5.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,470.0 | 605.0 | 5.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,730.0 | 4,640.0 | 5.76× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 140.0 | 5.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,820.0 | 4,630.0 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 887.5 | 152.5 | 5.82× faster |
| Array method: mean | 3 elements | 1,413.0 | 241.5 | 5.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,170.0 | 4,470.0 | 5.85× faster |
| radians | 1,024 elements | 1,228.9 | 209.7 | 5.86× faster |
| dot | 3 elements | 423.3 | 71.9 | 5.89× faster |
| 3D vector dot product | pre-existing rows | 425.6 | 71.9 | 5.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,665.0 | 450.0 | 5.92× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,345.0 | 4,445.0 | 5.93× faster |
| deg2rad | 1,024 elements | 1,247.8 | 209.8 | 5.95× faster |
| round | 3 elements | 631.6 | 105.9 | 5.96× faster |
| 2D vector dot product | pre-existing rows | 422.2 | 70.4 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,530.0 | 250.0 | 6.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,585.0 | 910.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,445.0 | 3,470.0 | 6.18× faster |
| zeros like: dtype=float | 8 elements | 805.0 | 130.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: logical or | 8 × 3, float64 | 995.0 | 160.0 | 6.22× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 130.0 | 6.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 20,940.0 | 3,300.0 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 140.0 | 6.43× faster |
| Arguments: interp period | 8 elements | 6,110.0 | 950.0 | 6.43× faster |
| unique: return index | 8 elements | 2,900.0 | 450.0 | 6.44× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 180.0 | 6.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 170.0 | 6.53× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 410.0 | 6.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,680.0 | 410.0 | 6.54× faster |
| ones like | 3 elements | 837.5 | 127.5 | 6.57× faster |
| outer | 3 elements | 1,218.5 | 182.5 | 6.68× faster |
| random.uniform | 3 elements | 1,200.0 | 179.0 | 6.70× faster |
| cumsum | 3 elements | 910.0 | 135.5 | 6.72× faster |
| diagflat | 32 elements | 2,745.0 | 407.0 | 6.74× faster |
| ones | 3 elements | 589.1 | 86.8 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 100.0 | 7.00× faster |
| tile | 1,024 elements | 2,228.0 | 315.0 | 7.07× faster |
| mean | 1,024 elements | 1,917.5 | 271.0 | 7.08× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,290.0 | 180.0 | 7.17× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,700.0 | 7.18× faster |
| prod | 3 elements | 934.0 | 130.0 | 7.18× faster |
| linspace: dtype=int64 | 8 samples | 3,390.0 | 470.0 | 7.21× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| hstack | 3 elements | 1,010.9 | 139.4 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 300.0 | 7.33× faster |
| any | 3 elements | 1,212.5 | 165.0 | 7.35× faster |
| isneginf | 3 elements | 916.5 | 124.0 | 7.39× faster |
| squared length | 3 elements | 459.7 | 61.9 | 7.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,225.0 | 25,190.0 | 7.43× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,190.0 | 160.0 | 7.44× faster |
| 3D vector squared length | pre-existing rows | 461.8 | 62.0 | 7.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| interp.periodic | 3 elements | 5,975.5 | 796.0 | 7.51× faster |
| clip | 3 elements | 1,239.7 | 164.8 | 7.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,865.0 | 1,710.0 | 7.52× faster |
| 2D vector squared length | pre-existing rows | 457.5 | 60.5 | 7.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,545.0 | 1,650.0 | 7.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,560.0 | 1,650.0 | 7.61× faster |
| zeros like | 3 elements | 738.1 | 96.8 | 7.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 1,600.0 | 7.69× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| Output reuse: all | 8 × 3, float64 | 1,250.0 | 160.0 | 7.81× faster |
| ptp | 3 elements | 1,497.5 | 191.0 | 7.84× faster |
| diagflat | 3 elements | 2,467.0 | 312.5 | 7.89× faster |
| amax | 3 elements | 894.6 | 112.6 | 7.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 140.0 | 8.00× faster |
| cumprod | 3 elements | 840.1 | 103.8 | 8.09× faster |
| linspace: dtype=float64 | 8 samples | 2,995.0 | 370.0 | 8.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| amin | 3 elements | 892.1 | 107.6 | 8.29× faster |
| Arguments: index memoryview | 8 × 3, float64 | 995.0 | 120.0 | 8.29× faster |
| indices | 2 × 2 | 1,648.5 | 197.5 | 8.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 160.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 150.0 | 8.53× faster |
| linspace: dtype=bool | 8 samples | 3,180.0 | 360.0 | 8.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 200.0 | 8.90× faster |
| isposinf | 3 elements | 1,105.0 | 124.0 | 8.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 280.0 | 9.18× faster |
| sum | 3 elements | 918.7 | 99.9 | 9.20× faster |
| roll | 1,024 elements | 4,094.5 | 443.5 | 9.23× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 300.0 | 9.27× faster |
| squared distance | 3 elements | 769.2 | 81.2 | 9.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 3D vector squared distance | pre-existing rows | 724.6 | 75.1 | 9.65× faster |
| linspace | 1,024 elements | 3,457.4 | 354.4 | 9.76× faster |
| Output reuse: all | 512 × 3, float64 | 4,630.0 | 470.0 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,380.0 | 240.0 | 9.92× faster |
| 3D vector distance | pre-existing rows | 1,149.9 | 114.5 | 10.04× faster |
| distance | 3 elements | 1,151.7 | 114.2 | 10.08× faster |
| any | 1,024 elements | 1,656.5 | 163.5 | 10.13× faster |
| nansum | 3 elements, finite/NaN | 2,364.0 | 233.0 | 10.15× faster |
| 2D vector squared distance | pre-existing rows | 729.2 | 71.8 | 10.16× faster |
| 2D vector distance | pre-existing rows | 1,151.2 | 113.0 | 10.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 230.0 | 10.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 650.0 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,250.0 | 790.0 | 10.44× faster |
| random.randint | 3 elements | 2,473.0 | 235.0 | 10.52× faster |
| all | 3 elements | 1,117.6 | 105.9 | 10.55× faster |
| 3D vector length (norm) | pre-existing rows | 833.3 | 78.4 | 10.63× faster |
| linalg.norm | 3 elements | 842.6 | 78.3 | 10.76× faster |
| 2D vector length (norm) | pre-existing rows | 831.5 | 76.8 | 10.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,850.0 | 170.0 | 10.88× faster |
| mean | 3 elements | 1,663.5 | 152.0 | 10.94× faster |
| linalg.det | 3 × 3 | 1,512.6 | 136.0 | 11.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 650.0 | 11.23× faster |
| determinant | 3 × 3 | 1,534.1 | 136.3 | 11.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 550.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 600.0 | 12.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 600.0 | 12.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,325.0 | 190.0 | 12.24× faster |
| tile | 3 elements | 1,765.0 | 143.0 | 12.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,665.0 | 130.0 | 12.81× faster |
| Output reuse: var | 8 × 3, float64 | 5,565.0 | 430.0 | 12.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 450.0 | 13.11× faster |
| unique: return counts | 8 elements | 5,060.0 | 385.0 | 13.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| argwhere | 3 elements | 1,422.3 | 105.5 | 13.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,685.0 | 635.0 | 13.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| roll | 3 elements | 3,715.0 | 269.0 | 13.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 200.0 | 13.90× faster |
| normalize | 3 elements | 1,289.3 | 92.5 | 13.94× faster |
| Output reuse: std | 8 × 3, float64 | 5,860.0 | 420.0 | 13.95× faster |
| 3D vector normalization | pre-existing rows | 1,327.9 | 93.4 | 14.22× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,590.0 | 520.0 | 14.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,555.0 | 175.0 | 14.60× faster |
| 2D vector normalization | pre-existing rows | 1,333.7 | 91.0 | 14.66× faster |
| unique: axis=0, return counts | 512 × 2 | 136,120.0 | 9,255.0 | 14.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,060.0 | 140.0 | 14.71× faster |
| nanmax | 3 elements, finite/NaN | 1,807.0 | 121.5 | 14.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| linspace | 3 elements | 2,627.8 | 173.8 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,350.0 | 400.0 | 15.88× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 310.0 | 15.97× faster |
| Array protocol: contains | 3 int64 elements | 982.8 | 60.6 | 16.22× faster |
| unique: axis=0, return index | 512 × 2 | 145,265.0 | 8,935.0 | 16.26× faster |
| nanmin | 3 elements, finite/NaN | 1,965.5 | 120.0 | 16.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,125.0 | 9,250.0 | 16.55× faster |
| Arguments: unique options | 8 elements | 8,775.0 | 530.0 | 16.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,795.0 | 330.0 | 17.56× faster |
| Arguments: var correction | 8 × 3, float64 | 5,630.0 | 310.0 | 18.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,620.0 | 290.0 | 19.38× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,110.0 | 300.0 | 20.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,940.0 | 290.0 | 20.48× faster |
| Arguments: std correction | 8 × 3, float64 | 5,985.0 | 290.0 | 20.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 300.0 | 21.33× faster |
| std | 3 elements | 5,514.0 | 209.0 | 26.38× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,840.0 | 660.0 | 27.03× faster |
| unique | 3 elements | 5,300.0 | 188.9 | 28.06× faster |
| isclose | 3 elements | 8,579.0 | 272.0 | 31.54× faster |
| unique: axis=0, return counts | 8 × 2 | 16,405.0 | 470.0 | 34.90× faster |
| unique: axis=0, return index | 8 × 2 | 14,560.0 | 400.0 | 36.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,105.0 | 550.0 | 36.55× faster |
| allclose | 3 elements | 9,617.0 | 179.0 | 53.73× faster |
| cross | 3 elements | 10,157.0 | 96.5 | 105.25× faster |
| 3D vector cross product | pre-existing rows | 10,147.0 | 96.2 | 105.48× faster |
| Array protocol: repr | 3 int64 elements | 11,360.5 | 86.3 | 131.64× faster |
| coplanar | 4 points | 12,635.5 | 66.0 | 191.45× faster |
| coplanar | 1,024 points | 815,526.0 | 987.0 | 826.27× faster |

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
