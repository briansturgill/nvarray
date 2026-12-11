# nvarray common-path full benchmark (arm64, windows)

**2026-12-11 12:19 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1845/1997**
Median nvarray vs NumPy: **2.22× faster** · Average nvarray vs NumPy: **3.73× faster**

This build disables handwritten ARM NEON kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| maximum **NumPy wins** | 1,024 elements | 530.1 | 1,852.7 | 3.50× slower |
| minimum **NumPy wins** | 1,024 elements | 534.3 | 1,853.0 | 3.47× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 1,490.0 | 3.31× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,510.0 | 3.28× slower |
| argmin **NumPy wins** | 1,024 elements | 1,233.0 | 4,040.5 | 3.28× slower |
| argmax **NumPy wins** | 1,024 elements | 1,229.5 | 3,434.0 | 2.79× slower |
| Array method: min **NumPy wins** | 1,024 elements | 536.1 | 1,410.8 | 2.63× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 980.0 | 2,520.0 | 2.57× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 980.0 | 2,520.0 | 2.57× slower |
| fmax **NumPy wins** | 1,024 elements | 547.5 | 1,383.5 | 2.53× slower |
| Array method: max **NumPy wins** | 1,024 elements | 563.3 | 1,402.9 | 2.49× slower |
| fmin.different **NumPy wins** | 1,024 elements | 517.0 | 1,225.5 | 2.37× slower |
| trunc **NumPy wins** | 1,024 elements | 465.0 | 1,082.0 | 2.33× slower |
| rint **NumPy wins** | 1,024 elements | 459.5 | 1,056.0 | 2.30× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 430.0 | 980.0 | 2.28× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,500.0 | 2.27× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,450.0 | 2.23× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 970.0 | 2.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,740.0 | 2.07× slower |
| fmin **NumPy wins** | 1,024 elements | 544.5 | 1,097.5 | 2.02× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 830.0 | 1,660.0 | 2.00× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 910.0 | 1,780.0 | 1.96× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,600.0 | 5,080.0 | 1.95× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 551.9 | 1,059.0 | 1.92× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,200.0 | 2,300.0 | 1.92× slower |
| right shift **NumPy wins** | 1,024 elements | 569.6 | 1,072.1 | 1.88× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 880.0 | 1,610.0 | 1.83× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,800.0 | 1.80× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,270.0 | 1.79× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 890.0 | 1,590.0 | 1.79× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,100.0 | 1.75× slower |
| ptp **NumPy wins** | 1,024 elements | 1,707.5 | 2,950.5 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| random.rand **NumPy wins** | 1,024 elements | 4,063.5 | 6,783.5 | 1.67× slower |
| searchsorted **NumPy wins** | 1,024 elements | 10,158.5 | 16,580.5 | 1.63× slower |
| isnan **NumPy wins** | 1,024 elements | 432.5 | 703.0 | 1.63× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 420.0 | 680.0 | 1.62× slower |
| isfinite **NumPy wins** | 1,024 elements | 437.5 | 707.5 | 1.62× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 720.0 | 1,150.0 | 1.60× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 880.0 | 1,400.0 | 1.59× slower |
| isinf **NumPy wins** | 1,024 elements | 444.5 | 704.0 | 1.58× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,590.0 | 4,070.0 | 1.57× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,440.6 | 2,189.7 | 1.52× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,040.0 | 1,580.0 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 737.0 | 1,091.0 | 1.48× slower |
| left shift **NumPy wins** | 1,024 elements | 552.5 | 784.6 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,030.0 | 7,143.0 | 1.42× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,700.0 | 1.42× slower |
| divmod **NumPy wins** | 1,024 elements | 8,357.5 | 11,775.0 | 1.41× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 465.0 | 650.0 | 1.40× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,550.0 | 1.37× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,943.3 | 10,725.0 | 1.35× slower |
| amin **NumPy wins** | 1,024 elements | 1,016.9 | 1,371.8 | 1.35× slower |
| amax **NumPy wins** | 1,024 elements | 1,064.0 | 1,434.5 | 1.35× slower |
| logical xor **NumPy wins** | 1,024 elements | 990.4 | 1,333.5 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 546.0 | 733.3 | 1.34× slower |
| logical not **NumPy wins** | 1,024 elements | 689.2 | 923.9 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,025.9 | 1,367.0 | 1.33× slower |
| divide **NumPy wins** | 1,024 elements | 529.4 | 704.2 | 1.33× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,422.2 | 1,855.6 | 1.30× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,700.0 | 12,600.0 | 1.30× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 830.0 | 1,070.0 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 17,700.0 | 1.28× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,771.5 | 11,248.0 | 1.28× slower |
| signbit **NumPy wins** | 1,024 elements | 417.0 | 534.5 | 1.28× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 12,400.0 | 1.28× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,426.0 | 1,817.2 | 1.27× slower |
| sign **NumPy wins** | 1,024 elements | 963.0 | 1,224.1 | 1.27× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,456.5 | 1,840.7 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,700.0 | 1.26× slower |
| true divide **NumPy wins** | 1,024 elements | 534.1 | 667.6 | 1.25× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,492.3 | 1,855.6 | 1.24× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,741.6 | 2,144.0 | 1.23× slower |
| round **NumPy wins** | 1,024 elements | 834.4 | 1,015.0 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,500.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 12,300.0 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,439.6 | 1,735.4 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,700.0 | 17,600.0 | 1.20× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 2,060.4 | 2,465.6 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,250.0 | 2,680.0 | 1.19× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,977.9 | 2,354.8 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,500.0 | 12,500.0 | 1.19× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| bitwise or **NumPy wins** | 1,024 elements | 483.2 | 568.1 | 1.18× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,366.0 | 13,313.5 | 1.17× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,860.0 | 15,045.0 | 1.17× slower |
| around **NumPy wins** | 1,024 elements | 900.0 | 1,052.0 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 14,085.0 | 16,430.0 | 1.17× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 715.0 | 820.0 | 1.15× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 498.7 | 568.1 | 1.14× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 633.1 | 714.3 | 1.13× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 725.0 | 815.0 | 1.12× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 730.0 | 810.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,400.0 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 3,500.0 | 1.09× slower |
| bitwise and **NumPy wins** | 1,024 elements | 496.5 | 539.9 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 79.0 | 85.0 | 1.08× slower |
| sinh **NumPy wins** | 1,024 elements | 4,949.0 | 5,299.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 79.0 | 84.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 14,700.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,600.0 | 15,550.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 15,600.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 15,600.0 | 1.06× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,225.0 | 14,020.0 | 1.06× slower |
| invert **NumPy wins** | 1,024 elements | 436.2 | 461.5 | 1.06× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,470.0 | 2,610.0 | 1.06× slower |
| operator.xor **NumPy wins** | 1,024 elements | 500.3 | 528.6 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 21,100.0 | 1.05× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 451.1 | 475.9 | 1.05× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 448.1 | 471.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 82.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 79.0 | 83.0 | 1.05× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 441.3 | 457.8 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,800.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,030.0 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 454.5 | 465.2 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,028.7 | 1,049.5 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,820.0 | 9,990.0 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,600.0 | 11,800.0 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,200.0 | 15,400.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,837.4 | 6,925.9 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,857.8 | 6,925.2 | 1.01× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 524.7 | 529.6 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.4 | 1.01× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 527.6 | 529.5 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 4,724.5 | 4,740.0 | 1.00× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,300.0 | 15,350.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,729.0 | 6,732.0 | 1.00× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 487.8 | 487.9 | 1.00× slower |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,300.0 | 15,300.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 2,200.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| arccos | 1,024 elements | 4,535.1 | 4,531.9 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,700.0 | 10,620.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.1 | 50.7 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 467.0 | 463.3 | 1.01× faster |
| round.decimals | 1,024 elements | 2,202.5 | 2,178.5 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,800.0 | 1.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 8,700.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 7,080.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 14,700.0 | 1.01× faster |
| integer less equal | 1,024 elements, int64 | 474.7 | 466.4 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 8,250.0 | 1.02× faster |
| around.decimals | 1,024 elements | 2,215.5 | 2,172.5 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,400.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,920.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,684.9 | 8,493.2 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| bitwise not | 1,024 elements | 476.3 | 465.2 | 1.02× faster |
| integer absolute | 1,024 elements, int64 | 437.6 | 427.1 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,800.0 | 1.03× faster |
| integer less | 1,024 elements, int64 | 478.9 | 466.2 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,055.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,850.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,700.0 | 8,450.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 4,240.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,990.0 | 11,630.0 | 1.03× faster |
| integer operator.invert | 1,024 elements, int64 | 465.1 | 450.9 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 4,380.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 4,360.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,450.0 | 14,000.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 9,000.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,320.0 | 1.03× faster |
| integer operator.greater equal | 1,024 elements, int64 | 470.5 | 455.1 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 5,500.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 5,300.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,410.0 | 1.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,850.0 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 483.1 | 463.8 | 1.04× faster |
| log1p | 1,024 elements | 4,871.0 | 4,667.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,100.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| sqrt out | 512 elements | 460.0 | 440.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,090.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 8,900.0 | 1.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 14,750.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,255.5 | 4,043.0 | 1.05× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.5 | 435.6 | 1.05× faster |
| arctan | 1,024 elements | 3,607.5 | 3,413.5 | 1.06× faster |
| Array method: tolist | 3 elements | 101.6 | 95.9 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,900.0 | 8,400.0 | 1.06× faster |
| sin | 1,024 elements | 4,150.1 | 3,914.6 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| log2 | 1,024 elements | 3,135.5 | 2,943.0 | 1.07× faster |
| log | 1,024 elements | 3,152.5 | 2,953.0 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 486.9 | 454.9 | 1.07× faster |
| sin out | 512 elements | 2,730.0 | 2,550.0 | 1.07× faster |
| Output reuse: cos | 512 × 3, float64 | 4,305.0 | 4,015.0 | 1.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 488.0 | 454.4 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 7,100.0 | 6,600.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 5,200.0 | 1.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,113.0 | 13,100.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 5,000.0 | 1.08× faster |
| tan | 1,024 elements | 3,821.1 | 3,535.7 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 489.1 | 451.6 | 1.08× faster |
| expm1 | 1,024 elements | 3,007.5 | 2,776.5 | 1.08× faster |
| cos | 1,024 elements | 2,868.7 | 2,646.2 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 208.0 | 191.7 | 1.09× faster |
| Array method: tobytes | 3 elements | 81.9 | 75.3 | 1.09× faster |
| Output reuse: sin | 512 × 3, float64 | 4,780.0 | 4,360.0 | 1.10× faster |
| integer not equal | 1,024 elements, int64 | 517.6 | 471.9 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,731.0 | 10,682.0 | 1.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,395.0 | 2,180.0 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,000.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| exp | 1,024 elements | 2,322.0 | 2,110.0 | 1.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 11,800.0 | 1.10× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,800.0 | 1.11× faster |
| integer abs | 1,024 elements, int64 | 467.8 | 421.3 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 950.0 | 850.0 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,400.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 219.4 | 194.1 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,207.0 | 49,724.0 | 1.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 511.4 | 452.0 | 1.13× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,770.0 | 1,555.0 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 4,900.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 3,200.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 5,000.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 159.5 | 136.5 | 1.17× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 52,904.5 | 45,196.5 | 1.17× faster |
| hypot | 1,024 elements | 3,227.1 | 2,754.1 | 1.17× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 4,300.0 | 1.17× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,660.0 | 2,255.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 176.5 | 149.5 | 1.18× faster |
| Array method: transpose | 3 elements | 175.5 | 148.5 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,600.0 | 1.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,280.0 | 2,760.0 | 1.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 2,100.0 | 1.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 2,100.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.0 | 104.5 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,250.0 | 1.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 2,000.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 3,400.0 | 1.21× faster |
| integer minimum | 1,024 elements, int64 | 555.2 | 459.4 | 1.21× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 1,140.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,790.0 | 3,940.0 | 1.22× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 4,500.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 3,350.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 4,400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,200.0 | 20,150.0 | 1.25× faster |
| power | 3 elements | 287.0 | 229.3 | 1.25× faster |
| clip | 1,024 elements | 1,988.1 | 1,580.5 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 10,100.0 | 1.27× faster |
| count nonzero | 1,024 elements | 593.0 | 467.5 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,740.0 | 20,270.0 | 1.27× faster |
| integer maximum | 1,024 elements, int64 | 553.9 | 436.1 | 1.27× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,305.0 | 2,590.0 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,800.0 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 320.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,845.0 | 20,100.0 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,900.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,605.0 | 36,905.5 | 1.29× faster |
| Array method: prod | 1,024 elements | 1,720.0 | 1,332.0 | 1.29× faster |
| pow | 3 elements | 283.0 | 218.9 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 215.0 | 1.30× faster |
| fromiter | 1,024 elements | 14,512.5 | 11,125.0 | 1.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,950.0 | 9,900.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 1,600.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 10,100.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 2,200.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,050.0 | 21,240.0 | 1.32× faster |
| bincount | 1,024 elements | 1,563.0 | 1,183.0 | 1.32× faster |
| remainder | 3 elements | 291.8 | 220.8 | 1.32× faster |
| Array method: ravel | 3 elements | 98.6 | 74.6 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,130.0 | 5,390.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 98.7 | 74.5 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,250.0 | 21,320.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,000.0 | 4,520.0 | 1.33× faster |
| add | 3 elements | 265.8 | 199.6 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,010.0 | 4,510.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 255.0 | 1.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 1,020.0 | 1.33× faster |
| zeros | 1,024 elements | 246.1 | 184.3 | 1.34× faster |
| Output reuse: divmod | 8 × 3, float64 | 965.0 | 720.0 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,010.0 | 20,125.0 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,709.5 | 39,251.5 | 1.34× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,030.0 | 765.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.0 | 20,195.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| subtract | 3 elements | 265.0 | 196.2 | 1.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,315.0 | 20,190.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 10,200.0 | 1.35× faster |
| multiply | 3 elements | 265.7 | 195.9 | 1.36× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 265.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,389.2 | 1,014.0 | 1.37× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 270.0 | 1.37× faster |
| unique: return counts | 512 elements | 7,730.0 | 5,640.0 | 1.37× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,705.0 | 1,240.0 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| mod | 3 elements | 285.8 | 207.6 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 9,800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| nvarray | 1,024 elements | 250.5 | 180.9 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 9,500.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| float64 | scalar 3 | 111.0 | 79.5 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,820.0 | 11,325.0 | 1.40× faster |
| interp.periodic | 1,024 elements | 25,682.0 | 18,362.0 | 1.40× faster |
| float64 | scalar 1,024 | 110.5 | 79.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,085.0 | 11,485.0 | 1.40× faster |
| nvarray | 3 elements | 135.3 | 96.6 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,700.0 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 620.0 | 440.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,350.0 | 9,450.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 9,200.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 230.0 | 1.41× faster |
| isneginf | 1,024 elements | 1,328.5 | 937.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 760.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,800.0 | 9,700.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 9,900.0 | 1.42× faster |
| concatenate | 3 elements | 444.5 | 312.0 | 1.42× faster |
| iterable | 3 elements | 113.5 | 79.5 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 154.3 | 107.1 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,700.0 | 1.44× faster |
| true divide | 3 elements | 259.2 | 179.7 | 1.44× faster |
| frombuffer | 1,024 elements | 167.5 | 116.0 | 1.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,540.0 | 3,130.0 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 171.5 | 118.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| frombuffer | 3 elements | 168.0 | 115.5 | 1.45× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 350.0 | 1.46× faster |
| mod | 1,024 elements | 7,496.3 | 5,143.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 2,400.0 | 1.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,855.0 | 10,860.0 | 1.46× faster |
| where(condition): 1d | 8 elements | 300.0 | 205.0 | 1.46× faster |
| frombuffer.writable | 3 elements | 172.0 | 117.5 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| empty | 3 elements | 134.1 | 91.0 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| floor divide | 3 elements | 303.9 | 205.8 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,550.0 | 1.48× faster |
| ceil | 1,024 elements | 435.4 | 292.2 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,765.0 | 2,520.0 | 1.49× faster |
| floor | 1,024 elements | 429.4 | 287.3 | 1.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| random.seed | seed value | 1,506.0 | 1,003.0 | 1.50× faster |
| zeros | 3 elements | 142.1 | 94.4 | 1.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| iterable | 1,024 elements | 117.0 | 77.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.0 | 1,550.0 | 1.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,095.0 | 720.0 | 1.52× faster |
| divide | 3 elements | 273.5 | 179.7 | 1.52× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 590.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 8,900.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 8,900.0 | 1.53× faster |
| interp | 1,024 elements | 4,826.5 | 3,158.5 | 1.53× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,330.0 | 19,845.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 660.0 | 1.53× faster |
| 3D vector addition | pre-existing rows | 289.4 | 188.3 | 1.54× faster |
| remainder | 1,024 elements | 7,925.6 | 5,153.5 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 8,600.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 300.0 | 1.55× faster |
| not equal | 1,024 elements | 604.2 | 388.9 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,372.4 | 1,527.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,800.0 | 1,800.0 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,370.0 | 880.0 | 1.56× faster |
| trunc | 3 elements | 274.0 | 176.0 | 1.56× faster |
| abs | 1,024 elements | 427.9 | 274.8 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| greater | 1,024 elements | 638.1 | 409.0 | 1.56× faster |
| less equal | 1,024 elements | 601.8 | 385.7 | 1.56× faster |
| greater equal | 1,024 elements | 633.1 | 405.6 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,600.0 | 1.56× faster |
| equal | 1,024 elements | 637.3 | 407.6 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,300.0 | 8,500.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,500.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.0 | 220.0 | 1.57× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,230.0 | 19,860.0 | 1.57× faster |
| Array method: reshape | 3 elements | 146.4 | 93.0 | 1.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 295.4 | 187.5 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,250.0 | 1.58× faster |
| 3D vector subtraction | pre-existing rows | 284.6 | 180.6 | 1.58× faster |
| absolute | 1,024 elements | 433.6 | 274.9 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 3,600.0 | 1.58× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,935.0 | 1,220.0 | 1.59× faster |
| add | 1,024 elements | 508.1 | 320.2 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 730.0 | 460.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 1,100.0 | 1.59× faster |
| fromiter | 3 elements | 423.5 | 266.0 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.1 | 158.2 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,400.0 | 1.59× faster |
| copysign | 3 elements | 291.0 | 182.5 | 1.59× faster |
| array | 3 elements | 235.3 | 147.3 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,200.0 | 1.60× faster |
| negative | 1,024 elements | 439.5 | 274.8 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,450.0 | 8,400.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,750.0 | 6,700.0 | 1.60× faster |
| 2D vector subtraction | pre-existing rows | 285.8 | 177.8 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,400.0 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 155.0 | 1.61× faster |
| square | 3 elements | 274.5 | 170.0 | 1.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| empty | 1,024 elements | 165.2 | 101.9 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,100.0 | 1.62× faster |
| less | 1,024 elements | 635.0 | 391.1 | 1.62× faster |
| ndim | 1,024 elements | 160.0 | 98.5 | 1.62× faster |
| fabs | 3 elements | 271.0 | 166.5 | 1.63× faster |
| subtract | 1,024 elements | 498.9 | 305.1 | 1.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,470.0 | 1,510.0 | 1.64× faster |
| ndim | 3 elements | 159.5 | 97.5 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 3,600.0 | 1.64× faster |
| vecdot | 1,024 elements | 903.0 | 550.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D vector addition | pre-existing rows | 290.7 | 176.5 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 297.1 | 180.3 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,864.8 | 2,344.4 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,450.0 | 1.66× faster |
| Array method: copy | 3 elements | 170.3 | 102.5 | 1.66× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,715.0 | 1,030.0 | 1.67× faster |
| prod | 1,024 elements | 2,179.5 | 1,308.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,250.0 | 1,350.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| fmin | 3 elements | 301.0 | 180.5 | 1.67× faster |
| sinh | 3 elements | 278.5 | 167.0 | 1.67× faster |
| multiply | 1,024 elements | 541.8 | 324.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 3,400.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,450.0 | 860.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,250.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Array method: flatten | 3 elements | 172.6 | 101.9 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 6,700.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,900.0 | 1.70× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 165.0 | 1.70× faster |
| fmax | 3 elements | 300.0 | 176.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 500.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,350.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 13,210.0 | 7,750.0 | 1.70× faster |
| var | 1,024 elements | 5,776.0 | 3,387.5 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,950.0 | 7,000.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 6,300.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,600.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,800.0 | 1.72× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 430.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.0 | 200.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| arctan | 3 elements | 275.0 | 158.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 6,100.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 1,950.0 | 1,121.3 | 1.74× faster |
| arange | 1,024 elements | 481.5 | 276.1 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 350.0 | 200.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 525.0 | 300.0 | 1.75× faster |
| empty like | 3 elements | 228.5 | 130.5 | 1.75× faster |
| integer floor divide | 3 elements, int64 | 267.0 | 152.4 | 1.75× faster |
| integer add | 1,024 elements, int64 | 490.9 | 280.1 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,050.0 | 2,300.0 | 1.76× faster |
| sin out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| atleast 1d | 1,024 elements | 240.0 | 136.0 | 1.76× faster |
| arcsinh | 3 elements | 292.5 | 165.5 | 1.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,355.0 | 18,870.0 | 1.77× faster |
| integer power | 3 elements, int64 | 272.6 | 153.9 | 1.77× faster |
| expm1 | 3 elements | 275.0 | 155.0 | 1.77× faster |
| atleast 1d | 3 elements | 240.5 | 135.5 | 1.77× faster |
| var | 3 elements | 4,989.5 | 2,811.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| square | 1,024 elements | 460.0 | 258.5 | 1.78× faster |
| arcsin | 3 elements | 283.0 | 159.0 | 1.78× faster |
| rint | 3 elements | 267.0 | 150.0 | 1.78× faster |
| integer not equal | 3 elements, int64 | 269.0 | 150.8 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,730.0 | 18,840.0 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 385.0 | 1.79× faster |
| integer multiply | 3 elements, int64 | 263.8 | 146.9 | 1.80× faster |
| isposinf | 1,024 elements | 1,677.5 | 933.5 | 1.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,465.0 | 7,490.0 | 1.80× faster |
| log1p | 3 elements | 289.5 | 161.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 990.0 | 550.0 | 1.80× faster |
| exp | 3 elements | 269.5 | 149.5 | 1.80× faster |
| 2D vector component-wise division | pre-existing rows | 276.3 | 153.2 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| Output reuse: take | 8 × 3, float64 | 1,120.0 | 620.0 | 1.81× faster |
| size | 1,024 elements | 187.0 | 103.5 | 1.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,325.0 | 6,820.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer less equal | 3 elements, int64 | 265.2 | 146.7 | 1.81× faster |
| flip | 1,024 elements | 364.5 | 201.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 210.0 | 1.81× faster |
| rad2deg | 3 elements | 242.2 | 133.8 | 1.81× faster |
| degrees | 3 elements | 240.1 | 132.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| integer equal | 3 elements, int64 | 267.2 | 147.3 | 1.81× faster |
| size | 3 elements | 187.0 | 103.0 | 1.82× faster |
| integer divmod | 3 elements, int64 | 581.2 | 319.6 | 1.82× faster |
| diagonal | 32 × 32 | 496.5 | 273.0 | 1.82× faster |
| logical xor | 3 elements | 264.9 | 145.4 | 1.82× faster |
| right shift | 3 elements | 265.0 | 145.4 | 1.82× faster |
| fmin.different | 3 elements | 272.5 | 149.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| left shift | 3 elements | 277.8 | 151.8 | 1.83× faster |
| unique | 1,024 elements | 12,487.0 | 6,822.8 | 1.83× faster |
| integer less | 3 elements, int64 | 271.3 | 148.1 | 1.83× faster |
| integer greater | 3 elements, int64 | 270.3 | 147.5 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,450.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,200.0 | 6,100.0 | 1.84× faster |
| log10 | 3 elements | 284.0 | 154.5 | 1.84× faster |
| logical or | 3 elements | 270.6 | 146.9 | 1.84× faster |
| equal | 3 elements | 285.9 | 155.1 | 1.84× faster |
| integer greater equal | 3 elements, int64 | 271.5 | 147.2 | 1.84× faster |
| integer pow | 3 elements, int64 | 271.0 | 146.8 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 490.9 | 265.6 | 1.85× faster |
| radians | 3 elements | 240.1 | 129.8 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| full | 1,024 elements | 702.5 | 379.0 | 1.85× faster |
| not equal | 3 elements | 274.0 | 147.6 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,100.0 | 1.86× faster |
| operator.divmod | 3 elements | 593.6 | 319.1 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,450.0 | 1.86× faster |
| greater | 3 elements | 287.9 | 154.3 | 1.87× faster |
| log2 | 3 elements | 274.5 | 147.0 | 1.87× faster |
| bincount | 3 elements | 279.5 | 149.5 | 1.87× faster |
| deg2rad | 3 elements | 242.9 | 129.8 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| bitwise and | 3 elements | 271.5 | 144.7 | 1.88× faster |
| 3D vector component-wise division | pre-existing rows | 281.7 | 150.1 | 1.88× faster |
| integer remainder | 3 elements, int64 | 274.6 | 146.2 | 1.88× faster |
| integer add | 3 elements, int64 | 263.5 | 140.2 | 1.88× faster |
| Array method: copy | 1,024 elements | 362.5 | 192.5 | 1.88× faster |
| flip | 3 elements | 379.5 | 201.5 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,450.0 | 1,300.0 | 1.88× faster |
| ones | 1,024 elements | 834.1 | 442.3 | 1.89× faster |
| diagonal | 1 × 3 | 514.0 | 272.5 | 1.89× faster |
| Array method: flatten | 1,024 elements | 376.9 | 199.8 | 1.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 270.0 | 1.89× faster |
| less equal | 3 elements | 279.4 | 147.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| bitwise xor | 3 elements | 271.3 | 142.9 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| bitwise or | 3 elements | 271.9 | 142.8 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 2,100.0 | 1.90× faster |
| greater equal | 3 elements | 294.7 | 154.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer mod | 3 elements, int64 | 307.7 | 160.9 | 1.91× faster |
| empty like | 1,024 elements | 252.5 | 132.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| arctan2 | 3 elements | 301.7 | 157.4 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,965.0 | 8,810.0 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 270.0 | 1.93× faster |
| Array method: astype | 3 elements | 223.9 | 116.1 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,100.0 | 16,060.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| less | 3 elements | 286.7 | 146.9 | 1.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: greater | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,333.5 | 681.4 | 1.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,080.0 | 9,220.0 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,900.0 | 3,000.0 | 1.97× faster |
| integer subtract | 3 elements, int64 | 272.7 | 138.6 | 1.97× faster |
| ceil | 3 elements | 245.9 | 124.7 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,725.0 | 15,970.0 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,316.6 | 662.3 | 1.99× faster |
| isscalar | 3 elements | 437.5 | 219.5 | 1.99× faster |
| floor | 3 elements | 245.2 | 123.0 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,320.6 | 662.0 | 1.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,780.0 | 4,400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 170.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| signbit | 3 elements | 276.0 | 137.5 | 2.01× faster |
| logical and | 3 elements | 270.7 | 134.8 | 2.01× faster |
| isscalar | 1,024 elements | 440.0 | 219.0 | 2.01× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,630.0 | 810.0 | 2.01× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,330.0 | 660.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 5,200.0 | 2.02× faster |
| nanmax | 1,024 elements, finite/NaN | 1,883.0 | 932.5 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,600.0 | 1,780.0 | 2.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,200.0 | 8,000.0 | 2.02× faster |
| nanmin | 1,024 elements, finite/NaN | 1,881.5 | 928.0 | 2.03× faster |
| minimum | 3 elements | 269.2 | 132.7 | 2.03× faster |
| linspace: dtype=float64 | 512 samples | 3,490.0 | 1,720.0 | 2.03× faster |
| integer operator.power | 3 elements, int64 | 282.2 | 139.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 335.0 | 165.0 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 7,700.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,700.0 | 2.04× faster |
| arange | 3 elements | 285.6 | 140.0 | 2.04× faster |
| maximum | 3 elements | 270.4 | 132.3 | 2.04× faster |
| integer operator.equal | 3 elements, int64 | 283.7 | 138.8 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 7,550.0 | 2.05× faster |
| isfinite | 3 elements | 279.5 | 136.5 | 2.05× faster |
| isnan | 3 elements | 277.5 | 135.5 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 7,750.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 7,700.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 7,500.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,800.0 | 2.06× faster |
| hypot | 3 elements | 285.7 | 138.9 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,750.0 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,280.0 | 4,510.0 | 2.06× faster |
| concatenate | 1,024 elements | 974.0 | 473.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| isinf | 3 elements | 278.5 | 135.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,300.0 | 7,900.0 | 2.06× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| where | 1,024 elements | 1,192.3 | 572.3 | 2.08× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 575.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,550.0 | 1,700.0 | 2.09× faster |
| repeat | 1,024 elements | 1,749.5 | 837.5 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 515.0 | 246.0 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,060.0 | 1,460.0 | 2.10× faster |
| log | 3 elements | 304.0 | 145.0 | 2.10× faster |
| atleast 2d | 1,024 elements | 405.0 | 193.0 | 2.10× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,480.0 | 1,180.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 2,900.0 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,261.7 | 1,547.8 | 2.11× faster |
| positive | 3 elements | 243.0 | 115.3 | 2.11× faster |
| operator.floordiv | 3 elements | 288.1 | 136.5 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 910.0 | 430.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,410.0 | 1,610.0 | 2.12× faster |
| operator.xor | 3 elements | 283.4 | 133.8 | 2.12× faster |
| atleast 2d | 3 elements | 412.0 | 194.0 | 2.12× faster |
| full like | 1,024 elements | 883.5 | 416.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 2,800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| copy | 1,024 elements | 525.0 | 246.5 | 2.13× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.3 | 135.3 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 527.0 | 247.3 | 2.13× faster |
| Output reuse: round | 8 × 3, float64 | 650.0 | 305.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,035.0 | 950.0 | 2.14× faster |
| Output reuse: invert | 8 × 3, int64 | 280.0 | 130.0 | 2.15× faster |
| array split | 1,024 elements | 4,080.0 | 1,893.5 | 2.15× faster |
| normalize | 1,024 elements | 1,995.0 | 925.0 | 2.16× faster |
| operator.left shift | 3 elements | 284.5 | 131.8 | 2.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 287.7 | 133.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: concatenate | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 286.8 | 132.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,150.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| integer operator.less equal | 3 elements, int64 | 287.1 | 131.9 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 826.3 | 379.4 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 289.3 | 132.8 | 2.18× faster |
| bitwise not | 3 elements | 251.0 | 115.2 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| sin | 3 elements | 262.5 | 120.2 | 2.18× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,645.0 | 3,955.0 | 2.19× faster |
| integer positive | 3 elements, int64 | 254.1 | 116.2 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 800.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| arccos | 3 elements | 251.4 | 114.9 | 2.19× faster |
| copy | 3 elements | 352.5 | 161.0 | 2.19× faster |
| Output reuse: fabs | 8 × 3, float64 | 285.0 | 130.0 | 2.19× faster |
| integer operator.add | 3 elements, int64 | 286.6 | 130.4 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,335.0 | 1,060.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 4,220.0 | 2.20× faster |
| round.decimals | 3 elements | 1,565.0 | 708.0 | 2.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 243.1 | 109.9 | 2.21× faster |
| integer negative | 3 elements, int64 | 244.2 | 110.3 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 277.0 | 125.0 | 2.22× faster |
| cos | 3 elements | 245.4 | 110.7 | 2.22× faster |
| tan | 3 elements | 252.1 | 113.7 | 2.22× faster |
| logical not | 3 elements | 245.9 | 110.9 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 455.0 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| sign | 3 elements | 248.8 | 111.6 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: interp period | 512 elements | 11,085.0 | 4,955.0 | 2.24× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| integer absolute | 3 elements, int64 | 246.5 | 109.9 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| shape | 3 elements | 178.0 | 79.0 | 2.25× faster |
| shape | 1,024 elements | 177.5 | 78.5 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 297.9 | 131.7 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 840.6 | 371.6 | 2.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 294.4 | 130.0 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,065.0 | 470.0 | 2.27× faster |
| Output reuse: add | 8 × 3, float64 | 420.0 | 185.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 299.3 | 131.8 | 2.27× faster |
| operator.right shift | 3 elements | 299.4 | 131.8 | 2.27× faster |
| ones like | 1,024 elements | 1,036.0 | 456.0 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| around.decimals | 3 elements | 1,587.0 | 697.5 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 281.7 | 123.7 | 2.28× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 278.8 | 122.3 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 454.0 | 199.1 | 2.28× faster |
| bitwise invert | 3 elements | 249.8 | 109.5 | 2.28× faster |
| linalg.norm | 1,024 elements | 1,261.8 | 552.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| split | 1,024 elements | 4,498.0 | 1,964.5 | 2.29× faster |
| result type | 1,024 elements | 152.9 | 66.6 | 2.30× faster |
| integer maximum | 3 elements, int64 | 278.7 | 121.3 | 2.30× faster |
| unravel index | 3 elements | 535.5 | 233.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| array equal | 1,024 elements | 1,378.0 | 598.5 | 2.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| array split | 3 elements | 3,448.0 | 1,492.5 | 2.31× faster |
| Arguments: index range | 512 × 3, float64 | 18,060.0 | 7,815.0 | 2.31× faster |
| abs | 3 elements | 246.7 | 106.6 | 2.31× faster |
| eye | 32 × 32 | 1,030.5 | 443.5 | 2.32× faster |
| invert | 3 elements | 254.0 | 109.3 | 2.32× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 605.0 | 260.0 | 2.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,920.0 | 825.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 750.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 300.0 | 2.33× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 115.0 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 449.5 | 191.3 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| result type | 3 elements | 161.0 | 68.3 | 2.36× faster |
| eye | 2 × 2 | 736.0 | 311.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 292.1 | 123.5 | 2.37× faster |
| Output reuse: subtract | 512 × 3, float64 | 710.0 | 300.0 | 2.37× faster |
| transpose | 1 × 3 | 288.0 | 121.5 | 2.37× faster |
| Array method: all | 1,024 elements | 1,171.2 | 493.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 323.0 | 136.0 | 2.38× faster |
| sqrt | 3 elements | 238.6 | 100.1 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 790.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| linspace: retstep=True | 512 samples | 3,240.0 | 1,350.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,900.0 | 6,600.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 6,600.0 | 2.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 700.0 | 290.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,950.0 | 6,600.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,400.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,400.0 | 2.42× faster |
| negative | 3 elements | 260.6 | 107.4 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| array equiv | 1,024 elements | 1,537.5 | 632.5 | 2.43× faster |
| absolute | 3 elements | 259.5 | 106.6 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,950.0 | 6,550.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,735.0 | 710.0 | 2.44× faster |
| indices | 32 × 32 | 2,483.0 | 1,016.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 260.3 | 106.1 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 260.4 | 105.6 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| transpose | 16 × 64 | 298.5 | 121.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| bool | scalar 3 | 193.0 | 77.5 | 2.49× faster |
| bool | scalar 1,024 | 192.0 | 77.0 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 259.3 | 103.8 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| linspace: dtype=bool | 512 samples | 3,955.0 | 1,580.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,610.0 | 640.0 | 2.52× faster |
| isclose | 1,024 elements | 10,871.5 | 4,320.5 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,410.0 | 560.0 | 2.52× faster |
| integer operator.negative | 3 elements, int64 | 258.0 | 102.4 | 2.52× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 460.0 | 2.52× faster |
| divmod | 3 elements | 639.7 | 253.3 | 2.53× faster |
| split | 3 elements | 3,986.5 | 1,578.0 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| nonzero | 3 elements | 410.0 | 162.0 | 2.53× faster |
| Output reuse: sum | 512 × 3, float64 | 4,230.0 | 1,670.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 750.0 | 2.53× faster |
| take | 1,024 elements | 2,465.5 | 972.5 | 2.54× faster |
| column stack | 1,024 elements | 2,386.0 | 940.5 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| count nonzero | 3 elements | 234.5 | 92.0 | 2.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Array method: max | 3 elements | 412.3 | 161.1 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 271.4 | 105.8 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| linspace: dtype=int64 | 512 samples | 4,300.0 | 1,670.0 | 2.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 268.0 | 104.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| unravel index | 1,024 elements | 1,972.5 | 759.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 344.5 | 132.5 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 266.2 | 102.1 | 2.61× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,990.0 | 3,050.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 272.6 | 103.8 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,404.0 | 7,357.7 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: min | 3 elements | 427.4 | 161.0 | 2.65× faster |
| frombuffer.offset | 3 elements | 352.0 | 132.5 | 2.66× faster |
| Output reuse: argmin | 8 × 3, float64 | 665.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 277.7 | 103.9 | 2.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| fliplr | 1,024 elements | 280.0 | 103.5 | 2.71× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 155.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| fliplr | 3 elements | 277.5 | 102.0 | 2.72× faster |
| diag | 32 elements | 1,009.5 | 370.5 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 4,100.0 | 2.73× faster |
| integer divide | 1,024 elements, int64 | 1,762.6 | 644.2 | 2.74× faster |
| where(condition): 2d | 512 × 2 | 4,495.0 | 1,640.0 | 2.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 552.3 | 201.5 | 2.74× faster |
| reshape | 1,024 elements | 480.0 | 175.0 | 2.74× faster |
| integer true divide | 1,024 elements, int64 | 1,767.8 | 644.4 | 2.74× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector negation | pre-existing rows | 263.0 | 95.5 | 2.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,812.5 | 656.5 | 2.76× faster |
| 2D vector negation | pre-existing rows | 262.6 | 95.0 | 2.76× faster |
| Arguments: index range | 8 × 3, float64 | 1,355.0 | 490.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| squeeze | 1 × 3 | 451.0 | 162.5 | 2.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,600.0 | 2.79× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,300.0 | 4,050.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 785.0 | 280.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 1,800.0 | 2.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,010.0 | 360.0 | 2.81× faster |
| sort | 3 elements, non-monotonic | 608.0 | 216.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,450.0 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,100.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,700.0 | 4,150.0 | 2.82× faster |
| identity | 32 × 32 | 1,416.5 | 502.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| allclose | 1,024 elements | 12,099.0 | 4,284.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,020.0 | 7,426.7 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 360.0 | 2.83× faster |
| random.rand | 3 elements | 443.5 | 156.5 | 2.83× faster |
| column stack | 3 elements | 1,348.0 | 475.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,310.0 | 460.0 | 2.85× faster |
| Array method: any | 3 elements | 768.0 | 269.0 | 2.86× faster |
| diag | 3 elements | 778.5 | 272.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,450.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,750.0 | 4,100.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,750.0 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| squared distance | 1,024 elements | 1,481.1 | 516.6 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: var | 512 × 3, float64 | 13,375.0 | 4,650.0 | 2.88× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,060.0 | 1,410.0 | 2.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 554.4 | 192.4 | 2.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,585.0 | 550.0 | 2.88× faster |
| matmul | 1,024 elements | 940.8 | 326.1 | 2.89× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 360.0 | 2.89× faster |
| int64 | scalar 1,024 | 217.0 | 75.0 | 2.89× faster |
| intp | scalar 3 | 217.0 | 75.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 11,300.0 | 3,900.0 | 2.90× faster |
| vstack | 3 elements | 1,441.5 | 497.0 | 2.90× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 1,040.0 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| array equal | 3 elements | 960.0 | 330.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| outer | 1,024 elements | 7,286.0 | 2,498.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 560.9 | 192.1 | 2.92× faster |
| Array method: astype | 1,024 elements | 650.7 | 222.4 | 2.93× faster |
| intp | scalar 1,024 | 218.0 | 74.5 | 2.93× faster |
| array equiv | 3 elements | 1,152.0 | 392.5 | 2.94× faster |
| int64 | scalar 3 | 219.5 | 74.5 | 2.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 556.2 | 188.7 | 2.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 560.1 | 189.8 | 2.95× faster |
| Arguments: unique options | 512 elements | 21,110.0 | 7,150.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Array method: prod | 3 elements | 482.5 | 162.5 | 2.97× faster |
| Array method: sum | 1,024 elements | 615.7 | 206.8 | 2.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 503.8 | 169.2 | 2.98× faster |
| Output reuse: argmax | 8 × 3, float64 | 685.0 | 230.0 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.0 | 250.0 | 2.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 345.0 | 2.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 579.4 | 194.0 | 2.99× faster |
| reshape | 3 elements | 454.5 | 152.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,050.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 586.6 | 195.5 | 3.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,455.0 | 4,480.0 | 3.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 577.6 | 192.0 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 585.0 | 194.2 | 3.01× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 770.0 | 3.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 574.1 | 190.2 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,600.0 | 4,500.0 | 3.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,550.0 | 3.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 559.6 | 184.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,150.0 | 3.04× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,405.0 | 790.0 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 581.1 | 190.6 | 3.05× faster |
| vstack | 1,024 elements | 2,030.0 | 660.5 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 622.0 | 200.6 | 3.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 585.7 | 188.6 | 3.11× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,200.0 | 3.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,295.0 | 7,170.0 | 3.11× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 510.0 | 3.12× faster |
| identity | 2 × 2 | 1,071.5 | 343.5 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 2,000.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 610.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: var correction | 512 × 3, float64 | 14,210.0 | 4,500.0 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 750.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 610.0 | 3.18× faster |
| operator.matmul | 1,024 elements | 920.5 | 289.0 | 3.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,690.0 | 530.0 | 3.19× faster |
| Arguments: searchsorted right | 8 elements | 670.0 | 210.0 | 3.19× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 619.7 | 194.2 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| repeat | 3 elements | 605.5 | 188.5 | 3.21× faster |
| diff | 1,024 elements | 1,628.0 | 504.5 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 590.0 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 593.4 | 183.1 | 3.24× faster |
| matmul | 3 elements | 503.2 | 155.2 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D vector subtraction | existing row, tuple as right operand | 472.3 | 145.5 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 740.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 479.8 | 146.8 | 3.27× faster |
| 2D vector addition | existing row, tuple as right operand | 495.6 | 151.5 | 3.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: std | 512 × 3, float64 | 14,700.0 | 4,490.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,245.0 | 4,345.0 | 3.28× faster |
| Arguments: unique equal nan | 512 elements | 7,905.0 | 2,410.0 | 3.28× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 460.0 | 140.0 | 3.29× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,930.0 | 1,500.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 395.8 | 120.4 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 500.0 | 3.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 500.0 | 3.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 500.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,417.9 | 1,942.9 | 3.30× faster |
| 2D vector addition | existing row, tuple as left operand | 499.1 | 151.0 | 3.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,655.0 | 500.0 | 3.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 475.8 | 143.5 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| positive | 1,024 elements | 689.3 | 206.9 | 3.33× faster |
| diff | 3 elements | 1,316.5 | 395.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,770.0 | 530.0 | 3.34× faster |
| 3D vector addition | existing row, tuple as right operand | 511.5 | 152.8 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 497.9 | 148.6 | 3.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,450.0 | 730.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,534.6 | 1,350.1 | 3.36× faster |
| unique: return index | 512 elements | 14,075.0 | 4,170.0 | 3.38× faster |
| integer true divide | 3 elements, int64 | 572.7 | 169.6 | 3.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.0 | 1,380.0 | 3.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,780.0 | 525.0 | 3.39× faster |
| 3D vector subtraction | existing row, tuple as right operand | 499.3 | 147.0 | 3.40× faster |
| broadcast arrays | 3 elements | 880.5 | 259.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,360.0 | 400.0 | 3.40× faster |
| integer divide | 3 elements, int64 | 577.7 | 169.9 | 3.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,620.0 | 770.0 | 3.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 489.8 | 143.9 | 3.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 491.2 | 144.3 | 3.40× faster |
| trace | 32 × 32 | 781.0 | 229.0 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 496.7 | 145.5 | 3.41× faster |
| 3D vector addition | existing row, tuple as left operand | 494.6 | 144.8 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: std correction | 512 × 3, float64 | 14,855.0 | 4,340.0 | 3.42× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,875.0 | 4,340.0 | 3.43× faster |
| broadcast arrays | 1,024 elements | 847.0 | 247.0 | 3.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 465.8 | 134.7 | 3.46× faster |
| ravel multi index | 3 elements | 658.5 | 190.0 | 3.47× faster |
| nonzero | 1,024 elements | 2,984.5 | 859.5 | 3.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 975.0 | 280.0 | 3.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| moveaxis | 16 × 64 | 1,706.5 | 487.5 | 3.50× faster |
| all | 1,024 elements | 1,593.6 | 455.1 | 3.50× faster |
| determinant | 32 × 32 | 6,761.1 | 1,929.6 | 3.50× faster |
| moveaxis | 1 × 3 | 1,710.0 | 487.5 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,370.0 | 1,530.0 | 3.51× faster |
| 3D vector subtraction | existing row, tuple as left operand | 512.0 | 145.6 | 3.52× faster |
| inner | 1,024 elements | 976.0 | 277.5 | 3.52× faster |
| dot | 1,024 elements | 843.8 | 239.1 | 3.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 492.0 | 139.2 | 3.53× faster |
| trace | 1 × 3 | 767.0 | 217.0 | 3.53× faster |
| distance | 1,024 elements | 1,988.9 | 559.9 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| take | 3 elements | 644.0 | 180.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| stack | 1,024 elements | 1,969.5 | 549.7 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| Output reuse: take | 512 × 3, float64 | 3,495.0 | 970.0 | 3.60× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,885.0 | 1,350.0 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 840.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| rollaxis | 1 × 3 | 537.0 | 148.0 | 3.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,780.0 | 490.0 | 3.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,185.0 | 1,150.0 | 3.64× faster |
| rollaxis | 16 × 64 | 542.5 | 149.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,650.0 | 450.0 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| flatnonzero | 3 elements | 790.5 | 214.0 | 3.69× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 925.0 | 3.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,000.0 | 3.70× faster |
| flatnonzero | 1,024 elements | 3,374.5 | 912.0 | 3.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,570.0 | 2,030.0 | 3.73× faster |
| cross | 1,024 × 3 | 16,825.0 | 4,511.7 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 513.6 | 137.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,490.0 | 1,190.0 | 3.77× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,170.0 | 310.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,745.0 | 460.0 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 950.0 | 250.0 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,230.0 | 3.80× faster |
| integer operator.true divide | 3 elements, int64 | 593.4 | 155.8 | 3.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,531.0 | 1,183.5 | 3.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 360.0 | 3.83× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 240.0 | 3.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 940.0 | 245.0 | 3.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,460.0 | 1,680.0 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,450.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,231.5 | 1,872.5 | 3.86× faster |
| full | 3 elements | 529.5 | 137.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| vecdot | 3 elements | 475.0 | 122.5 | 3.88× faster |
| interp.unordered | 1,024 elements | 41,866.5 | 10,737.5 | 3.90× faster |
| full like | 3 elements | 688.5 | 176.5 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 940.0 | 240.0 | 3.92× faster |
| stack | 3 elements | 1,439.0 | 366.9 | 3.92× faster |
| integer operator.matmul | 3 elements, int64 | 530.4 | 134.6 | 3.94× faster |
| where | 3 elements | 535.7 | 135.8 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,902.0 | 4,028.7 | 3.95× faster |
| searchsorted | 3 elements | 619.5 | 155.5 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 850.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 750.0 | 4.01× faster |
| squared length | 1,024 elements | 921.2 | 229.5 | 4.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 470.0 | 4.02× faster |
| interp.unordered | 3 elements | 674.5 | 167.5 | 4.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,170.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 195.0 | 4.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 695.0 | 4.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 650.0 | 4.09× faster |
| broadcast shapes | 1,024 elements | 851.5 | 207.5 | 4.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 550.0 | 4.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| broadcast to | 1,024 elements | 1,575.5 | 380.0 | 4.15× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,640.0 | 1,360.0 | 4.15× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,660.0 | 400.0 | 4.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 530.0 | 4.17× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,005.0 | 480.0 | 4.18× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 810.0 | 4.19× faster |
| broadcast shapes | 3 elements | 860.5 | 205.5 | 4.19× faster |
| operator.matmul | 3 elements | 507.5 | 121.0 | 4.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 400.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,298.0 | 1,018.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 450.0 | 4.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 440.0 | 4.23× faster |
| interp | 3 elements | 673.5 | 158.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,770.0 | 1,350.0 | 4.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 430.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| std | 1,024 elements | 6,160.0 | 1,429.5 | 4.31× faster |
| Array method: all | 3 elements | 694.5 | 161.1 | 4.31× faster |
| broadcast to | 3 elements | 1,547.0 | 358.5 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 510.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,500.0 | 340.0 | 4.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 340.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 3 elements | 1,527.1 | 342.3 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| Array method: mean | 1,024 elements | 1,657.5 | 366.5 | 4.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,290.0 | 500.0 | 4.58× faster |
| expand dims | 3 elements | 1,059.5 | 231.0 | 4.59× faster |
| hstack | 1,024 elements | 1,543.4 | 335.3 | 4.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| ravel multi index | 1,024 elements | 3,695.0 | 791.5 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,365.0 | 6,280.0 | 4.68× faster |
| fabs | 1,024 elements | 1,566.5 | 334.5 | 4.68× faster |
| around | 3 elements | 687.0 | 146.5 | 4.69× faster |
| Array method: sum | 3 elements | 419.0 | 88.8 | 4.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,560.0 | 750.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,234.9 | 259.1 | 4.77× faster |
| Array method: any | 1,024 elements | 1,282.0 | 268.0 | 4.78× faster |
| ix  | 1,024 elements | 1,618.7 | 338.2 | 4.79× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,570.0 | 745.0 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,620.0 | 5,925.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| argsort | 3 elements, non-monotonic | 786.5 | 162.5 | 4.84× faster |
| argmin | 3 elements | 714.5 | 146.0 | 4.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,985.0 | 2,040.0 | 4.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,990.0 | 2,040.0 | 4.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,090.0 | 630.0 | 4.90× faster |
| argmax | 3 elements | 703.5 | 143.0 | 4.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| degrees | 1,024 elements | 1,226.2 | 248.1 | 4.94× faster |
| inner | 3 elements | 535.0 | 108.0 | 4.95× faster |
| array | 1,024 elements | 21,011.5 | 4,208.5 | 4.99× faster |
| rad2deg | 1,024 elements | 1,225.0 | 245.3 | 4.99× faster |
| 2D vector cross product | pre-existing rows | 347.3 | 69.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 960.0 | 190.0 | 5.05× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,730.0 | 5,285.0 | 5.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 460.0 | 5.07× faster |
| zeros like | 1,024 elements | 928.1 | 181.8 | 5.11× faster |
| sum | 1,024 elements | 1,133.5 | 221.2 | 5.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,795.0 | 5,220.0 | 5.13× faster |
| meshgrid | two 3-element vectors | 6,703.5 | 1,298.5 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 320.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 180.0 | 5.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 180.0 | 5.28× faster |
| radians | 1,024 elements | 1,223.2 | 231.5 | 5.28× faster |
| expand dims | 1,024 elements | 1,308.5 | 247.5 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 795.0 | 150.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 150.0 | 5.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,175.0 | 5,090.0 | 5.34× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 160.0 | 5.44× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,160.0 | 4,960.0 | 5.48× faster |
| Arguments: interp period | 8 elements | 6,230.0 | 1,135.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,940.0 | 4,880.0 | 5.52× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,930.0 | 4,505.0 | 5.53× faster |
| deg2rad | 1,024 elements | 1,222.7 | 220.2 | 5.55× faster |
| Array method: mean | 3 elements | 1,384.0 | 248.5 | 5.57× faster |
| argwhere | 1,024 elements | 4,247.4 | 761.7 | 5.58× faster |
| round | 3 elements | 633.2 | 112.7 | 5.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,415.0 | 4,665.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,740.0 | 480.0 | 5.71× faster |
| 3D vector dot product | pre-existing rows | 412.3 | 70.8 | 5.82× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,775.0 | 4,420.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| dot | 3 elements | 416.7 | 70.8 | 5.89× faster |
| ones | 3 elements | 633.4 | 107.6 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.0 | 310.0 | 5.90× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,680.0 | 280.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,600.0 | 930.0 | 6.02× faster |
| 2D vector dot product | pre-existing rows | 421.5 | 69.5 | 6.06× faster |
| ones like | 3 elements | 832.0 | 136.5 | 6.10× faster |
| Output reuse: prod | 8 × 3, float64 | 1,190.0 | 195.0 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index | 8 elements | 3,040.0 | 490.0 | 6.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 350.0 | 6.29× faster |
| cumsum | 3 elements | 911.5 | 144.5 | 6.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| outer | 3 elements | 1,213.0 | 191.0 | 6.35× faster |
| diagflat | 32 elements | 2,720.5 | 424.0 | 6.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 420.0 | 6.43× faster |
| random.uniform | 3 elements | 1,250.0 | 194.0 | 6.44× faster |
| hstack | 3 elements | 1,079.4 | 167.0 | 6.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,705.0 | 410.0 | 6.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,320.0 | 200.0 | 6.60× faster |
| linspace: dtype=int64 | 8 samples | 3,440.0 | 520.0 | 6.62× faster |
| interp.periodic | 3 elements | 6,097.5 | 919.5 | 6.63× faster |
| Output reuse: isneginf | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 160.0 | 6.81× faster |
| isneginf | 3 elements | 911.0 | 133.0 | 6.85× faster |
| any | 3 elements | 1,182.5 | 172.5 | 6.86× faster |
| prod | 3 elements | 921.5 | 134.0 | 6.88× faster |
| tile | 1,024 elements | 2,274.5 | 327.0 | 6.96× faster |
| mean | 1,024 elements | 1,925.0 | 274.0 | 7.03× faster |
| clip | 3 elements | 1,265.1 | 179.8 | 7.04× faster |
| zeros like | 3 elements | 742.6 | 104.3 | 7.12× faster |
| linspace: dtype=bool | 8 samples | 3,205.0 | 450.0 | 7.12× faster |
| linspace: dtype=float64 | 8 samples | 3,015.0 | 420.0 | 7.18× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 204,125.0 | 28,260.0 | 7.22× faster |
| Output reuse: all | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| squared length | 3 elements | 447.1 | 61.3 | 7.29× faster |
| Output reuse: any | 8 × 3, float64 | 1,245.0 | 170.0 | 7.32× faster |
| diagflat | 3 elements | 2,403.0 | 327.0 | 7.35× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,180.0 | 160.0 | 7.38× faster |
| 3D vector squared length | pre-existing rows | 449.4 | 60.4 | 7.44× faster |
| 2D vector squared length | pre-existing rows | 451.7 | 60.7 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,815.0 | 1,720.0 | 7.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,465.0 | 1,670.0 | 7.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.0 | 1,660.0 | 7.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 140.0 | 7.57× faster |
| ptp | 3 elements | 1,446.0 | 190.5 | 7.59× faster |
| indices | 2 × 2 | 1,654.0 | 217.5 | 7.60× faster |
| cumprod | 3 elements | 863.1 | 111.6 | 7.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,020.0 | 130.0 | 7.85× faster |
| amax | 3 elements | 877.5 | 111.2 | 7.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 150.0 | 8.40× faster |
| amin | 3 elements | 921.8 | 109.2 | 8.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 300.0 | 8.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,220.0 | 260.0 | 8.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,200.0 | 140.0 | 8.57× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 320.0 | 8.69× faster |
| isposinf | 3 elements | 1,148.0 | 131.0 | 8.76× faster |
| sum | 3 elements | 909.8 | 103.2 | 8.82× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,375.0 | 155.0 | 8.87× faster |
| Output reuse: any | 512 × 3, float64 | 4,350.0 | 490.0 | 8.88× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,790.0 | 200.0 | 8.95× faster |
| roll | 1,024 elements | 4,086.0 | 454.5 | 8.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 200.0 | 9.00× faster |
| 3D vector squared distance | pre-existing rows | 706.8 | 77.9 | 9.07× faster |
| linspace | 1,024 elements | 3,504.1 | 386.1 | 9.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| tile | 3 elements | 1,741.0 | 186.0 | 9.36× faster |
| nansum | 3 elements, finite/NaN | 2,317.5 | 245.0 | 9.46× faster |
| any | 1,024 elements | 1,673.0 | 173.0 | 9.67× faster |
| squared distance | 3 elements | 722.9 | 74.4 | 9.72× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,855.0 | 190.0 | 9.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,515.0 | 870.0 | 9.79× faster |
| 2D vector distance | pre-existing rows | 1,165.0 | 118.7 | 9.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,655.0 | 470.0 | 9.90× faster |
| 2D vector squared distance | pre-existing rows | 743.8 | 75.0 | 9.92× faster |
| all | 3 elements | 1,109.2 | 110.5 | 10.04× faster |
| distance | 3 elements | 1,159.0 | 114.3 | 10.14× faster |
| 3D vector distance | pre-existing rows | 1,212.0 | 119.5 | 10.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 230.0 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,370.0 | 230.0 | 10.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 700.0 | 10.36× faster |
| linalg.norm | 3 elements | 816.9 | 78.0 | 10.47× faster |
| random.randint | 3 elements | 2,697.5 | 257.0 | 10.50× faster |
| mean | 3 elements | 1,650.0 | 156.0 | 10.58× faster |
| 2D vector length (norm) | pre-existing rows | 826.4 | 77.0 | 10.73× faster |
| determinant | 3 × 3 | 1,533.7 | 142.0 | 10.80× faster |
| 3D vector length (norm) | pre-existing rows | 859.9 | 78.0 | 11.02× faster |
| linalg.det | 3 × 3 | 1,511.4 | 135.0 | 11.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 600.0 | 11.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 600.0 | 11.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,310.0 | 200.0 | 11.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,000.0 | 500.0 | 12.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,125.0 | 760.0 | 12.01× faster |
| unique: return counts | 8 elements | 5,240.0 | 435.0 | 12.05× faster |
| Arguments: unique options | 8 elements | 8,620.0 | 705.0 | 12.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 600.0 | 12.33× faster |
| Arguments: unique equal nan | 8 elements | 4,830.0 | 390.0 | 12.38× faster |
| Output reuse: var | 8 × 3, float64 | 5,480.0 | 440.0 | 12.45× faster |
| argwhere | 3 elements | 1,422.9 | 112.8 | 12.61× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 130.0 | 12.69× faster |
| normalize | 3 elements | 1,274.1 | 99.0 | 12.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,705.0 | 210.0 | 12.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 550.0 | 12.91× faster |
| 2D vector normalization | pre-existing rows | 1,332.1 | 101.8 | 13.09× faster |
| Output reuse: std | 8 × 3, float64 | 5,775.0 | 440.0 | 13.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,520.0 | 570.0 | 13.19× faster |
| linspace | 3 elements | 2,659.4 | 200.7 | 13.25× faster |
| nanmax | 3 elements, finite/NaN | 1,733.5 | 129.5 | 13.39× faster |
| 3D vector normalization | pre-existing rows | 1,399.6 | 103.8 | 13.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,750.0 | 500.0 | 13.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 500.0 | 13.60× faster |
| roll | 3 elements | 3,750.5 | 273.5 | 13.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 161,910.0 | 11,585.0 | 13.98× faster |
| nanmin | 3 elements, finite/NaN | 1,710.0 | 122.0 | 14.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 500.0 | 14.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 140.0 | 14.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,000.0 | 400.0 | 15.00× faster |
| unique: axis=0, return counts | 512 × 2 | 140,295.0 | 9,140.0 | 15.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 500.0 | 15.60× faster |
| Array protocol: contains | 3 int64 elements | 976.6 | 62.6 | 15.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 400.0 | 15.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,675.0 | 170.0 | 15.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| unique: axis=0, return index | 512 × 2 | 148,755.0 | 9,300.0 | 16.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,540.0 | 330.0 | 16.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,715.0 | 340.0 | 16.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,860.0 | 340.0 | 17.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,860.0 | 330.0 | 17.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,985.0 | 320.0 | 18.70× faster |
| Arguments: std correction | 8 × 3, float64 | 6,235.0 | 330.0 | 18.89× faster |
| std | 3 elements | 5,288.5 | 221.0 | 23.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,860.0 | 720.0 | 24.81× faster |
| unique | 3 elements | 5,200.0 | 204.4 | 25.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,155.0 | 730.0 | 27.61× faster |
| unique: axis=0, return index | 8 × 2 | 14,555.0 | 500.0 | 29.11× faster |
| isclose | 3 elements | 8,244.5 | 274.5 | 30.03× faster |
| unique: axis=0, return counts | 8 × 2 | 16,600.0 | 510.0 | 32.55× faster |
| allclose | 3 elements | 9,410.0 | 183.0 | 51.42× faster |
| 3D vector cross product | pre-existing rows | 10,053.0 | 109.4 | 91.89× faster |
| cross | 3 elements | 10,094.5 | 103.9 | 97.16× faster |
| Array protocol: repr | 3 int64 elements | 11,223.5 | 86.6 | 129.60× faster |
| coplanar | 4 points | 13,646.0 | 71.0 | 192.20× faster |
| coplanar | 1,024 points | 870,394.0 | 989.5 | 879.63× faster |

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
