# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 16:54 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1830/1997**
Median nvarray vs NumPy: **2.13× faster** · Average nvarray vs NumPy: **3.67× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| minimum **NumPy wins** | 1,024 elements | 529.9 | 2,375.8 | 4.48× slower |
| maximum **NumPy wins** | 1,024 elements | 499.3 | 1,939.5 | 3.88× slower |
| argmin **NumPy wins** | 1,024 elements | 1,205.5 | 4,036.5 | 3.35× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,520.0 | 3.30× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 465.0 | 1,500.0 | 3.23× slower |
| argmax **NumPy wins** | 1,024 elements | 1,208.5 | 3,432.5 | 2.84× slower |
| Array method: max **NumPy wins** | 1,024 elements | 504.8 | 1,403.0 | 2.78× slower |
| Array method: min **NumPy wins** | 1,024 elements | 506.6 | 1,373.4 | 2.71× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 830.0 | 2,200.0 | 2.65× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,650.0 | 2.65× slower |
| fmax **NumPy wins** | 1,024 elements | 529.5 | 1,374.5 | 2.60× slower |
| fmin.different **NumPy wins** | 1,024 elements | 497.5 | 1,214.5 | 2.44× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,210.0 | 2.43× slower |
| trunc **NumPy wins** | 1,024 elements | 440.0 | 1,067.5 | 2.43× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,190.0 | 2.41× slower |
| rint **NumPy wins** | 1,024 elements | 436.5 | 1,043.0 | 2.39× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 420.0 | 985.0 | 2.35× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 820.0 | 1,910.0 | 2.33× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 990.0 | 2.25× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 990.0 | 2.25× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 815.0 | 1,680.0 | 2.06× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,770.0 | 2.06× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,150.0 | 2.05× slower |
| fmin **NumPy wins** | 1,024 elements | 528.0 | 1,078.0 | 2.04× slower |
| right shift **NumPy wins** | 1,024 elements | 519.7 | 1,058.1 | 2.04× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 539.6 | 1,046.9 | 1.94× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 685.0 | 1,280.0 | 1.87× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 830.0 | 1,520.0 | 1.83× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,015.0 | 1,820.0 | 1.79× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,100.0 | 1.75× slower |
| ptp **NumPy wins** | 1,024 elements | 1,551.0 | 2,713.5 | 1.75× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,454.5 | 16,325.5 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 700.0 | 1.71× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,799.0 | 6,444.5 | 1.70× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 4,300.0 | 1.69× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 690.0 | 1,160.0 | 1.68× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,300.0 | 1.65× slower |
| isfinite **NumPy wins** | 1,024 elements | 419.0 | 690.5 | 1.65× slower |
| isinf **NumPy wins** | 1,024 elements | 420.5 | 691.5 | 1.64× slower |
| isnan **NumPy wins** | 1,024 elements | 423.0 | 691.5 | 1.63× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,080.0 | 1.58× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,520.0 | 1.57× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,925.0 | 4,530.0 | 1.55× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| copysign **NumPy wins** | 1,024 elements | 710.5 | 1,074.0 | 1.51× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 850.0 | 1,270.0 | 1.49× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,443.6 | 2,131.5 | 1.48× slower |
| logical xor **NumPy wins** | 1,024 elements | 921.8 | 1,352.0 | 1.47× slower |
| left shift **NumPy wins** | 1,024 elements | 499.6 | 732.0 | 1.47× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,700.0 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,587.0 | 6,490.5 | 1.41× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 515.0 | 723.2 | 1.40× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 660.0 | 1.40× slower |
| divide **NumPy wins** | 1,024 elements | 482.8 | 677.3 | 1.40× slower |
| true divide **NumPy wins** | 1,024 elements | 485.2 | 677.4 | 1.40× slower |
| amax **NumPy wins** | 1,024 elements | 974.5 | 1,352.8 | 1.39× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 1,090.0 | 1.38× slower |
| amin **NumPy wins** | 1,024 elements | 965.8 | 1,332.3 | 1.38× slower |
| divmod **NumPy wins** | 1,024 elements | 7,867.2 | 10,655.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,510.4 | 10,104.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,017.2 | 1,356.5 | 1.33× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,029.5 | 10,673.5 | 1.33× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,592.0 | 15,295.5 | 1.32× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,399.5 | 1,840.5 | 1.32× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,401.6 | 1,840.3 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,000.0 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,647.8 | 2,131.5 | 1.29× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,414.4 | 1,824.6 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 11,800.0 | 1.29× slower |
| sign **NumPy wins** | 1,024 elements | 948.0 | 1,214.4 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,700.0 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,300.0 | 1.27× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 1,450.0 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,400.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,700.0 | 1.26× slower |
| signbit **NumPy wins** | 1,024 elements | 400.5 | 499.5 | 1.25× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,394.2 | 1,735.8 | 1.25× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,932.6 | 2,388.4 | 1.24× slower |
| logical not **NumPy wins** | 1,024 elements | 666.4 | 816.2 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,600.0 | 1.22× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 680.0 | 830.0 | 1.22× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,409.3 | 1,720.0 | 1.22× slower |
| round **NumPy wins** | 1,024 elements | 823.4 | 1,002.5 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 12,000.0 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,944.6 | 2,355.3 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,435.0 | 16,080.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,800.0 | 17,600.0 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 873.0 | 1,038.0 | 1.19× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 690.0 | 820.0 | 1.19× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 690.0 | 820.0 | 1.19× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,230.0 | 2,645.0 | 1.19× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 3,500.0 | 1.15× slower |
| sqrt **NumPy wins** | 1,024 elements | 618.2 | 703.1 | 1.14× slower |
| bitwise and **NumPy wins** | 1,024 elements | 464.1 | 526.2 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,280.0 | 2,580.0 | 1.13× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,810.0 | 14,480.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 473.7 | 527.5 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,530.0 | 13,950.0 | 1.11× slower |
| bitwise or **NumPy wins** | 1,024 elements | 480.4 | 527.1 | 1.10× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,400.0 | 1.10× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,400.0 | 1.10× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 411.1 | 447.3 | 1.09× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 477.1 | 517.5 | 1.08× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 480.1 | 517.4 | 1.08× slower |
| invert **NumPy wins** | 1,024 elements | 419.7 | 449.1 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,850.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,850.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| bitwise not **NumPy wins** | 1,024 elements | 422.3 | 449.2 | 1.06× slower |
| operator.xor **NumPy wins** | 1,024 elements | 486.7 | 517.3 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,850.0 | 14,700.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 424.7 | 449.1 | 1.06× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 433.1 | 455.4 | 1.05× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 432.4 | 454.5 | 1.05× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 435.1 | 454.9 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.0 | 1.04× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 437.8 | 454.5 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 14,473.0 | 14,999.0 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 439.2 | 454.6 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,840.0 | 7,050.0 | 1.03× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,068.0 | 2,127.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 14,800.0 | 1.03× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,150.0 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,350.0 | 20,800.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,000.0 | 1.02× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 433.5 | 442.8 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,700.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,815.0 | 10,015.0 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,016.8 | 1,035.7 | 1.02× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 500.6 | 508.1 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,832.7 | 6,916.6 | 1.01× slower |
| round.decimals **NumPy wins** | 1,024 elements | 2,104.0 | 2,129.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,842.5 | 6,907.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.8 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 441.3 | 444.3 | 1.01× slower |
| arccos **NumPy wins** | 1,024 elements | 4,312.5 | 4,335.1 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,707.0 | 4,725.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,715.5 | 6,722.0 | 1.00× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 799.9 | 800.0 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,200.0 | same speed |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 11,100.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.4 | 51.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 110.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 110.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 110.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 110.0 | same speed |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 10,110.0 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 7,110.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,800.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.0 | 8,000.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.9 | 195.2 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| Array method: tolist | 3 elements | 100.0 | 98.5 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,400.0 | 1.02× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.6 | 440.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.9 | 440.6 | 1.02× faster |
| integer absolute | 1,024 elements, int64 | 418.3 | 410.5 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 5,200.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,050.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 6,940.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| integer abs | 1,024 elements, int64 | 418.9 | 410.4 | 1.02× faster |
| integer operator.greater | 1,024 elements, int64 | 451.4 | 441.9 | 1.02× faster |
| arctan2 | 1,024 elements | 8,668.5 | 8,482.4 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,080.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,100.0 | 1.02× faster |
| integer not equal | 1,024 elements, int64 | 466.9 | 455.6 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,800.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 11,050.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,850.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 4,375.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 4,400.0 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 453.6 | 440.5 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,340.0 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,435.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,900.0 | 1.03× faster |
| sinh | 1,024 elements | 4,932.0 | 4,764.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 4,380.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.3 | 78.2 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 4,030.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,420.0 | 4,245.0 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,110.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,800.0 | 1.04× faster |
| log1p | 1,024 elements | 4,848.0 | 4,646.0 | 1.04× faster |
| sqrt out | 512 elements | 470.0 | 450.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 1,570.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,222.5 | 4,032.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,450.0 | 9,000.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,750.0 | 1.05× faster |
| arctan | 1,024 elements | 3,582.0 | 3,406.0 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,800.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 10,900.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,600.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,800.0 | 1.06× faster |
| log2 | 1,024 elements | 3,123.5 | 2,939.5 | 1.06× faster |
| tan | 1,024 elements | 3,706.5 | 3,486.7 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| log | 1,024 elements | 3,138.0 | 2,949.0 | 1.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 2,160.0 | 1.06× faster |
| sin out | 512 elements | 2,750.0 | 2,580.0 | 1.07× faster |
| expm1 | 1,024 elements | 2,962.5 | 2,762.5 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 208.1 | 193.2 | 1.08× faster |
| cos | 1,024 elements | 2,837.9 | 2,632.9 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 4,900.0 | 1.08× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.9 | 440.9 | 1.08× faster |
| sin | 1,024 elements | 4,214.5 | 3,881.7 | 1.09× faster |
| integer operator.absolute | 1,024 elements, int64 | 441.0 | 404.4 | 1.09× faster |
| exp | 1,024 elements | 2,300.5 | 2,097.0 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,450.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 4,600.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.5 | 1.11× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 3,320.0 | 1.12× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 1,165.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,534.0 | 49,156.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 138.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,936.0 | 44,998.5 | 1.13× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,700.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| in-place left shift | 1,024 elements | 800.0 | 700.0 | 1.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,580.0 | 2,235.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,769.0 | 10,091.5 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 699.9 | 600.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: transpose | 3 elements | 174.0 | 149.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 174.0 | 149.0 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 2,050.0 | 1.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 350.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,250.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,300.0 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 385.0 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 2,000.0 | 1.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 300.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,120.0 | 2,600.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,525.0 | 3,760.0 | 1.20× faster |
| hypot | 1,024 elements | 3,034.0 | 2,515.3 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,900.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 380.0 | 1.21× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,200.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,355.0 | 2,750.0 | 1.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 1,250.0 | 1.23× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 4,200.0 | 1.24× faster |
| Arguments: astype copy | 8 × 3, float64 | 130.0 | 105.0 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 250.0 | 1.24× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 290.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.3 | 78.3 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 225.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.2 | 110.1 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.5 | 78.2 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 125.0 | 100.0 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 720.0 | 1.25× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 295.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,320.0 | 20,150.0 | 1.26× faster |
| count nonzero | 1,024 elements | 586.5 | 466.5 | 1.26× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 270.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,690.0 | 1,337.0 | 1.26× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 260.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,610.0 | 20,150.0 | 1.27× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 9,400.0 | 1.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 3,200.0 | 1.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 3,200.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 4,550.0 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 20,100.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 4,540.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,865.0 | 20,100.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,550.0 | 1.29× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 240.0 | 1.29× faster |
| fromiter | 1,024 elements | 13,595.5 | 10,521.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| clip | 1,024 elements | 1,923.5 | 1,484.6 | 1.30× faster |
| power | 3 elements | 269.7 | 207.8 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,469.5 | 35,793.0 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,400.0 | 1.30× faster |
| Output reuse: sinh | 8 × 3, float64 | 390.0 | 300.0 | 1.30× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 1,030.0 | 1.30× faster |
| pow | 3 elements | 270.5 | 207.9 | 1.30× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 230.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,958.5 | 38,885.5 | 1.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,900.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,600.0 | 20,175.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.4 | 1,012.2 | 1.32× faster |
| bincount | 1,024 elements | 1,539.5 | 1,160.5 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,780.0 | 20,170.0 | 1.33× faster |
| float64 | scalar 3 | 107.0 | 80.5 | 1.33× faster |
| subtract | 3 elements | 249.6 | 187.5 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 240.0 | 1.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,910.0 | 20,130.0 | 1.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 9,100.0 | 1.34× faster |
| add | 3 elements | 250.2 | 186.6 | 1.34× faster |
| multiply | 3 elements | 250.4 | 186.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,100.0 | 20,120.0 | 1.35× faster |
| float64 | scalar 1,024 | 106.5 | 79.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| frombuffer.writable | 1,024 elements | 159.5 | 118.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,700.0 | 1.35× faster |
| remainder | 3 elements | 270.2 | 199.6 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 9,800.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,800.0 | 1.36× faster |
| nvarray | 3 elements | 119.5 | 87.7 | 1.36× faster |
| zeros | 1,024 elements | 230.7 | 168.8 | 1.37× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,030.0 | 750.0 | 1.37× faster |
| zeros | 3 elements | 119.8 | 87.2 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 275.0 | 200.0 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 507.0 | 368.1 | 1.38× faster |
| iterable | 3 elements | 107.5 | 78.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 9,400.0 | 1.38× faster |
| isneginf | 1,024 elements | 1,275.5 | 920.5 | 1.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 440.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 9,300.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 9,700.0 | 1.39× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 517.0 | 369.7 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| frombuffer.writable | 3 elements | 164.5 | 117.5 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 770.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| mod | 3 elements | 284.7 | 200.7 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 345.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 9,150.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 9,350.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 9,250.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 3,130.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 11,010.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Array method: reshape | 3 elements | 136.9 | 95.4 | 1.44× faster |
| nvarray | 1,024 elements | 230.8 | 160.7 | 1.44× faster |
| frombuffer | 1,024 elements | 166.0 | 115.5 | 1.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,990.0 | 11,120.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 9,100.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 1,700.0 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 595.0 | 1.45× faster |
| concatenate | 3 elements | 417.0 | 288.0 | 1.45× faster |
| floor divide | 3 elements | 271.1 | 187.2 | 1.45× faster |
| empty | 3 elements | 120.3 | 83.0 | 1.45× faster |
| frombuffer | 3 elements | 166.5 | 114.5 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: tan | 8 × 3, float64 | 335.0 | 230.0 | 1.46× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,845.0 | 10,845.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| mod | 1,024 elements | 7,508.7 | 5,121.4 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 680.0 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 190.0 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| remainder | 1,024 elements | 7,556.4 | 5,120.5 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,150.1 | 1,448.5 | 1.48× faster |
| ceil | 1,024 elements | 411.4 | 275.7 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: rint | 8 × 3, float64 | 255.0 | 170.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| 3D vector subtraction | pre-existing rows | 262.6 | 175.0 | 1.50× faster |
| random.seed | seed value | 1,429.0 | 952.0 | 1.50× faster |
| fromiter | 3 elements | 381.0 | 252.5 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,525.0 | 1.51× faster |
| true divide | 3 elements | 243.4 | 160.6 | 1.52× faster |
| floor | 1,024 elements | 417.9 | 275.7 | 1.52× faster |
| divide | 3 elements | 243.8 | 160.3 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 261.3 | 171.8 | 1.52× faster |
| interp | 1,024 elements | 4,803.0 | 3,157.5 | 1.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.6 | 171.7 | 1.52× faster |
| sin out | 8 elements | 290.0 | 190.0 | 1.53× faster |
| less | 1,024 elements | 589.4 | 385.9 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 3D vector addition | pre-existing rows | 263.0 | 171.4 | 1.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 670.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| trunc | 3 elements | 256.5 | 166.0 | 1.55× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| not equal | 1,024 elements | 592.2 | 383.1 | 1.55× faster |
| empty | 1,024 elements | 141.6 | 91.6 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.8 | 167.4 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,400.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,400.0 | 1.56× faster |
| square | 3 elements | 258.5 | 165.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D vector addition | pre-existing rows | 261.2 | 167.1 | 1.56× faster |
| greater | 1,024 elements | 589.6 | 376.9 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,280.0 | 16,149.0 | 1.57× faster |
| greater equal | 1,024 elements | 592.7 | 378.2 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| equal | 1,024 elements | 591.5 | 375.8 | 1.57× faster |
| abs | 1,024 elements | 413.3 | 262.2 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| negative | 1,024 elements | 415.6 | 263.2 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| less equal | 1,024 elements | 595.5 | 376.7 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,930.0 | 1,220.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,900.0 | 1.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 1,040.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 6,050.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,300.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,100.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 8,100.0 | 1.59× faster |
| array | 3 elements | 219.7 | 137.8 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,900.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 375.0 | 235.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 6,100.0 | 1.60× faster |
| ndim | 1,024 elements | 153.5 | 96.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 799.9 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| copysign | 3 elements | 276.0 | 172.5 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 499.9 | 1.60× faster |
| absolute | 1,024 elements | 419.8 | 262.2 | 1.60× faster |
| var | 1,024 elements | 5,503.5 | 3,432.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,100.0 | 1.60× faster |
| Array method: copy | 3 elements | 167.4 | 104.1 | 1.61× faster |
| var | 3 elements | 4,580.5 | 2,840.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,200.0 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,700.0 | 1.62× faster |
| where(condition): 1d | 8 elements | 275.0 | 170.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| vecdot | 1,024 elements | 890.0 | 548.5 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| empty like | 3 elements | 205.0 | 126.0 | 1.63× faster |
| ndim | 3 elements | 156.5 | 96.0 | 1.63× faster |
| fabs | 3 elements | 256.0 | 156.5 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| squeeze | 1 × 3 | 246.5 | 150.5 | 1.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.2 | 147.5 | 1.64× faster |
| add | 1,024 elements | 483.8 | 294.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| subtract | 1,024 elements | 484.2 | 294.5 | 1.64× faster |
| prod | 1,024 elements | 2,157.5 | 1,311.5 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,197.4 | 2,549.7 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| multiply | 1,024 elements | 487.2 | 295.0 | 1.65× faster |
| fmax | 3 elements | 290.5 | 174.5 | 1.66× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 600.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 999.9 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| fmin | 3 elements | 287.5 | 172.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,800.0 | 1.68× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Array method: flatten | 3 elements | 164.7 | 98.2 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,350.0 | 1,400.0 | 1.68× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.0 | 270.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 810.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,500.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,500.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| arcsinh | 3 elements | 264.0 | 156.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 7,370.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,700.0 | 1.70× faster |
| Output reuse: left shift | 8 × 3, int64 | 460.0 | 270.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 6,100.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| arange | 1,024 elements | 452.8 | 264.7 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,500.0 | 1.71× faster |
| atleast 1d | 3 elements | 226.5 | 132.0 | 1.72× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 390.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 249.2 | 144.8 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 6,100.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,800.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 3,300.0 | 1.73× faster |
| flip | 1,024 elements | 345.0 | 199.5 | 1.73× faster |
| ones | 1,024 elements | 729.1 | 421.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 1,971.1 | 1,136.0 | 1.74× faster |
| sinh | 3 elements | 265.0 | 152.5 | 1.74× faster |
| log1p | 3 elements | 262.5 | 151.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,675.0 | 17,060.0 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 435.0 | 250.0 | 1.74× faster |
| arctan | 3 elements | 261.0 | 150.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 228.0 | 131.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 740.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,495.0 | 8,840.0 | 1.75× faster |
| flip | 3 elements | 347.0 | 197.5 | 1.76× faster |
| rint | 3 elements | 249.5 | 142.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 4,660.0 | 1.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.0 | 580.0 | 1.76× faster |
| isposinf | 1,024 elements | 1,617.5 | 918.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 265.0 | 150.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| arcsin | 3 elements | 263.0 | 148.5 | 1.77× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| integer less equal | 3 elements, int64 | 248.3 | 140.0 | 1.77× faster |
| integer greater equal | 3 elements, int64 | 250.2 | 141.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,340.0 | 17,060.0 | 1.78× faster |
| degrees | 3 elements | 227.2 | 127.6 | 1.78× faster |
| square | 1,024 elements | 439.0 | 246.5 | 1.78× faster |
| diagonal | 1 × 3 | 476.0 | 267.0 | 1.78× faster |
| integer less | 3 elements, int64 | 248.8 | 139.5 | 1.78× faster |
| integer not equal | 3 elements, int64 | 251.2 | 140.8 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| sqrt out | 8 elements | 250.0 | 140.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| integer power | 3 elements, int64 | 248.4 | 139.1 | 1.79× faster |
| integer greater | 3 elements, int64 | 250.3 | 140.1 | 1.79× faster |
| expm1 | 3 elements | 260.5 | 145.5 | 1.79× faster |
| rad2deg | 3 elements | 228.5 | 127.6 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 145.0 | 1.79× faster |
| fmin.different | 3 elements | 256.5 | 143.0 | 1.79× faster |
| size | 1,024 elements | 181.5 | 101.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 257.7 | 143.3 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,050.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 520.0 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 210.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 248.7 | 137.4 | 1.81× faster |
| radians | 3 elements | 227.6 | 125.7 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D vector component-wise division | pre-existing rows | 262.1 | 144.6 | 1.81× faster |
| size | 3 elements | 184.0 | 101.5 | 1.81× faster |
| less equal | 3 elements | 256.9 | 141.7 | 1.81× faster |
| not equal | 3 elements | 255.5 | 140.9 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 550.0 | 1.82× faster |
| deg2rad | 3 elements | 228.4 | 125.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Array method: astype | 3 elements | 202.3 | 110.9 | 1.82× faster |
| less | 3 elements | 255.6 | 140.0 | 1.83× faster |
| integer equal | 3 elements, int64 | 255.5 | 139.7 | 1.83× faster |
| integer remainder | 3 elements, int64 | 249.4 | 136.3 | 1.83× faster |
| bitwise and | 3 elements | 248.2 | 135.6 | 1.83× faster |
| right shift | 3 elements | 247.8 | 135.3 | 1.83× faster |
| integer mod | 3 elements, int64 | 249.7 | 136.3 | 1.83× faster |
| left shift | 3 elements | 247.9 | 135.3 | 1.83× faster |
| log2 | 3 elements | 257.5 | 140.5 | 1.83× faster |
| exp | 3 elements | 257.5 | 140.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| greater | 3 elements | 258.1 | 140.7 | 1.83× faster |
| greater equal | 3 elements | 259.3 | 141.2 | 1.84× faster |
| equal | 3 elements | 256.4 | 139.6 | 1.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,535.0 | 835.0 | 1.84× faster |
| logical or | 3 elements | 253.1 | 137.5 | 1.84× faster |
| full | 1,024 elements | 665.5 | 361.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| bitwise or | 3 elements | 249.0 | 135.1 | 1.84× faster |
| logical xor | 3 elements | 255.3 | 138.5 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| diagonal | 32 × 32 | 490.5 | 266.0 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| bitwise xor | 3 elements | 249.1 | 134.9 | 1.85× faster |
| log10 | 3 elements | 266.5 | 144.0 | 1.85× faster |
| log | 3 elements | 259.5 | 140.0 | 1.85× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 140.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,270.0 | 3,910.0 | 1.86× faster |
| nanmin | 1,024 elements, finite/NaN | 1,724.5 | 926.5 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 467.5 | 250.8 | 1.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,722.0 | 923.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| integer add | 1,024 elements, int64 | 468.9 | 251.1 | 1.87× faster |
| integer subtract | 3 elements, int64 | 247.9 | 132.5 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,550.0 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,265.0 | 4,400.0 | 1.88× faster |
| Array method: flatten | 1,024 elements | 345.9 | 183.6 | 1.88× faster |
| integer add | 3 elements, int64 | 250.5 | 132.9 | 1.88× faster |
| bincount | 3 elements | 271.0 | 143.5 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| operator.divmod | 3 elements | 593.6 | 311.8 | 1.90× faster |
| integer multiply | 3 elements, int64 | 250.2 | 131.4 | 1.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| unique | 1,024 elements | 12,325.5 | 6,440.8 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| arctan2 | 3 elements | 271.9 | 140.3 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 5,000.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,000.0 | 1.94× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,690.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| signbit | 3 elements | 256.5 | 132.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,220.0 | 17,070.0 | 1.95× faster |
| where | 1,024 elements | 1,088.5 | 559.2 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,350.0 | 4,800.0 | 1.95× faster |
| arange | 3 elements | 260.0 | 132.8 | 1.96× faster |
| integer divmod | 3 elements, int64 | 563.0 | 287.5 | 1.96× faster |
| isscalar | 1,024 elements | 445.0 | 226.5 | 1.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,025.0 | 9,170.0 | 1.97× faster |
| round.decimals | 3 elements | 1,426.0 | 724.5 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,615.0 | 17,020.0 | 1.98× faster |
| logical and | 3 elements | 254.8 | 128.9 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,800.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,550.0 | 2,800.0 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 1,190.0 | 1.98× faster |
| isfinite | 3 elements | 262.0 | 131.5 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,296.1 | 650.2 | 1.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,790.0 | 1.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 599.9 | 300.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 620.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,299.4 | 649.7 | 2.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| isinf | 3 elements | 260.0 | 130.0 | 2.00× faster |
| isnan | 3 elements | 262.0 | 130.5 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 241.0 | 120.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,700.0 | 2.01× faster |
| ceil | 3 elements | 231.7 | 114.5 | 2.02× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.5 | 129.2 | 2.02× faster |
| operator.floordiv | 3 elements | 260.6 | 128.7 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 1,900.0 | 2.03× faster |
| isscalar | 3 elements | 440.5 | 217.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| hypot | 3 elements | 252.5 | 124.1 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.4 | 235.5 | 2.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 285.0 | 140.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 480.5 | 235.9 | 2.04× faster |
| full like | 1,024 elements | 822.0 | 403.0 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,975.0 | 1,455.0 | 2.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,530.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 7,600.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 7,550.0 | 2.05× faster |
| operator.left shift | 3 elements | 259.8 | 126.5 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,400.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,274.8 | 1,594.2 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.3 | 127.6 | 2.06× faster |
| floor | 3 elements | 234.4 | 114.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,250.0 | 7,400.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,310.8 | 635.5 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 7,550.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,630.0 | 2.07× faster |
| array split | 1,024 elements | 3,889.5 | 1,881.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.less equal | 3 elements, int64 | 263.3 | 127.1 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 950.0 | 2.07× faster |
| around.decimals | 3 elements | 1,438.0 | 693.0 | 2.08× faster |
| minimum | 3 elements | 254.2 | 122.2 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 764.4 | 367.2 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,300.0 | 2.08× faster |
| operator.right shift | 3 elements | 260.3 | 125.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,700.0 | 2.09× faster |
| operator.xor | 3 elements | 262.0 | 125.4 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| normalize | 1,024 elements | 1,891.1 | 904.4 | 2.09× faster |
| repeat | 1,024 elements | 1,719.0 | 821.5 | 2.09× faster |
| concatenate | 1,024 elements | 977.5 | 467.0 | 2.09× faster |
| atleast 2d | 3 elements | 399.0 | 190.5 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 7,300.0 | 2.10× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,275.0 | 1,085.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 259.8 | 123.9 | 2.10× faster |
| atleast 2d | 1,024 elements | 399.5 | 190.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| shape | 1,024 elements | 164.5 | 78.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| copy | 3 elements | 324.0 | 152.5 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| integer operator.greater equal | 3 elements, int64 | 266.6 | 125.4 | 2.13× faster |
| integer operator.greater | 3 elements, int64 | 267.0 | 125.5 | 2.13× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 470.0 | 2.13× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 915.0 | 430.0 | 2.13× faster |
| result type | 3 elements | 144.2 | 67.7 | 2.13× faster |
| integer operator.equal | 3 elements, int64 | 267.4 | 125.5 | 2.13× faster |
| result type | 1,024 elements | 144.2 | 67.5 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 270.2 | 126.3 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 121.5 | 2.14× faster |
| ones like | 1,024 elements | 957.0 | 446.5 | 2.14× faster |
| arccos | 3 elements | 236.2 | 110.1 | 2.15× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| copy | 1,024 elements | 506.5 | 235.0 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.6 | 360.3 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Array method: copy | 1,024 elements | 400.0 | 184.1 | 2.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,205.9 | 553.7 | 2.18× faster |
| maximum | 3 elements | 254.9 | 117.0 | 2.18× faster |
| array split | 3 elements | 3,258.0 | 1,494.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 530.0 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,285.0 | 4,230.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 229.8 | 104.6 | 2.20× faster |
| tan | 3 elements | 234.2 | 106.6 | 2.20× faster |
| integer negative | 3 elements, int64 | 229.4 | 104.4 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 417.6 | 189.6 | 2.20× faster |
| sin | 3 elements | 238.9 | 108.4 | 2.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,015.0 | 460.0 | 2.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 259.8 | 117.4 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| bitwise not | 3 elements | 229.3 | 103.4 | 2.22× faster |
| integer abs | 3 elements, int64 | 230.2 | 103.7 | 2.22× faster |
| split | 1,024 elements | 4,352.5 | 1,959.0 | 2.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 260.9 | 117.3 | 2.22× faster |
| positive | 3 elements | 231.3 | 103.9 | 2.23× faster |
| cos | 3 elements | 231.3 | 103.7 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| invert | 3 elements | 231.5 | 103.5 | 2.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 1,900.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,250.0 | 1,900.0 | 2.24× faster |
| logical not | 3 elements | 231.7 | 103.5 | 2.24× faster |
| bitwise invert | 3 elements | 230.5 | 102.9 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 262.1 | 116.8 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 233.5 | 103.7 | 2.25× faster |
| integer minimum | 3 elements, int64 | 248.0 | 110.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 248.2 | 109.6 | 2.26× faster |
| unravel index | 3 elements | 498.5 | 219.5 | 2.27× faster |
| transpose | 16 × 64 | 277.5 | 122.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,315.0 | 575.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,795.0 | 4,720.0 | 2.29× faster |
| bool | scalar 3 | 177.5 | 77.5 | 2.29× faster |
| Array method: all | 1,024 elements | 1,133.7 | 493.3 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| sign | 3 elements | 241.0 | 104.1 | 2.32× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| transpose | 1 × 3 | 280.5 | 120.5 | 2.33× faster |
| sqrt | 3 elements | 225.1 | 96.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.0 | 129.0 | 2.33× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 1,330.0 | 2.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 780.0 | 2.35× faster |
| array equal | 1,024 elements | 1,303.0 | 554.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| integer operator.not equal | 3 elements, int64 | 296.0 | 125.7 | 2.35× faster |
| count nonzero | 3 elements | 219.0 | 93.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,450.0 | 2.37× faster |
| negative | 3 elements | 235.0 | 99.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 432.2 | 181.5 | 2.38× faster |
| bool | scalar 1,024 | 185.0 | 77.5 | 2.39× faster |
| absolute | 3 elements | 233.4 | 97.7 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 235.8 | 98.2 | 2.40× faster |
| array equiv | 1,024 elements | 1,491.5 | 621.0 | 2.40× faster |
| abs | 3 elements | 234.7 | 97.7 | 2.40× faster |
| indices | 32 × 32 | 2,396.5 | 997.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,680.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 239.7 | 98.9 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 699.9 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 1,540.0 | 2.44× faster |
| split | 3 elements | 3,821.0 | 1,565.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 6,100.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,100.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,995.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 6,100.0 | 2.45× faster |
| integer operator.positive | 3 elements, int64 | 241.0 | 98.2 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| isclose | 1,024 elements | 10,641.0 | 4,306.0 | 2.47× faster |
| fliplr | 3 elements | 261.5 | 105.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 243.1 | 97.8 | 2.49× faster |
| Array method: max | 3 elements | 370.9 | 149.1 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 6,000.0 | 2.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 630.0 | 2.49× faster |
| reshape | 1,024 elements | 447.5 | 179.5 | 2.49× faster |
| fliplr | 1,024 elements | 262.0 | 105.0 | 2.50× faster |
| linspace: dtype=int64 | 512 samples | 4,110.0 | 1,645.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 97.7 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 150.0 | 2.50× faster |
| Output reuse: vecdot | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 242.3 | 96.6 | 2.51× faster |
| Array method: min | 3 elements | 376.6 | 150.0 | 2.51× faster |
| nonzero | 3 elements | 393.0 | 156.5 | 2.51× faster |
| frombuffer.offset | 1,024 elements | 329.0 | 131.0 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| intp | scalar 3 | 199.5 | 79.0 | 2.53× faster |
| take | 1,024 elements | 2,439.0 | 965.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 260.0 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 244.4 | 96.1 | 2.54× faster |
| column stack | 1,024 elements | 2,351.5 | 918.5 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 243.6 | 94.5 | 2.58× faster |
| Arguments: reshape copy | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,300.0 | 2,805.0 | 2.60× faster |
| frombuffer.offset | 3 elements | 340.5 | 130.5 | 2.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,820.0 | 4,530.0 | 2.61× faster |
| divmod | 3 elements | 588.0 | 225.3 | 2.61× faster |
| allclose | 1,024 elements | 11,812.0 | 4,519.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| integer true divide | 1,024 elements, int64 | 1,674.8 | 640.1 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 710.0 | 2.62× faster |
| integer divide | 1,024 elements, int64 | 1,680.0 | 640.1 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 620.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,657.0 | 7,420.0 | 2.65× faster |
| Array protocol: iter | 1,024 int64 elements | 19,469.0 | 7,348.5 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| Output reuse: argmax | 8 × 3, float64 | 665.0 | 250.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| array equiv | 3 elements | 1,046.0 | 392.0 | 2.67× faster |
| int64 | scalar 3 | 199.0 | 74.5 | 2.67× faster |
| reshape | 3 elements | 446.5 | 167.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,100.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| intp | scalar 1,024 | 207.5 | 77.0 | 2.69× faster |
| Array method: prod | 3 elements | 446.5 | 165.5 | 2.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.7 | 187.4 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 570.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| diag | 32 elements | 967.5 | 354.5 | 2.73× faster |
| int64 | scalar 1,024 | 205.5 | 75.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| array equal | 3 elements | 893.0 | 325.0 | 2.75× faster |
| 3D vector negation | pre-existing rows | 246.0 | 89.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.6 | 186.0 | 2.76× faster |
| Array method: sum | 1,024 elements | 579.2 | 209.8 | 2.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.4 | 184.0 | 2.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.9 | 185.8 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,265.0 | 4,790.0 | 2.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.2 | 189.9 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.3 | 185.5 | 2.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.4 | 183.9 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,702.3 | 611.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| squared distance | 1,024 elements | 1,334.2 | 477.4 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 494.0 | 176.5 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 810.0 | 2.80× faster |
| matmul | 1,024 elements | 908.0 | 324.0 | 2.80× faster |
| 2D vector negation | pre-existing rows | 249.9 | 88.7 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.5 | 189.2 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| linspace: endpoint=False | 512 samples | 2,890.0 | 1,020.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.6 | 179.4 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,140.0 | 4,630.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 537.5 | 189.2 | 2.84× faster |
| unravel index | 1,024 elements | 1,976.5 | 694.5 | 2.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.7 | 186.7 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.2 | 187.2 | 2.86× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 550.0 | 2.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,350.0 | 2,200.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.5 | 90.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 602.5 | 207.5 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| Array method: any | 3 elements | 732.0 | 252.0 | 2.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,700.0 | 2.91× faster |
| diag | 3 elements | 744.0 | 256.0 | 2.91× faster |
| random.rand | 3 elements | 407.0 | 140.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 431.8 | 148.1 | 2.92× faster |
| outer | 1,024 elements | 7,222.5 | 2,470.5 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 770.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.3 | 181.0 | 2.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.7 | 184.7 | 2.93× faster |
| column stack | 3 elements | 1,283.0 | 437.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 635.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Array method: astype | 1,024 elements | 642.0 | 217.8 | 2.95× faster |
| eye | 2 × 2 | 709.0 | 240.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 800.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| eye | 32 × 32 | 1,017.5 | 344.5 | 2.95× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 220.0 | 2.95× faster |
| where(condition): 2d | 512 × 2 | 4,495.0 | 1,520.0 | 2.96× faster |
| Arguments: reshape copy | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,315.0 | 4,500.0 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,250.0 | 4,470.0 | 2.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 515.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,360.0 | 4,490.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.1 | 179.0 | 2.98× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 620.0 | 3.02× faster |
| matmul | 3 elements | 474.8 | 157.3 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,100.0 | 1,350.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| integer divide | 3 elements, int64 | 521.5 | 170.7 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.4 | 136.6 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 13,735.0 | 4,485.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| vstack | 1,024 elements | 1,960.5 | 639.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | existing row, tuple as right operand | 416.0 | 134.5 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| trace | 32 × 32 | 709.0 | 229.0 | 3.10× faster |
| 2D vector subtraction | existing row, tuple as left operand | 419.9 | 135.5 | 3.10× faster |
| integer true divide | 3 elements, int64 | 528.1 | 170.4 | 3.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 500.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 899.9 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| 2D vector addition | existing row, tuple as left operand | 420.4 | 134.7 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 420.8 | 134.7 | 3.12× faster |
| diff | 1,024 elements | 1,554.5 | 497.5 | 3.12× faster |
| operator.matmul | 1,024 elements | 903.0 | 288.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,490.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,175.0 | 3.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 390.0 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 436.5 | 138.0 | 3.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.2 | 130.3 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 290.0 | 3.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.6 | 134.3 | 3.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 740.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,810.0 | 4,330.0 | 3.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,235.0 | 700.0 | 3.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 250.0 | 3.20× faster |
| 3D vector subtraction | existing row, tuple as left operand | 439.7 | 137.4 | 3.20× faster |
| 3D vector addition | existing row, tuple as left operand | 438.9 | 136.9 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,940.0 | 4,330.0 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 580.0 | 3.22× faster |
| linalg.det | 32 × 32 | 6,277.2 | 1,943.7 | 3.23× faster |
| vstack | 3 elements | 1,379.5 | 427.0 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,990.0 | 4,330.0 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.6 | 136.6 | 3.23× faster |
| diff | 3 elements | 1,261.5 | 390.0 | 3.23× faster |
| determinant | 32 × 32 | 6,274.7 | 1,935.9 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.7 | 136.2 | 3.24× faster |
| trace | 1 × 3 | 706.5 | 216.5 | 3.26× faster |
| 3D vector addition | existing row, tuple as right operand | 444.0 | 136.0 | 3.26× faster |
| broadcast arrays | 1,024 elements | 819.0 | 250.5 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| Arguments: unique equal nan | 512 elements | 7,775.0 | 2,370.0 | 3.28× faster |
| Array protocol: iter | 3 int64 elements | 389.9 | 118.8 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| broadcast arrays | 3 elements | 824.0 | 250.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 530.0 | 3.30× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.7 | 132.4 | 3.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 530.0 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.6 | 126.2 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise and | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 480.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,291.4 | 1,274.0 | 3.37× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 500.0 | 3.38× faster |
| ravel multi index | 3 elements | 612.5 | 181.0 | 3.38× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,545.0 | 3.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| meshgrid | two 32-element vectors | 7,026.5 | 2,066.0 | 3.40× faster |
| positive | 1,024 elements | 639.8 | 188.1 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| dot | 1,024 elements | 822.2 | 240.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| take | 3 elements | 617.0 | 179.0 | 3.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 690.0 | 3.45× faster |
| distance | 1,024 elements | 1,777.9 | 514.5 | 3.46× faster |
| inner | 1,024 elements | 948.0 | 274.0 | 3.46× faster |
| integer operator.matmul | 3 elements, int64 | 470.9 | 136.1 | 3.46× faster |
| empty like | 1,024 elements | 417.0 | 120.5 | 3.46× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.6 | 128.4 | 3.46× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,140.0 | 3.46× faster |
| nonzero | 1,024 elements | 2,955.5 | 849.5 | 3.48× faster |
| flatnonzero | 3 elements | 726.5 | 208.5 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,640.0 | 1,330.0 | 3.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| vecdot | 3 elements | 450.0 | 128.5 | 3.50× faster |
| rollaxis | 16 × 64 | 516.0 | 146.5 | 3.52× faster |
| rollaxis | 1 × 3 | 517.5 | 146.5 | 3.53× faster |
| moveaxis | 1 × 3 | 1,691.5 | 478.0 | 3.54× faster |
| all | 1,024 elements | 1,552.4 | 438.1 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| stack | 1,024 elements | 1,905.3 | 534.4 | 3.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,105.0 | 1,990.0 | 3.57× faster |
| moveaxis | 16 × 64 | 1,705.5 | 477.0 | 3.58× faster |
| identity | 32 × 32 | 1,333.5 | 372.0 | 3.58× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,950.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,180.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 160.0 | 3.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 940.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 210.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 599.9 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| full like | 3 elements | 618.0 | 168.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| squared length | 1,024 elements | 850.7 | 230.5 | 3.69× faster |
| flatnonzero | 1,024 elements | 3,333.0 | 903.0 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,130.0 | 305.0 | 3.70× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 450.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 500.0 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,540.0 | 1,470.0 | 3.77× faster |
| cross | 1,024 × 3 | 16,821.5 | 4,457.0 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,800.0 | 3.79× faster |
| integer operator.true divide | 3 elements, int64 | 545.0 | 143.5 | 3.80× faster |
| full | 3 elements | 480.5 | 126.5 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,230.0 | 3.80× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| where | 3 elements | 489.3 | 127.1 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 350.0 | 3.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,412.5 | 1,142.5 | 3.86× faster |
| rad2deg | 1,024 elements | 1,199.7 | 310.4 | 3.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 655.0 | 3.88× faster |
| operator.matmul | 3 elements | 467.5 | 120.5 | 3.88× faster |
| degrees | 1,024 elements | 1,205.4 | 310.6 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,540.0 | 1,680.0 | 3.89× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 290.0 | 3.90× faster |
| identity | 2 × 2 | 1,042.5 | 267.5 | 3.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 750.0 | 3.92× faster |
| interp.unordered | 1,024 elements | 41,593.0 | 10,603.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 801.5 | 204.0 | 3.93× faster |
| interp.unordered | 3 elements | 643.0 | 163.5 | 3.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 535.0 | 3.94× faster |
| broadcast shapes | 3 elements | 807.0 | 204.5 | 3.95× faster |
| unique: return index | 512 elements | 13,070.0 | 3,300.0 | 3.96× faster |
| ix  | 1,024 elements | 1,477.4 | 371.4 | 3.98× faster |
| searchsorted | 3 elements | 602.5 | 151.0 | 3.99× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 550.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 390.0 | 4.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,340.0 | 4.00× faster |
| stack | 3 elements | 1,347.9 | 335.9 | 4.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,340.0 | 4.08× faster |
| std | 1,024 elements | 5,870.5 | 1,431.5 | 4.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 515.0 | 4.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,150.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| interp | 3 elements | 646.0 | 156.0 | 4.14× faster |
| Array method: sum | 3 elements | 374.4 | 90.4 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Array protocol: repr | 1,024 int64 elements | 16,511.0 | 3,982.0 | 4.15× faster |
| repeat | 3 elements | 579.5 | 139.5 | 4.15× faster |
| Array method: mean | 1,024 elements | 1,528.5 | 366.5 | 4.17× faster |
| broadcast to | 3 elements | 1,501.0 | 359.5 | 4.18× faster |
| broadcast to | 1,024 elements | 1,508.5 | 360.5 | 4.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 650.0 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| Array method: all | 3 elements | 643.3 | 152.3 | 4.22× faster |
| cumsum | 1,024 elements | 4,268.0 | 1,010.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 500.0 | 4.30× faster |
| Array protocol: contains | 1,024 int64 elements | 1,137.5 | 263.4 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 510.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 314.1 | 71.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,370.0 | 765.0 | 4.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 760.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 380.0 | 4.45× faster |
| hstack | 1,024 elements | 1,467.5 | 328.2 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,060.0 | 6,935.0 | 4.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,036.0 | 228.5 | 4.53× faster |
| expand dims | 3 elements | 1,038.5 | 228.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,410.0 | 6,860.0 | 4.58× faster |
| ix  | 3 elements | 1,511.8 | 329.5 | 4.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 320.0 | 4.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 715.0 | 4.64× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 620.0 | 4.65× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 200.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 160.0 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,860.0 | 5,940.0 | 4.69× faster |
| ravel multi index | 1,024 elements | 3,672.5 | 776.5 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| fabs | 1,024 elements | 1,536.5 | 322.0 | 4.77× faster |
| argmax | 3 elements | 678.0 | 141.5 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,905.0 | 2,060.0 | 4.81× faster |
| Array method: any | 1,024 elements | 1,212.5 | 252.0 | 4.81× faster |
| argmin | 3 elements | 678.0 | 140.5 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,490.0 | 5,900.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,925.0 | 2,050.0 | 4.84× faster |
| argsort | 3 elements, non-monotonic | 778.5 | 160.5 | 4.85× faster |
| around | 3 elements | 656.5 | 135.0 | 4.86× faster |
| inner | 3 elements | 516.0 | 105.5 | 4.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 460.0 | 4.89× faster |
| sum | 1,024 elements | 1,079.7 | 218.9 | 4.93× faster |
| meshgrid | two 3-element vectors | 6,354.5 | 1,279.5 | 4.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,235.0 | 450.0 | 4.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.0 | 190.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 180.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| zeros like | 1,024 elements | 860.9 | 171.0 | 5.03× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 180.0 | 5.06× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,665.0 | 5,215.0 | 5.11× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,650.0 | 5,210.0 | 5.12× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 160.0 | 5.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 560.0 | 5.16× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,035.0 | 5,190.0 | 5.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,030.0 | 5,170.0 | 5.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,040.0 | 4,750.0 | 5.27× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 140.0 | 5.29× faster |
| Array method: mean | 3 elements | 1,322.0 | 249.5 | 5.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,845.0 | 4,685.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| array | 1,024 elements | 20,995.0 | 3,929.8 | 5.34× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 615.0 | 5.35× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 310.0 | 5.35× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| dot | 3 elements | 389.7 | 72.6 | 5.37× faster |
| 3D vector dot product | pre-existing rows | 390.8 | 72.7 | 5.38× faster |
| 2D vector dot product | pre-existing rows | 387.9 | 72.0 | 5.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,520.0 | 4,650.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,660.0 | 4,640.0 | 5.53× faster |
| argwhere | 1,024 elements | 3,948.9 | 713.8 | 5.53× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 460.0 | 5.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,185.0 | 210.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,203.0 | 211.7 | 5.68× faster |
| ones like | 3 elements | 751.5 | 132.0 | 5.69× faster |
| radians | 1,024 elements | 1,208.5 | 211.6 | 5.71× faster |
| round | 3 elements | 606.7 | 105.6 | 5.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 200.0 | 5.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 180.0 | 5.78× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: isneginf | 8 × 3, float64 | 875.0 | 150.0 | 5.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.0 | 250.0 | 5.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,510.0 | 920.0 | 5.99× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,030.0 | 3,465.0 | 6.07× faster |
| unique: return index | 8 elements | 2,710.0 | 445.0 | 6.09× faster |
| random.uniform | 3 elements | 1,099.5 | 179.5 | 6.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,585.0 | 420.0 | 6.15× faster |
| Arguments: interp period | 8 elements | 5,795.0 | 940.0 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 20,405.0 | 3,290.0 | 6.20× faster |
| ones | 3 elements | 548.3 | 87.9 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 410.0 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| cumsum | 3 elements | 860.0 | 135.5 | 6.35× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 190.0 | 6.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 190.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| diagflat | 32 elements | 2,646.5 | 412.5 | 6.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 280.0 | 6.46× faster |
| outer | 3 elements | 1,195.0 | 184.5 | 6.48× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 490.0 | 6.49× faster |
| mean | 1,024 elements | 1,806.5 | 278.0 | 6.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,250.0 | 190.0 | 6.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| prod | 3 elements | 899.5 | 136.0 | 6.61× faster |
| interp.periodic | 3 elements | 5,500.0 | 825.5 | 6.66× faster |
| hstack | 3 elements | 958.7 | 142.7 | 6.72× faster |
| squared length | 3 elements | 425.0 | 62.8 | 6.77× faster |
| 3D vector squared length | pre-existing rows | 426.9 | 63.0 | 6.78× faster |
| 2D vector squared length | pre-existing rows | 427.1 | 62.4 | 6.84× faster |
| ptp | 3 elements | 1,318.0 | 192.5 | 6.85× faster |
| isneginf | 3 elements | 860.5 | 125.0 | 6.88× faster |
| tile | 1,024 elements | 2,191.5 | 314.5 | 6.97× faster |
| clip | 3 elements | 1,175.6 | 168.3 | 6.99× faster |
| zeros like | 3 elements | 682.8 | 96.8 | 7.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,130.0 | 160.0 | 7.06× faster |
| diagflat | 3 elements | 2,233.5 | 316.0 | 7.07× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 145.0 | 7.10× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 150.0 | 7.13× faster |
| any | 3 elements | 1,202.5 | 163.5 | 7.35× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 380.0 | 7.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,805.0 | 1,720.0 | 7.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,660.0 | 7.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,530.0 | 1,660.0 | 7.55× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 160.0 | 7.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,850.0 | 25,435.0 | 7.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 170.0 | 7.59× faster |
| cumprod | 3 elements | 826.6 | 105.7 | 7.82× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 270.0 | 7.85× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 220.0 | 7.86× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 220.0 | 7.86× faster |
| amax | 3 elements | 842.1 | 107.0 | 7.87× faster |
| amin | 3 elements | 841.8 | 106.9 | 7.87× faster |
| indices | 2 × 2 | 1,542.0 | 195.0 | 7.91× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 370.0 | 8.05× faster |
| isposinf | 3 elements | 1,034.0 | 124.0 | 8.34× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 310.0 | 8.42× faster |
| sum | 3 elements | 866.5 | 101.7 | 8.52× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| roll | 1,024 elements | 3,894.0 | 453.0 | 8.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 250.0 | 8.72× faster |
| 3D vector squared distance | pre-existing rows | 668.6 | 76.3 | 8.76× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 490.0 | 8.80× faster |
| squared distance | 3 elements | 670.1 | 75.4 | 8.89× faster |
| linspace | 1,024 elements | 3,167.5 | 353.7 | 8.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 661.2 | 72.9 | 9.07× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.0 | 240.0 | 9.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector distance | pre-existing rows | 1,066.8 | 114.7 | 9.30× faster |
| distance | 3 elements | 1,080.4 | 115.9 | 9.32× faster |
| 2D vector distance | pre-existing rows | 1,072.6 | 113.2 | 9.48× faster |
| random.randint | 3 elements | 2,262.5 | 237.5 | 9.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,770.0 | 185.0 | 9.57× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 480.0 | 9.58× faster |
| nansum | 3 elements, finite/NaN | 2,265.0 | 236.0 | 9.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,910.0 | 810.0 | 9.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 699.9 | 9.79× faster |
| linalg.norm | 3 elements | 773.4 | 78.9 | 9.80× faster |
| any | 1,024 elements | 1,622.0 | 164.0 | 9.89× faster |
| mean | 3 elements | 1,590.5 | 160.5 | 9.91× faster |
| 3D vector length (norm) | pre-existing rows | 783.2 | 78.8 | 9.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| all | 3 elements | 1,057.6 | 105.4 | 10.03× faster |
| 2D vector length (norm) | pre-existing rows | 778.3 | 77.3 | 10.07× faster |
| determinant | 3 × 3 | 1,385.5 | 136.3 | 10.17× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 150.0 | 10.20× faster |
| linalg.det | 3 × 3 | 1,414.1 | 136.0 | 10.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,235.0 | 210.0 | 10.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 550.0 | 11.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 499.9 | 11.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 500.0 | 11.30× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 160.0 | 11.81× faster |
| tile | 3 elements | 1,681.0 | 141.5 | 11.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| unique: return counts | 8 elements | 4,830.0 | 400.0 | 12.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,215.0 | 425.0 | 12.27× faster |
| argwhere | 3 elements | 1,321.0 | 105.2 | 12.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,665.0 | 210.0 | 12.69× faster |
| normalize | 3 elements | 1,203.3 | 93.6 | 12.86× faster |
| nanmin | 3 elements, finite/NaN | 1,564.5 | 121.0 | 12.93× faster |
| Output reuse: std | 8 × 3, float64 | 5,455.0 | 420.0 | 12.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,315.0 | 640.0 | 12.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 3D vector normalization | pre-existing rows | 1,236.3 | 93.4 | 13.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 190.0 | 13.26× faster |
| nanmax | 3 elements, finite/NaN | 1,642.0 | 123.0 | 13.35× faster |
| roll | 3 elements | 3,634.0 | 267.5 | 13.59× faster |
| 2D vector normalization | pre-existing rows | 1,255.1 | 91.3 | 13.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| linspace | 3 elements | 2,419.1 | 174.4 | 13.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,325.0 | 520.0 | 14.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| Arguments: unique equal nan | 8 elements | 4,670.0 | 320.0 | 14.59× faster |
| Arguments: unique options | 8 elements | 8,180.0 | 560.0 | 14.61× faster |
| Array protocol: contains | 3 int64 elements | 884.9 | 60.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| unique: axis=0, return counts | 512 × 2 | 138,065.0 | 9,320.0 | 14.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,350.0 | 400.0 | 15.88× faster |
| Arguments: var correction | 8 × 3, float64 | 5,290.0 | 325.0 | 16.28× faster |
| unique: axis=0, return index | 512 × 2 | 147,875.0 | 8,940.0 | 16.54× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,545.0 | 9,380.0 | 16.58× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,375.0 | 320.0 | 16.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,260.0 | 300.0 | 17.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,585.0 | 300.0 | 18.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 300.0 | 18.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,635.0 | 300.0 | 18.78× faster |
| std | 3 elements | 4,935.5 | 208.0 | 23.73× faster |
| unique | 3 elements | 4,900.0 | 190.2 | 25.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,325.0 | 670.0 | 25.86× faster |
| isclose | 3 elements | 7,900.5 | 267.0 | 29.59× faster |
| unique: axis=0, return index | 8 × 2 | 13,975.0 | 420.0 | 33.27× faster |
| unique: axis=0, return counts | 8 × 2 | 15,875.0 | 470.0 | 33.78× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,375.0 | 570.0 | 33.99× faster |
| allclose | 3 elements | 9,004.0 | 181.5 | 49.61× faster |
| 3D vector cross product | pre-existing rows | 9,757.5 | 98.2 | 99.36× faster |
| cross | 3 elements | 9,826.0 | 98.0 | 100.27× faster |
| Array protocol: repr | 3 int64 elements | 11,244.5 | 87.8 | 128.07× faster |
| coplanar | 4 points | 12,209.5 | 66.0 | 184.99× faster |
| coplanar | 1,024 points | 758,034.5 | 987.5 | 767.63× faster |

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
