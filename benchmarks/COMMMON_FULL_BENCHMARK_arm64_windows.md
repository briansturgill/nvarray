# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 19:39 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1837/1997**
Median nvarray vs NumPy: **2.18× faster** · Average nvarray vs NumPy: **3.69× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,400.0 | 45,250.0 | 5.39× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,400.0 | 45,300.0 | 4.82× slower |
| argmin **NumPy wins** | 1,024 elements | 1,196.0 | 4,031.5 | 3.37× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 455.0 | 1,510.0 | 3.32× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,490.0 | 3.24× slower |
| minimum **NumPy wins** | 1,024 elements | 495.9 | 1,492.1 | 3.01× slower |
| maximum **NumPy wins** | 1,024 elements | 497.8 | 1,495.9 | 3.01× slower |
| argmax **NumPy wins** | 1,024 elements | 1,205.0 | 3,439.0 | 2.85× slower |
| fmax **NumPy wins** | 1,024 elements | 548.5 | 1,373.5 | 2.50× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,990.0 | 2.43× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,990.0 | 2.43× slower |
| fmin.different **NumPy wins** | 1,024 elements | 510.0 | 1,208.0 | 2.37× slower |
| trunc **NumPy wins** | 1,024 elements | 459.0 | 1,067.5 | 2.33× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,400.0 | 2.29× slower |
| rint **NumPy wins** | 1,024 elements | 458.5 | 1,041.0 | 2.27× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,300.0 | 2.19× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, reversed | 750.0 | 1,600.0 | 2.13× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,760.0 | 2.05× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| right shift **NumPy wins** | 1,024 elements | 527.7 | 1,055.4 | 2.00× slower |
| fmin **NumPy wins** | 1,024 elements | 545.0 | 1,074.0 | 1.97× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, reversed | 800.0 | 1,550.0 | 1.94× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,280.0 | 1.91× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 549.5 | 1,046.7 | 1.90× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,600.0 | 1.84× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,560.0 | 4,520.0 | 1.77× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 4,200.0 | 1.75× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,160.0 | 1.73× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,871.0 | 16,971.5 | 1.72× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 405.0 | 690.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,783.5 | 6,429.5 | 1.70× slower |
| Array method: max **NumPy wins** | 1,024 elements | 505.9 | 858.8 | 1.70× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,200.0 | 1.68× slower |
| Array method: min **NumPy wins** | 1,024 elements | 514.5 | 858.7 | 1.67× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,000.0 | 1.67× slower |
| isnan **NumPy wins** | 1,024 elements | 434.0 | 708.5 | 1.63× slower |
| isfinite **NumPy wins** | 1,024 elements | 429.0 | 692.0 | 1.61× slower |
| isinf **NumPy wins** | 1,024 elements | 437.0 | 696.5 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,070.0 | 1.58× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 4,300.0 | 1.56× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 960.0 | 1,500.0 | 1.56× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,409.3 | 2,137.0 | 1.52× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,270.0 | 1.51× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 733.0 | 1,076.0 | 1.47× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,600.0 | 1.45× slower |
| left shift **NumPy wins** | 1,024 elements | 505.1 | 730.1 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 925.7 | 1,322.7 | 1.43× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,600.0 | 6,482.0 | 1.41× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 820.0 | 1,145.0 | 1.40× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 820.0 | 1,140.0 | 1.39× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 520.6 | 721.7 | 1.39× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 650.0 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 3,500.0 | 1.37× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 780.0 | 1,070.0 | 1.37× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,574.0 | 2,135.3 | 1.36× slower |
| divmod **NumPy wins** | 1,024 elements | 7,862.1 | 10,645.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,514.2 | 10,116.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,009.9 | 1,353.8 | 1.34× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,419.4 | 1,861.5 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,000.0 | 1.30× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,211.5 | 10,666.0 | 1.30× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,440.8 | 1,860.3 | 1.29× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,418.6 | 1,825.3 | 1.29× slower |
| signbit **NumPy wins** | 1,024 elements | 415.0 | 533.5 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 17,800.0 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 11,700.0 | 1.28× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 910.0 | 1,155.0 | 1.27× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 1,150.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,800.0 | 1.26× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,250.0 | 1.25× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 665.0 | 820.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,800.0 | 12,050.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,700.0 | 1.23× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,432.4 | 1,758.1 | 1.23× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 670.0 | 820.0 | 1.22× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 670.0 | 820.0 | 1.22× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 1,400.0 | 1.22× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,901.5 | 2,308.1 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,418.0 | 1,720.3 | 1.21× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,650.0 | 2,000.0 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,919.7 | 2,317.9 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| logical not **NumPy wins** | 1,024 elements | 676.7 | 815.4 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,750.0 | 17,700.0 | 1.20× slower |
| round **NumPy wins** | 1,024 elements | 834.3 | 1,000.3 | 1.20× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,380.0 | 16,040.0 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,190.0 | 2,620.0 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,230.0 | 2,580.0 | 1.16× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| around **NumPy wins** | 1,024 elements | 910.5 | 1,033.5 | 1.14× slower |
| sqrt **NumPy wins** | 1,024 elements | 621.5 | 703.5 | 1.13× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,790.0 | 14,470.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| bitwise and **NumPy wins** | 1,024 elements | 471.2 | 525.8 | 1.12× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 473.1 | 526.5 | 1.11× slower |
| bitwise or **NumPy wins** | 1,024 elements | 472.8 | 524.7 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,530.0 | 13,905.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,400.0 | 1.10× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 450.5 | 488.6 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,900.0 | 1.07× slower |
| log1p **NumPy wins** | 1,024 elements | 4,928.5 | 5,281.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 15,000.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,800.0 | 1.06× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 486.6 | 516.5 | 1.06× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 422.5 | 446.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,900.0 | 20,800.0 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 492.5 | 514.6 | 1.04× slower |
| operator.xor **NumPy wins** | 1,024 elements | 494.4 | 516.4 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 427.1 | 445.6 | 1.04× slower |
| bitwise not **NumPy wins** | 1,024 elements | 427.7 | 445.6 | 1.04× slower |
| invert **NumPy wins** | 1,024 elements | 431.4 | 447.9 | 1.04× slower |
| ptp **NumPy wins** | 1,024 elements | 1,635.0 | 1,691.5 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,550.0 | 14,000.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,800.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,020.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,800.0 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 495.8 | 509.4 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 453.8 | 464.8 | 1.02× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 505.7 | 517.3 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,013.6 | 1,035.5 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 446.4 | 456.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 14,750.0 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 449.5 | 458.5 | 1.02× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 433.0 | 441.3 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,820.0 | 10,000.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 14,000.0 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 447.8 | 454.2 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,700.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,700.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,838.4 | 6,919.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,841.8 | 6,918.4 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 79.0 | 79.5 | 1.01× slower |
| around.decimals **NumPy wins** | 1,024 elements | 2,135.0 | 2,146.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 51.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 51.4 | 1.00× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 443.9 | 444.6 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,200.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,200.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 11,100.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| log | 1,024 elements | 3,178.0 | 3,175.5 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 10,080.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,000.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 7,080.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,200.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| round.decimals | 1,024 elements | 2,160.0 | 2,121.5 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,150.0 | 8,000.0 | 1.02× faster |
| Array method: tolist | 3 elements | 101.5 | 99.6 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,664.2 | 8,481.1 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,920.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 9,000.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,800.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| arcsinh | 1,024 elements | 6,890.0 | 6,725.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.9 | 193.9 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,060.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 11,030.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,330.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 4,380.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 4,230.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,495.0 | 4,350.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| sinh | 1,024 elements | 4,935.5 | 4,763.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 11,000.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 4,020.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 82.1 | 79.1 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,410.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 4,360.0 | 1.04× faster |
| tan | 1,024 elements | 3,714.4 | 3,574.8 | 1.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 3,800.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 11,100.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 4,900.0 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 458.0 | 440.0 | 1.04× faster |
| integer abs | 1,024 elements, int64 | 432.6 | 415.4 | 1.04× faster |
| integer operator.less | 1,024 elements, int64 | 458.9 | 440.4 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 473.9 | 453.8 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 463.1 | 443.4 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| integer operator.equal | 1,024 elements, int64 | 460.4 | 440.1 | 1.05× faster |
| arcsin | 1,024 elements | 4,228.5 | 4,040.5 | 1.05× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,625.0 | 1,550.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,090.0 | 1.05× faster |
| log10 | 1,024 elements | 5,016.0 | 4,778.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| integer absolute | 1,024 elements, int64 | 430.1 | 409.5 | 1.05× faster |
| sqrt out | 512 elements | 465.0 | 440.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,250.0 | 8,750.0 | 1.06× faster |
| arctan | 1,024 elements | 3,597.0 | 3,399.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,800.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| sin out | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| log2 | 1,024 elements | 3,178.0 | 2,977.5 | 1.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 2,160.0 | 1.07× faster |
| sin | 1,024 elements | 4,161.5 | 3,887.1 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,500.0 | 1.08× faster |
| cos | 1,024 elements | 2,844.6 | 2,632.8 | 1.08× faster |
| expm1 | 1,024 elements | 3,036.0 | 2,802.5 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,700.0 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 4,700.0 | 1.09× faster |
| integer operator.absolute | 1,024 elements, int64 | 438.5 | 402.1 | 1.09× faster |
| integer operator.not equal | 1,024 elements, int64 | 486.7 | 438.7 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 110.5 | 99.5 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,544.0 | 45,312.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,119.5 | 50,035.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 214.4 | 191.1 | 1.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 2,000.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| sign | 1,024 elements | 952.9 | 838.3 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 136.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 2,000.0 | 1.15× faster |
| arccos | 1,024 elements | 4,671.1 | 4,043.6 | 1.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,580.0 | 2,230.0 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,450.0 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 370.0 | 1.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 370.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,300.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,624.0 | 9,990.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 169.5 | 145.5 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,350.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Array method: transpose | 3 elements | 172.5 | 146.5 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 3,820.0 | 1.18× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 390.0 | 330.0 | 1.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 1,150.0 | 1.18× faster |
| exp | 1,024 elements | 2,503.0 | 2,110.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,300.0 | 1.19× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 370.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,105.0 | 2,600.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,250.0 | 1.20× faster |
| amax | 1,024 elements | 978.7 | 815.0 | 1.20× faster |
| hypot | 1,024 elements | 3,038.7 | 2,514.4 | 1.21× faster |
| amin | 1,024 elements | 984.1 | 814.2 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,315.0 | 2,740.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 455.0 | 375.0 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,545.0 | 1,250.0 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 2,100.0 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 280.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,305.0 | 20,140.0 | 1.26× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,360.0 | 20,130.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 141.9 | 112.5 | 1.26× faster |
| count nonzero | 1,024 elements | 589.0 | 466.5 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| fromiter | 1,024 elements | 13,608.0 | 10,718.5 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 700.0 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,950.0 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,715.0 | 1,336.0 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,805.0 | 20,100.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,855.0 | 20,090.0 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,075.0 | 5,490.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,510.0 | 1.29× faster |
| pow | 3 elements | 271.4 | 209.4 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 4,520.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,518.0 | 39,367.0 | 1.31× faster |
| add | 3 elements | 254.7 | 194.6 | 1.31× faster |
| clip | 1,024 elements | 1,947.4 | 1,484.1 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,078.0 | 35,863.5 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,520.0 | 20,180.0 | 1.31× faster |
| power | 3 elements | 274.7 | 208.8 | 1.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,050.0 | 1.32× faster |
| subtract | 3 elements | 248.0 | 187.9 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.8 | 1,014.5 | 1.32× faster |
| multiply | 3 elements | 248.9 | 187.9 | 1.32× faster |
| bincount | 1,024 elements | 1,536.5 | 1,159.5 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 20,150.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 1,950.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| float64 | scalar 3 | 105.5 | 79.0 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 10,150.0 | 1.34× faster |
| Array method: ravel | 3 elements | 104.8 | 78.2 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,990.0 | 20,130.0 | 1.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 606.8 | 451.4 | 1.34× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 260.0 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mod | 3 elements | 268.8 | 199.4 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.0 | 20,110.0 | 1.35× faster |
| float64 | scalar 1,024 | 106.5 | 78.5 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 11,605.0 | 1.36× faster |
| frombuffer.writable | 3 elements | 161.5 | 118.5 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| frombuffer.writable | 1,024 elements | 162.5 | 118.5 | 1.37× faster |
| zeros | 1,024 elements | 229.4 | 166.9 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,950.0 | 9,400.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 9,500.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| nvarray | 3 elements | 119.6 | 86.2 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 9,800.0 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 730.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 515.8 | 369.1 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 516.7 | 368.9 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 9,200.0 | 1.40× faster |
| remainder | 3 elements | 280.2 | 199.5 | 1.40× faster |
| zeros | 3 elements | 119.9 | 85.3 | 1.41× faster |
| frombuffer | 1,024 elements | 165.5 | 117.5 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,550.0 | 1,100.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 9,100.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 11,170.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 230.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,900.0 | 11,250.0 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 240.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 9,300.0 | 1.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,450.0 | 3,130.0 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 9,300.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| iterable | 1,024 elements | 110.5 | 77.0 | 1.44× faster |
| isneginf | 1,024 elements | 1,324.0 | 922.5 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| iterable | 3 elements | 111.5 | 77.5 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 750.0 | 1.44× faster |
| frombuffer | 3 elements | 168.5 | 117.0 | 1.44× faster |
| nvarray | 1,024 elements | 229.1 | 158.8 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 855.0 | 590.0 | 1.45× faster |
| empty | 3 elements | 120.4 | 83.0 | 1.45× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 310.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 550.0 | 1.45× faster |
| mod | 1,024 elements | 7,496.3 | 5,124.5 | 1.46× faster |
| remainder | 1,024 elements | 7,497.0 | 5,123.5 | 1.46× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 410.0 | 1.46× faster |
| Array method: ravel | 1,024 elements | 115.5 | 78.9 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| floor divide | 3 elements | 274.4 | 186.7 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 500.0 | 340.0 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 310.0 | 1.48× faster |
| true divide | 3 elements | 241.7 | 162.8 | 1.48× faster |
| divide | 3 elements | 242.6 | 163.2 | 1.49× faster |
| 3D vector subtraction | pre-existing rows | 261.2 | 174.7 | 1.50× faster |
| random.seed | seed value | 1,427.5 | 953.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 750.0 | 500.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.0 | 230.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 650.0 | 1.51× faster |
| 2D vector subtraction | pre-existing rows | 260.7 | 172.9 | 1.51× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.6 | 172.6 | 1.52× faster |
| trunc | 3 elements | 253.0 | 166.5 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,520.0 | 1.52× faster |
| interp | 1,024 elements | 4,789.5 | 3,147.5 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.0 | 2,450.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,284.0 | 1,497.6 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 260.0 | 170.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.4 | 170.6 | 1.53× faster |
| fromiter | 3 elements | 379.5 | 247.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 1,210.0 | 1.54× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,500.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,300.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 8,300.0 | 1.54× faster |
| concatenate | 3 elements | 419.0 | 271.5 | 1.54× faster |
| 3D vector addition | pre-existing rows | 263.7 | 170.8 | 1.54× faster |
| 2D vector addition | pre-existing rows | 262.2 | 169.0 | 1.55× faster |
| ceil | 1,024 elements | 424.8 | 273.8 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 650.0 | 1.55× faster |
| floor | 1,024 elements | 426.1 | 273.6 | 1.56× faster |
| less equal | 1,024 elements | 590.4 | 379.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 2,400.0 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| square | 3 elements | 255.0 | 163.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,500.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| empty | 1,024 elements | 141.5 | 90.2 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| not equal | 1,024 elements | 593.3 | 377.5 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 7,950.0 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,346.5 | 16,117.5 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,300.0 | 1.58× faster |
| equal | 1,024 elements | 591.6 | 374.4 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,900.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| ndim | 1,024 elements | 154.5 | 97.5 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,300.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| ndim | 3 elements | 155.0 | 97.5 | 1.59× faster |
| array | 3 elements | 220.0 | 138.3 | 1.59× faster |
| less | 1,024 elements | 596.8 | 374.3 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,150.0 | 1.60× faster |
| Array method: reshape | 3 elements | 156.2 | 97.9 | 1.60× faster |
| greater equal | 1,024 elements | 598.2 | 374.2 | 1.60× faster |
| greater | 1,024 elements | 601.1 | 376.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| negative | 1,024 elements | 421.5 | 262.4 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| absolute | 1,024 elements | 435.4 | 270.8 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| squeeze | 1 × 3 | 248.5 | 154.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| copysign | 3 elements | 275.0 | 169.5 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.5 | 148.0 | 1.63× faster |
| fabs | 3 elements | 254.0 | 155.5 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,300.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| vecdot | 1,024 elements | 885.0 | 540.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| fmax | 3 elements | 286.0 | 174.0 | 1.64× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| prod | 1,024 elements | 2,165.0 | 1,312.5 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| var | 3 elements | 4,621.0 | 2,795.0 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 260.0 | 1.65× faster |
| subtract | 1,024 elements | 487.6 | 294.5 | 1.66× faster |
| log10 | 3 elements | 262.0 | 158.0 | 1.66× faster |
| abs | 1,024 elements | 435.8 | 261.5 | 1.67× faster |
| multiply | 1,024 elements | 489.3 | 293.6 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 270.0 | 1.67× faster |
| fmin | 3 elements | 277.5 | 166.5 | 1.67× faster |
| var | 1,024 elements | 5,550.5 | 3,328.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,150.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,800.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 810.0 | 1.68× faster |
| arange | 1,024 elements | 447.3 | 265.8 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 6,000.0 | 1.68× faster |
| Array method: flatten | 3 elements | 165.0 | 97.9 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,960.6 | 2,345.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 740.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 590.0 | 1.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 7,360.0 | 1.70× faster |
| empty like | 3 elements | 209.0 | 123.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| Array method: copy | 3 elements | 164.2 | 96.4 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 6,100.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,500.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,900.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,300.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| add | 1,024 elements | 574.1 | 334.6 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| atleast 1d | 3 elements | 230.0 | 133.5 | 1.72× faster |
| ones | 1,024 elements | 721.2 | 417.6 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,700.1 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 375.0 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 250.9 | 144.7 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 14,250.0 | 8,200.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,610.0 | 17,030.0 | 1.74× faster |
| arcsinh | 3 elements | 272.0 | 155.5 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 455.0 | 260.0 | 1.75× faster |
| log1p | 3 elements | 266.5 | 152.0 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,940.0 | 9,090.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| arcsin | 3 elements | 265.0 | 150.0 | 1.77× faster |
| arctan | 3 elements | 261.5 | 148.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 17,060.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| sqrt out | 8 elements | 240.0 | 135.0 | 1.78× faster |
| exp | 3 elements | 267.0 | 150.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| sinh | 3 elements | 266.0 | 149.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| rint | 3 elements | 251.5 | 140.0 | 1.80× faster |
| flip | 1,024 elements | 357.0 | 198.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 258.1 | 143.3 | 1.80× faster |
| Output reuse: not equal | 512 × 3, float64 | 775.0 | 430.0 | 1.80× faster |
| expm1 | 3 elements | 258.0 | 143.0 | 1.80× faster |
| integer equal | 3 elements, int64 | 250.4 | 138.3 | 1.81× faster |
| fmin.different | 3 elements | 255.5 | 141.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| rad2deg | 3 elements | 226.5 | 124.9 | 1.81× faster |
| size | 3 elements | 180.5 | 99.5 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 252.1 | 138.9 | 1.81× faster |
| integer less | 3 elements, int64 | 251.3 | 138.4 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 1,994.4 | 1,098.3 | 1.82× faster |
| integer power | 3 elements, int64 | 254.2 | 139.9 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| degrees | 3 elements | 227.6 | 124.9 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| size | 1,024 elements | 181.5 | 99.5 | 1.82× faster |
| flip | 3 elements | 359.5 | 197.0 | 1.82× faster |
| integer pow | 3 elements, int64 | 250.3 | 137.1 | 1.83× faster |
| log | 3 elements | 258.0 | 141.0 | 1.83× faster |
| integer not equal | 3 elements, int64 | 252.3 | 137.8 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 257.5 | 140.6 | 1.83× faster |
| Array method: copy | 1,024 elements | 333.4 | 181.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| integer greater | 3 elements, int64 | 259.1 | 141.3 | 1.83× faster |
| logical xor | 3 elements | 251.4 | 137.0 | 1.84× faster |
| left shift | 3 elements | 245.8 | 133.7 | 1.84× faster |
| bitwise and | 3 elements | 247.2 | 134.3 | 1.84× faster |
| Array method: flatten | 1,024 elements | 336.5 | 182.8 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| equal | 3 elements | 256.4 | 138.9 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 395.0 | 1.85× faster |
| diagonal | 1 × 3 | 475.0 | 257.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| integer mod | 3 elements, int64 | 254.3 | 137.3 | 1.85× faster |
| logical or | 3 elements | 256.0 | 138.2 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,700.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 820.0 | 1.85× faster |
| right shift | 3 elements | 246.7 | 133.0 | 1.85× faster |
| square | 1,024 elements | 457.5 | 246.5 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| less equal | 3 elements | 256.3 | 137.9 | 1.86× faster |
| less | 3 elements | 257.3 | 138.3 | 1.86× faster |
| greater | 3 elements | 260.9 | 140.2 | 1.86× faster |
| not equal | 3 elements | 257.2 | 138.2 | 1.86× faster |
| bitwise xor | 3 elements | 247.6 | 132.9 | 1.86× faster |
| full | 1,024 elements | 674.0 | 361.0 | 1.87× faster |
| radians | 3 elements | 227.4 | 121.7 | 1.87× faster |
| bitwise or | 3 elements | 249.9 | 133.7 | 1.87× faster |
| deg2rad | 3 elements | 227.7 | 121.6 | 1.87× faster |
| integer remainder | 3 elements, int64 | 254.8 | 136.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| diagonal | 32 × 32 | 482.0 | 257.0 | 1.88× faster |
| Array method: astype | 3 elements | 202.6 | 107.9 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,270.0 | 3,860.0 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,747.0 | 927.5 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,750.0 | 928.5 | 1.88× faster |
| bincount | 3 elements | 268.0 | 142.0 | 1.89× faster |
| integer less equal | 3 elements, int64 | 270.1 | 143.1 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| integer add | 3 elements, int64 | 251.0 | 132.8 | 1.89× faster |
| isposinf | 1,024 elements | 1,755.5 | 928.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 195.0 | 1.90× faster |
| log2 | 3 elements | 259.0 | 136.5 | 1.90× faster |
| atleast 1d | 1,024 elements | 252.5 | 133.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,000.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| operator.divmod | 3 elements | 562.7 | 296.0 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 475.1 | 249.8 | 1.90× faster |
| integer add | 1,024 elements, int64 | 477.2 | 250.8 | 1.90× faster |
| isscalar | 1,024 elements | 434.0 | 227.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,380.0 | 4,385.0 | 1.91× faster |
| isinf | 3 elements | 260.0 | 136.0 | 1.91× faster |
| integer divmod | 3 elements, int64 | 548.8 | 286.7 | 1.91× faster |
| integer subtract | 3 elements, int64 | 249.2 | 130.1 | 1.92× faster |
| unique | 1,024 elements | 12,367.0 | 6,455.6 | 1.92× faster |
| signbit | 3 elements | 261.5 | 136.5 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| integer multiply | 3 elements, int64 | 250.6 | 130.4 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,200.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| linspace: dtype=float64 | 512 samples | 3,235.0 | 1,680.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| isnan | 3 elements | 255.0 | 132.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,900.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| greater equal | 3 elements | 268.3 | 138.2 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,750.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,195.0 | 17,050.0 | 1.95× faster |
| Output reuse: concatenate | 8 × 3, float64 | 565.0 | 290.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 1,770.0 | 1.96× faster |
| Output reuse: floor | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| arange | 3 elements | 263.0 | 133.6 | 1.97× faster |
| isscalar | 3 elements | 441.0 | 224.0 | 1.97× faster |
| arctan2 | 3 elements | 274.8 | 139.4 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.0 | 9,150.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,600.0 | 17,000.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,900.0 | 1.98× faster |
| where | 1,024 elements | 1,116.2 | 563.5 | 1.98× faster |
| logical and | 3 elements | 253.4 | 127.7 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 121.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,306.0 | 649.1 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,305.2 | 648.4 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,890.0 | 1,430.0 | 2.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 7,700.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 7,700.0 | 2.03× faster |
| full like | 1,024 elements | 813.0 | 400.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 7,400.0 | 2.04× faster |
| operator.floordiv | 3 elements | 260.3 | 127.4 | 2.04× faster |
| concatenate | 1,024 elements | 935.0 | 457.0 | 2.05× faster |
| hypot | 3 elements | 251.1 | 122.7 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 605.0 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,440.0 | 1,190.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,950.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 7,600.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 7,500.0 | 2.05× faster |
| ceil | 3 elements | 230.6 | 112.3 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,520.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,850.0 | 7,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 800.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| copy | 3 elements | 309.5 | 150.0 | 2.06× faster |
| floor | 3 elements | 230.8 | 111.8 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| around.decimals | 3 elements | 1,460.5 | 706.5 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,400.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,313.8 | 634.8 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 489.6 | 235.9 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 493.6 | 237.8 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 940.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 3,930.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,150.0 | 2.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,235.0 | 1,070.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.7 | 125.0 | 2.09× faster |
| atleast 2d | 1,024 elements | 399.0 | 190.5 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 7,400.0 | 2.09× faster |
| operator.left shift | 3 elements | 259.0 | 123.5 | 2.10× faster |
| repeat | 1,024 elements | 1,721.0 | 819.5 | 2.10× faster |
| atleast 2d | 3 elements | 400.5 | 190.5 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 772.8 | 367.2 | 2.10× faster |
| integer operator.equal | 3 elements, int64 | 270.7 | 128.6 | 2.10× faster |
| integer operator.less equal | 3 elements, int64 | 262.2 | 124.3 | 2.11× faster |
| result type | 3 elements | 142.4 | 67.5 | 2.11× faster |
| operator.xor | 3 elements | 261.3 | 123.8 | 2.11× faster |
| operator.right shift | 3 elements | 259.6 | 122.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.greater equal | 3 elements, int64 | 267.2 | 126.1 | 2.12× faster |
| shape | 1,024 elements | 165.5 | 78.0 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 264.2 | 124.5 | 2.12× faster |
| result type | 1,024 elements | 143.2 | 67.4 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 260.2 | 122.4 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 264.3 | 124.2 | 2.13× faster |
| shape | 3 elements | 166.5 | 78.0 | 2.13× faster |
| minimum | 3 elements | 252.1 | 118.1 | 2.13× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.6 | 123.0 | 2.13× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| isfinite | 3 elements | 286.0 | 133.5 | 2.14× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 540.0 | 2.15× faster |
| maximum | 3 elements | 252.8 | 117.5 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 3,269.7 | 1,518.7 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| ones like | 1,024 elements | 972.5 | 451.5 | 2.15× faster |
| copy | 1,024 elements | 503.0 | 233.5 | 2.15× faster |
| linalg.norm | 1,024 elements | 1,220.9 | 563.6 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 268.3 | 123.8 | 2.17× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| round.decimals | 3 elements | 1,457.0 | 669.5 | 2.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 270.2 | 122.9 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| arccos | 3 elements | 236.3 | 107.2 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 4,210.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| sin | 3 elements | 236.2 | 106.7 | 2.21× faster |
| normalize | 1,024 elements | 2,012.8 | 908.2 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer operator.add | 3 elements, int64 | 260.8 | 117.2 | 2.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 788.1 | 353.3 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| bitwise not | 3 elements | 228.8 | 102.3 | 2.24× faster |
| positive | 3 elements | 230.7 | 103.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| integer negative | 3 elements, int64 | 230.6 | 102.9 | 2.24× faster |
| bitwise invert | 3 elements | 229.5 | 102.3 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 260.6 | 115.2 | 2.26× faster |
| logical not | 3 elements | 231.8 | 102.4 | 2.26× faster |
| cos | 3 elements | 231.5 | 102.2 | 2.27× faster |
| invert | 3 elements | 231.1 | 102.0 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,850.0 | 2.27× faster |
| integer operator.multiply | 3 elements, int64 | 260.0 | 114.5 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| tan | 3 elements | 241.0 | 106.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,450.0 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.0 | 132.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,750.0 | 4,690.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 428.4 | 186.9 | 2.29× faster |
| bool | scalar 3 | 176.5 | 77.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 249.5 | 108.7 | 2.30× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| sign | 3 elements | 234.1 | 101.9 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| bool | scalar 1,024 | 178.5 | 77.5 | 2.30× faster |
| indices | 32 × 32 | 2,301.0 | 998.5 | 2.30× faster |
| integer positive | 3 elements, int64 | 237.6 | 103.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 1,700.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 1,320.0 | 2.33× faster |
| integer absolute | 3 elements, int64 | 232.4 | 99.7 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| integer abs | 3 elements, int64 | 232.8 | 99.7 | 2.34× faster |
| transpose | 1 × 3 | 281.5 | 120.5 | 2.34× faster |
| integer maximum | 3 elements, int64 | 251.2 | 107.5 | 2.34× faster |
| unravel index | 3 elements | 501.5 | 214.5 | 2.34× faster |
| Array method: all | 1,024 elements | 1,132.1 | 482.2 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 790.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 560.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| count nonzero | 3 elements | 216.5 | 91.5 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,700.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,650.0 | 2,800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| transpose | 16 × 64 | 284.5 | 119.5 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 6,300.0 | 2.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,700.0 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| array equiv | 1,024 elements | 1,616.0 | 673.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| sqrt | 3 elements | 223.6 | 92.8 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 6,250.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,750.0 | 6,500.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,670.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,550.0 | 6,400.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,725.0 | 1,530.0 | 2.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,500.0 | 2.44× faster |
| frombuffer.offset | 1,024 elements | 326.0 | 133.5 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 7,020.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 441.0 | 180.5 | 2.44× faster |
| array equal | 1,024 elements | 1,350.0 | 551.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,250.0 | 2.45× faster |
| abs | 3 elements | 239.0 | 97.5 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.positive | 3 elements, int64 | 246.6 | 99.6 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,050.0 | 2.48× faster |
| Array method: min | 3 elements | 377.0 | 151.8 | 2.48× faster |
| nonzero | 3 elements | 386.5 | 155.5 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 239.9 | 96.4 | 2.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,450.0 | 2.49× faster |
| Array method: max | 3 elements | 374.6 | 150.4 | 2.49× faster |
| isclose | 1,024 elements | 10,743.5 | 4,304.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| negative | 3 elements | 235.1 | 94.0 | 2.50× faster |
| divmod | 3 elements | 567.2 | 226.3 | 2.51× faster |
| 2D vector absolute value | pre-existing rows | 239.5 | 95.5 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,625.0 | 2.51× faster |
| column stack | 1,024 elements | 2,289.0 | 909.0 | 2.52× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| fliplr | 1,024 elements | 262.5 | 104.0 | 2.52× faster |
| outer | 1,024 elements | 7,149.5 | 2,826.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 96.5 | 2.53× faster |
| take | 1,024 elements | 2,465.0 | 966.5 | 2.55× faster |
| fliplr | 3 elements | 265.5 | 104.0 | 2.55× faster |
| 3D vector unary plus | pre-existing rows | 246.1 | 96.4 | 2.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,350.0 | 2.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,350.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 244.0 | 95.5 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 244.2 | 95.2 | 2.57× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| int64 | scalar 3 | 197.5 | 76.5 | 2.58× faster |
| int64 | scalar 1,024 | 197.5 | 76.5 | 2.58× faster |
| frombuffer.offset | 3 elements | 345.0 | 133.0 | 2.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,350.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 240.1 | 91.8 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,550.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,366.0 | 7,349.3 | 2.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,405.0 | 2,810.0 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.0 | 700.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,607.0 | 7,424.1 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 140.0 | 2.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 590.0 | 2.64× faster |
| intp | scalar 1,024 | 197.0 | 74.5 | 2.64× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,955.0 | 4,520.0 | 2.64× faster |
| array equal | 3 elements | 883.0 | 333.5 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 499.3 | 187.8 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 497.1 | 186.4 | 2.67× faster |
| matmul | 1,024 elements | 924.7 | 344.9 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| reshape | 1,024 elements | 450.0 | 167.5 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.6 | 188.4 | 2.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.2 | 190.1 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.7 | 188.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| absolute | 3 elements | 263.9 | 97.2 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| array equiv | 3 elements | 1,061.0 | 389.5 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| diag | 32 elements | 971.5 | 355.0 | 2.74× faster |
| Array method: prod | 3 elements | 444.0 | 162.0 | 2.74× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| in-place bitwise xor | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 235.0 | 2.77× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,605.0 | 580.0 | 2.77× faster |
| unravel index | 1,024 elements | 1,931.0 | 694.0 | 2.78× faster |
| integer true divide | 1,024 elements, int64 | 1,751.1 | 628.8 | 2.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 518.9 | 186.1 | 2.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 725.0 | 260.0 | 2.79× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.7 | 181.5 | 2.79× faster |
| integer divide | 1,024 elements, int64 | 1,756.4 | 628.4 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,706.4 | 610.5 | 2.80× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| Array method: sum | 1,024 elements | 612.2 | 218.9 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 550.0 | 2.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 250.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 1,010.0 | 2.80× faster |
| allclose | 1,024 elements | 11,823.5 | 4,214.0 | 2.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,350.0 | 2.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.5 | 190.3 | 2.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.3 | 190.1 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 4,755.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.7 | 191.2 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.8 | 193.1 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,430.0 | 1,560.0 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 257.0 | 90.5 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,150.0 | 4,620.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.3 | 189.1 | 2.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.7 | 188.7 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.1 | 178.5 | 2.86× faster |
| 3D vector negation | pre-existing rows | 249.3 | 87.1 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| squared distance | 1,024 elements | 1,363.1 | 475.8 | 2.86× faster |
| diag | 3 elements | 739.5 | 258.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,335.0 | 810.0 | 2.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 540.0 | 2.89× faster |
| Output reuse: greater | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| 2D vector negation | pre-existing rows | 249.6 | 86.1 | 2.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.7 | 184.7 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 437.4 | 149.5 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 532.7 | 181.0 | 2.94× faster |
| Array method: astype | 1,024 elements | 629.4 | 213.1 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,250.0 | 2.96× faster |
| random.rand | 3 elements | 406.5 | 137.5 | 2.96× faster |
| column stack | 3 elements | 1,252.5 | 423.5 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,315.0 | 4,480.0 | 2.97× faster |
| eye | 32 × 32 | 1,024.0 | 344.5 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,400.0 | 4,500.0 | 2.98× faster |
| Array method: any | 3 elements | 752.5 | 252.5 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,345.0 | 4,470.0 | 2.99× faster |
| matmul | 3 elements | 470.0 | 157.0 | 2.99× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,676.5 | 3,895.5 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 620.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 750.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,040.0 | 1,340.0 | 3.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 620.0 | 3.02× faster |
| sort | 3 elements, non-monotonic | 595.0 | 196.5 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 424.4 | 140.1 | 3.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.2 | 138.9 | 3.03× faster |
| reshape | 3 elements | 465.5 | 153.0 | 3.04× faster |
| vstack | 1,024 elements | 1,899.5 | 624.0 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,525.0 | 500.0 | 3.05× faster |
| trace | 32 × 32 | 717.0 | 234.0 | 3.06× faster |
| 2D vector addition | existing row, tuple as right operand | 418.6 | 136.6 | 3.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 310.0 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 420.5 | 137.1 | 3.07× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 205.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 2,000.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,805.0 | 4,470.0 | 3.09× faster |
| eye | 2 × 2 | 750.5 | 243.0 | 3.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 441.4 | 142.8 | 3.09× faster |
| vstack | 3 elements | 1,325.0 | 428.5 | 3.09× faster |
| trace | 1 × 3 | 679.5 | 219.5 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 424.2 | 136.2 | 3.11× faster |
| diff | 1,024 elements | 1,553.0 | 498.0 | 3.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.3 | 141.6 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,490.0 | 3.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 439.1 | 139.7 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 1,180.0 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.0 | 131.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 740.0 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.6 | 140.0 | 3.19× faster |
| operator.matmul | 1,024 elements | 923.5 | 289.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 690.0 | 3.20× faster |
| diff | 3 elements | 1,254.5 | 390.5 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,840.0 | 570.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,950.0 | 4,320.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,940.0 | 4,310.0 | 3.23× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.4 | 127.9 | 3.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,360.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,085.0 | 4,330.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as right operand | 451.6 | 138.2 | 3.27× faster |
| Array protocol: iter | 3 int64 elements | 391.3 | 119.5 | 3.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 390.0 | 3.28× faster |
| Arguments: unique equal nan | 512 elements | 7,765.0 | 2,365.0 | 3.28× faster |
| determinant | 32 × 32 | 6,400.6 | 1,943.7 | 3.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.8 | 136.8 | 3.30× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.3 | 132.8 | 3.30× faster |
| linalg.det | 32 × 32 | 6,414.7 | 1,942.8 | 3.30× faster |
| 3D vector addition | existing row, tuple as left operand | 453.0 | 136.6 | 3.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 2,140.0 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 520.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise and | 3 elements | 500.0 | 150.0 | 3.33× faster |
| in-place left shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,270.6 | 1,274.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,350.0 | 400.0 | 3.38× faster |
| integer divide | 3 elements, int64 | 542.4 | 160.5 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 470.0 | 3.38× faster |
| empty like | 1,024 elements | 405.0 | 119.5 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| ravel multi index | 3 elements | 610.0 | 179.0 | 3.41× faster |
| dot | 1,024 elements | 820.8 | 240.2 | 3.42× faster |
| integer true divide | 3 elements, int64 | 546.8 | 159.7 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.8 | 129.9 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 1,700.0 | 3.44× faster |
| positive | 1,024 elements | 644.0 | 187.1 | 3.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,615.0 | 1,340.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,520.0 | 3.45× faster |
| rollaxis | 1 × 3 | 511.0 | 147.5 | 3.46× faster |
| broadcast arrays | 3 elements | 828.5 | 239.0 | 3.47× faster |
| broadcast arrays | 1,024 elements | 823.0 | 237.0 | 3.47× faster |
| nonzero | 1,024 elements | 2,947.0 | 847.0 | 3.48× faster |
| rollaxis | 16 × 64 | 511.5 | 147.0 | 3.48× faster |
| integer operator.matmul | 3 elements, int64 | 472.5 | 135.6 | 3.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| inner | 1,024 elements | 964.0 | 275.0 | 3.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| take | 3 elements | 615.0 | 175.0 | 3.51× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,955.0 | 1,120.0 | 3.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 670.0 | 3.54× faster |
| moveaxis | 16 × 64 | 1,690.0 | 475.5 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,950.0 | 3.56× faster |
| distance | 1,024 elements | 1,825.3 | 511.9 | 3.57× faster |
| moveaxis | 1 × 3 | 1,694.0 | 475.0 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| vecdot | 3 elements | 446.5 | 124.0 | 3.60× faster |
| all | 1,024 elements | 1,579.7 | 438.3 | 3.60× faster |
| identity | 32 × 32 | 1,348.0 | 373.0 | 3.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 700.0 | 3.64× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,900.0 | 3.66× faster |
| Arguments: full like shape | 8 × 3, float64 | 805.0 | 220.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| stack | 1,024 elements | 1,958.7 | 533.1 | 3.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 930.0 | 3.70× faster |
| squared length | 1,024 elements | 854.4 | 230.0 | 3.71× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,115.0 | 300.0 | 3.72× faster |
| flatnonzero | 3 elements | 765.5 | 205.5 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,345.0 | 360.0 | 3.74× faster |
| flatnonzero | 1,024 elements | 3,358.5 | 898.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| where | 3 elements | 491.0 | 130.3 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| rad2deg | 1,024 elements | 1,214.3 | 321.7 | 3.77× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,360.0 | 1,670.0 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,455.0 | 3.82× faster |
| full like | 3 elements | 625.5 | 163.5 | 3.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,875.0 | 490.0 | 3.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,685.0 | 1,220.0 | 3.84× faster |
| integer operator.true divide | 3 elements, int64 | 540.1 | 140.5 | 3.84× faster |
| full | 3 elements | 480.0 | 124.5 | 3.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,024.5 | 1,816.0 | 3.87× faster |
| cross | 1,024 × 3 | 17,263.0 | 4,456.9 | 3.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 650.0 | 3.89× faster |
| identity | 2 × 2 | 1,053.0 | 270.5 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| degrees | 1,024 elements | 1,211.8 | 309.4 | 3.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.0 | 650.0 | 3.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,488.5 | 1,142.5 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 390.0 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,822.0 | 3,996.3 | 3.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 735.0 | 3.96× faster |
| stack | 3 elements | 1,355.5 | 340.5 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| operator.matmul | 3 elements | 478.5 | 120.0 | 3.99× faster |
| interp.unordered | 3 elements | 646.5 | 162.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 550.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| broadcast shapes | 1,024 elements | 822.0 | 205.0 | 4.01× faster |
| broadcast shapes | 3 elements | 826.5 | 205.5 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| searchsorted | 3 elements | 591.0 | 146.5 | 4.03× faster |
| unique: return index | 512 elements | 13,285.0 | 3,290.0 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,320.0 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,325.0 | 4.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 510.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,145.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Array method: sum | 3 elements | 394.4 | 95.1 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| repeat | 3 elements | 583.5 | 139.5 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 270.0 | 4.19× faster |
| interp | 3 elements | 636.0 | 151.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,253.0 | 1,010.0 | 4.21× faster |
| Array method: all | 3 elements | 638.3 | 151.2 | 4.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| std | 1,024 elements | 5,985.0 | 1,408.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,575.0 | 369.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,630.0 | 380.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 630.0 | 4.32× faster |
| ix  | 1,024 elements | 1,463.7 | 338.8 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| broadcast to | 3 elements | 1,464.0 | 335.0 | 4.37× faster |
| broadcast to | 1,024 elements | 1,465.5 | 334.5 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,380.0 | 770.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 500.0 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,141.7 | 259.4 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 313.8 | 70.5 | 4.45× faster |
| ix  | 3 elements | 1,460.4 | 326.8 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,400.0 | 760.0 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,070.0 | 6,935.0 | 4.48× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| expand dims | 3 elements | 1,042.0 | 229.5 | 4.54× faster |
| expand dims | 1,024 elements | 1,040.5 | 229.0 | 4.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,430.0 | 6,840.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,270.0 | 710.0 | 4.61× faster |
| interp.unordered | 1,024 elements | 49,714.0 | 10,692.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,790.0 | 5,940.0 | 4.68× faster |
| argmax | 3 elements | 673.0 | 143.5 | 4.69× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,659.5 | 776.5 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,925.0 | 610.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,610.0 | 5,910.0 | 4.84× faster |
| fabs | 1,024 elements | 1,555.5 | 321.0 | 4.85× faster |
| array split | 1,024 elements | 3,853.5 | 795.0 | 4.85× faster |
| Array method: any | 1,024 elements | 1,226.5 | 253.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,040.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,950.0 | 400.0 | 4.88× faster |
| argmin | 3 elements | 688.0 | 141.0 | 4.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,030.0 | 4.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,260.0 | 460.0 | 4.91× faster |
| array split | 3 elements | 3,250.5 | 660.5 | 4.92× faster |
| split | 1,024 elements | 4,288.5 | 869.5 | 4.93× faster |
| split | 3 elements | 3,636.0 | 737.0 | 4.93× faster |
| hstack | 1,024 elements | 1,574.6 | 319.1 | 4.93× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,210.0 | 445.0 | 4.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.0 | 190.0 | 4.97× faster |
| around | 3 elements | 666.5 | 134.0 | 4.97× faster |
| sum | 1,024 elements | 1,100.0 | 220.8 | 4.98× faster |
| inner | 3 elements | 526.0 | 105.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 6,450.0 | 1,288.0 | 5.01× faster |
| zeros like | 1,024 elements | 852.6 | 169.2 | 5.04× faster |
| argsort | 3 elements, non-monotonic | 786.0 | 152.5 | 5.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 560.0 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| Output reuse: amin | 8 × 3, float64 | 1,260.0 | 240.0 | 5.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 175.0 | 5.26× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 140.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| Array method: mean | 3 elements | 1,329.5 | 251.5 | 5.29× faster |
| array | 1,024 elements | 21,271.0 | 4,014.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,915.0 | 5,190.0 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 391.0 | 71.2 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,265.0 | 230.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 388.1 | 70.5 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| dot | 3 elements | 399.3 | 71.9 | 5.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,305.0 | 595.0 | 5.55× faster |
| argwhere | 1,024 elements | 3,978.5 | 712.0 | 5.59× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,980.0 | 4,970.0 | 5.63× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,395.0 | 4,680.0 | 5.64× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| round | 3 elements | 599.8 | 104.9 | 5.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,750.0 | 1,000.0 | 5.75× faster |
| zeros like: dtype=bool | 512 elements | 805.0 | 140.0 | 5.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,365.0 | 4,920.0 | 5.77× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,320.0 | 4,895.0 | 5.79× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 250.0 | 5.80× faster |
| radians | 1,024 elements | 1,210.0 | 208.4 | 5.81× faster |
| deg2rad | 1,024 elements | 1,213.3 | 208.9 | 5.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,175.0 | 4,435.0 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 440.0 | 5.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,700.0 | 4,435.0 | 6.02× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 195.0 | 6.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 140.0 | 6.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,940.0 | 4,425.0 | 6.09× faster |
| ones | 3 elements | 528.8 | 86.8 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,980.0 | 3,440.0 | 6.10× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,555.0 | 910.0 | 6.10× faster |
| random.uniform | 3 elements | 1,084.0 | 177.5 | 6.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,130.0 | 185.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,560.0 | 410.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,585.0 | 3,280.0 | 6.28× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 920.0 | 6.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,590.0 | 410.0 | 6.32× faster |
| diagflat | 32 elements | 2,596.0 | 410.5 | 6.32× faster |
| outer | 3 elements | 1,164.0 | 182.5 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| unique: return index | 8 elements | 2,720.0 | 420.0 | 6.48× faster |
| ones like | 3 elements | 835.5 | 128.0 | 6.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,775.0 | 270.0 | 6.57× faster |
| mean | 1,024 elements | 1,831.5 | 278.0 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| cumsum | 3 elements | 885.5 | 134.0 | 6.61× faster |
| ptp | 3 elements | 1,324.0 | 197.5 | 6.70× faster |
| isneginf | 3 elements | 852.0 | 126.0 | 6.76× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 470.0 | 6.79× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 180.0 | 6.83× faster |
| hstack | 3 elements | 965.8 | 141.1 | 6.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,634.5 | 1,985.5 | 6.87× faster |
| 3D vector squared length | pre-existing rows | 428.0 | 62.3 | 6.87× faster |
| prod | 3 elements | 910.0 | 132.0 | 6.89× faster |
| tile | 1,024 elements | 2,161.5 | 313.5 | 6.89× faster |
| squared length | 3 elements | 429.1 | 61.9 | 6.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,700.0 | 7.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| any | 3 elements | 1,177.0 | 166.0 | 7.09× faster |
| clip | 3 elements | 1,199.2 | 168.9 | 7.10× faster |
| zeros like | 3 elements | 686.7 | 96.6 | 7.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| interp.periodic | 3 elements | 5,589.5 | 785.0 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 434.5 | 60.5 | 7.18× faster |
| diagflat | 3 elements | 2,253.0 | 312.0 | 7.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,115.0 | 150.0 | 7.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 130.0 | 7.46× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,600.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,760.0 | 1,700.0 | 7.51× faster |
| indices | 2 × 2 | 1,497.0 | 199.0 | 7.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,660.0 | 7.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,540.0 | 1,650.0 | 7.60× faster |
| cumprod | 3 elements | 800.2 | 104.6 | 7.65× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 360.0 | 7.72× faster |
| amax | 3 elements | 838.1 | 108.3 | 7.74× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| amin | 3 elements | 838.2 | 108.0 | 7.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 300.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 208,030.0 | 25,355.0 | 8.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,725.0 | 210.0 | 8.21× faster |
| linspace: dtype=bool | 8 samples | 2,965.0 | 360.0 | 8.24× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 145.0 | 8.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| isposinf | 3 elements | 1,064.5 | 126.0 | 8.45× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 300.0 | 8.53× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| sum | 3 elements | 878.4 | 102.4 | 8.58× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| roll | 1,024 elements | 3,941.5 | 445.0 | 8.86× faster |
| linspace | 1,024 elements | 3,214.5 | 359.2 | 8.95× faster |
| squared distance | 3 elements | 671.6 | 74.9 | 8.97× faster |
| 3D vector squared distance | pre-existing rows | 673.9 | 75.0 | 8.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| 2D vector squared distance | pre-existing rows | 665.5 | 72.0 | 9.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| distance | 3 elements | 1,079.3 | 114.1 | 9.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| 3D vector distance | pre-existing rows | 1,089.7 | 113.5 | 9.60× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| 2D vector distance | pre-existing rows | 1,080.7 | 112.2 | 9.63× faster |
| mean | 3 elements | 1,571.0 | 161.0 | 9.76× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.0 | 470.0 | 9.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 650.0 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 250.0 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 786.9 | 78.5 | 10.02× faster |
| linalg.norm | 3 elements | 789.0 | 78.7 | 10.03× faster |
| any | 1,024 elements | 1,655.5 | 165.0 | 10.03× faster |
| random.randint | 3 elements | 2,361.5 | 233.5 | 10.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,960.0 | 785.0 | 10.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| all | 3 elements | 1,088.0 | 106.8 | 10.19× faster |
| 2D vector length (norm) | pre-existing rows | 785.4 | 76.9 | 10.21× faster |
| determinant | 3 × 3 | 1,394.2 | 136.0 | 10.25× faster |
| nansum | 3 elements, finite/NaN | 2,349.0 | 229.0 | 10.26× faster |
| linalg.det | 3 × 3 | 1,411.9 | 136.0 | 10.38× faster |
| std | 3 elements | 4,973.5 | 479.0 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 135.0 | 11.33× faster |
| tile | 3 elements | 1,654.5 | 145.0 | 11.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 600.0 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,225.0 | 190.0 | 11.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,160.0 | 420.0 | 12.29× faster |
| nanmin | 3 elements, finite/NaN | 1,583.5 | 127.5 | 12.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 500.0 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| argwhere | 3 elements | 1,334.4 | 105.8 | 12.61× faster |
| unique: return counts | 8 elements | 4,810.0 | 380.0 | 12.66× faster |
| nanmax | 3 elements, finite/NaN | 1,557.5 | 123.0 | 12.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,275.0 | 620.0 | 13.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 410.0 | 13.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 450.0 | 13.44× faster |
| roll | 3 elements | 3,576.0 | 265.5 | 13.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 3D vector normalization | pre-existing rows | 1,239.3 | 91.2 | 13.59× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| 2D vector normalization | pre-existing rows | 1,246.4 | 91.0 | 13.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| linspace | 3 elements | 2,466.1 | 176.9 | 13.94× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,240.0 | 515.0 | 14.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| unique: axis=0, return counts | 512 × 2 | 136,770.0 | 9,245.0 | 14.79× faster |
| Array protocol: contains | 3 int64 elements | 888.0 | 59.7 | 14.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 399.9 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,725.0 | 310.0 | 15.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 400.0 | 15.25× faster |
| normalize | 3 elements | 1,449.3 | 95.0 | 15.26× faster |
| Arguments: unique options | 8 elements | 8,230.0 | 530.0 | 15.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 350.0 | 16.00× faster |
| unique: axis=0, return index | 512 × 2 | 145,865.0 | 8,870.0 | 16.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,730.0 | 9,205.0 | 16.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 310.0 | 17.03× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,505.0 | 320.0 | 17.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,295.0 | 290.0 | 18.26× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 310.0 | 18.55× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 295.0 | 18.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| unique | 3 elements | 5,100.0 | 190.2 | 26.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,295.0 | 640.0 | 27.02× faster |
| isclose | 3 elements | 8,001.5 | 267.5 | 29.91× faster |
| unique: axis=0, return index | 8 × 2 | 14,130.0 | 440.0 | 32.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,510.0 | 550.0 | 35.47× faster |
| unique: axis=0, return counts | 8 × 2 | 15,960.0 | 420.0 | 38.00× faster |
| allclose | 3 elements | 9,081.0 | 178.5 | 50.87× faster |
| 3D vector cross product | pre-existing rows | 9,689.0 | 96.5 | 100.40× faster |
| cross | 3 elements | 9,817.0 | 96.3 | 101.94× faster |
| Array protocol: repr | 3 int64 elements | 11,282.0 | 86.5 | 130.43× faster |
| coplanar | 4 points | 12,387.0 | 66.0 | 187.68× faster |
| coplanar | 1,024 points | 763,908.5 | 1,134.5 | 673.34× faster |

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
