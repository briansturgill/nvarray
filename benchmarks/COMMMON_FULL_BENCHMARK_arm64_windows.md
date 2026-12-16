# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 19:21 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1846/1997**
Median nvarray vs NumPy: **2.24× faster** · Average nvarray vs NumPy: **3.75× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,189.0 | 4,030.0 | 3.39× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 1,490.0 | 3.31× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,510.0 | 3.28× slower |
| argmax **NumPy wins** | 1,024 elements | 1,191.5 | 3,431.0 | 2.88× slower |
| minimum **NumPy wins** | 1,024 elements | 519.0 | 1,493.6 | 2.88× slower |
| maximum **NumPy wins** | 1,024 elements | 520.3 | 1,496.7 | 2.88× slower |
| fmax **NumPy wins** | 1,024 elements | 535.5 | 1,369.0 | 2.56× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,990.0 | 2.46× slower |
| fmin.different **NumPy wins** | 1,024 elements | 499.5 | 1,209.5 | 2.42× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,980.0 | 2.41× slower |
| trunc **NumPy wins** | 1,024 elements | 451.0 | 1,068.0 | 2.37× slower |
| rint **NumPy wins** | 1,024 elements | 446.5 | 1,043.0 | 2.34× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,350.0 | 2.24× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,760.0 | 2.05× slower |
| fmin **NumPy wins** | 1,024 elements | 544.0 | 1,077.5 | 1.98× slower |
| right shift **NumPy wins** | 1,024 elements | 536.1 | 1,056.6 | 1.97× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 550.0 | 1,075.5 | 1.96× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,290.0 | 1.93× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,150.0 | 1.79× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,560.0 | 4,520.0 | 1.77× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 680.0 | 1,170.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,597.0 | 16,337.0 | 1.70× slower |
| Array method: min **NumPy wins** | 1,024 elements | 505.6 | 857.1 | 1.70× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 690.0 | 1.68× slower |
| Array method: max **NumPy wins** | 1,024 elements | 512.8 | 855.5 | 1.67× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,863.0 | 6,428.0 | 1.66× slower |
| isnan **NumPy wins** | 1,024 elements | 436.0 | 708.5 | 1.62× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,355.0 | 2,185.9 | 1.61× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,560.0 | 4,070.0 | 1.59× slower |
| isinf **NumPy wins** | 1,024 elements | 439.0 | 693.5 | 1.58× slower |
| isfinite **NumPy wins** | 1,024 elements | 439.0 | 692.5 | 1.58× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,500.0 | 1.55× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,700.0 | 1.55× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,250.0 | 1.49× slower |
| copysign **NumPy wins** | 1,024 elements | 725.0 | 1,073.0 | 1.48× slower |
| logical xor **NumPy wins** | 1,024 elements | 918.2 | 1,334.1 | 1.45× slower |
| left shift **NumPy wins** | 1,024 elements | 508.7 | 730.9 | 1.44× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,542.5 | 2,191.8 | 1.42× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 810.0 | 1,150.0 | 1.42× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 815.0 | 1,150.0 | 1.41× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,634.5 | 6,482.0 | 1.40× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 650.0 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 3,500.0 | 1.37× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,500.0 | 1.36× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 529.0 | 721.2 | 1.36× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,501.9 | 10,112.5 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 1,060.0 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,013.3 | 1,356.5 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 494.4 | 657.5 | 1.33× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,450.0 | 1.33× slower |
| divide **NumPy wins** | 1,024 elements | 499.3 | 658.3 | 1.32× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,101.0 | 10,674.5 | 1.32× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,401.6 | 1,839.5 | 1.31× slower |
| divmod **NumPy wins** | 1,024 elements | 8,149.6 | 10,681.0 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,404.2 | 1,838.5 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,000.0 | 1.30× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,412.8 | 1,823.7 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,900.0 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 11,700.0 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 18,100.0 | 1.28× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 900.0 | 1,150.0 | 1.28× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 910.0 | 1,150.0 | 1.26× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,409.2 | 1,771.4 | 1.26× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 670.0 | 840.0 | 1.25× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,240.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 17,700.0 | 1.24× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 680.0 | 840.0 | 1.24× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 680.0 | 840.0 | 1.24× slower |
| round **NumPy wins** | 1,024 elements | 820.3 | 1,000.5 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,700.0 | 17,900.0 | 1.22× slower |
| signbit **NumPy wins** | 1,024 elements | 411.0 | 498.5 | 1.21× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,170.0 | 2,630.0 | 1.21× slower |
| logical not **NumPy wins** | 1,024 elements | 675.0 | 815.9 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,423.5 | 1,718.9 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 11,650.0 | 1.21× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,425.0 | 16,200.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 11,900.0 | 1.20× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,919.8 | 2,305.3 | 1.20× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,943.9 | 2,321.7 | 1.19× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| around **NumPy wins** | 1,024 elements | 893.0 | 1,037.5 | 1.16× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,790.0 | 14,505.0 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,275.0 | 2,580.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 3,450.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,525.0 | 14,015.0 | 1.12× slower |
| sqrt **NumPy wins** | 1,024 elements | 632.3 | 704.4 | 1.11× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 478.8 | 527.2 | 1.10× slower |
| bitwise or **NumPy wins** | 1,024 elements | 484.8 | 527.9 | 1.09× slower |
| bitwise and **NumPy wins** | 1,024 elements | 485.6 | 525.4 | 1.08× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 750.0 | 800.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 14,700.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 14,700.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 440.0 | 461.9 | 1.05× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 426.8 | 446.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 80.0 | 1.05× slower |
| operator.xor **NumPy wins** | 1,024 elements | 492.8 | 515.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 496.3 | 515.2 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| invert **NumPy wins** | 1,024 elements | 429.7 | 445.6 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,700.0 | 1.03× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 430.8 | 445.6 | 1.03× slower |
| bitwise not **NumPy wins** | 1,024 elements | 430.8 | 445.5 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 441.2 | 454.9 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,030.0 | 1.03× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 442.6 | 454.9 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,900.0 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 443.1 | 455.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 20,800.0 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 445.1 | 456.0 | 1.02× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,050.0 | 2,100.0 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,013.7 | 1,034.3 | 1.02× slower |
| ptp **NumPy wins** | 1,024 elements | 1,633.5 | 1,663.5 | 1.02× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 431.5 | 439.3 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,820.0 | 9,990.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,600.1 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,400.0 | 14,600.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,750.0 | 13,900.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,854.5 | 6,913.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,854.8 | 6,912.8 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 512.5 | 515.0 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 4,714.0 | 4,726.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.9 | 52.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,720.5 | 6,724.0 | 1.00× slower |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 3,900.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| integer operator.invert | 1,024 elements, int64 | 441.5 | 439.7 | 1.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,700.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 10,155.0 | 10,080.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 7,090.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 11,100.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.3 | 51.8 | 1.01× faster |
| Array method: tolist | 3 elements | 100.4 | 99.3 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.8 | 194.4 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 5,200.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,200.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 6,920.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| around.decimals | 1,024 elements | 2,172.5 | 2,126.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,664.7 | 8,479.8 | 1.02× faster |
| round.decimals | 1,024 elements | 2,141.0 | 2,094.5 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 460.9 | 449.3 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 467.8 | 455.7 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 11,040.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,060.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 4,360.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,350.0 | 8,100.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 8,000.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 5,330.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 4,380.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| sinh | 1,024 elements | 4,928.0 | 4,765.5 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 4,225.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,700.0 | 1.03× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.1 | 440.6 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,000.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,200.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.2 | 78.3 | 1.04× faster |
| integer operator.less | 1,024 elements, int64 | 460.3 | 443.7 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 456.7 | 440.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 4,015.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,545.0 | 4,360.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,100.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,216.0 | 4,034.0 | 1.05× faster |
| log1p | 1,024 elements | 4,856.0 | 4,646.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.0 | 6,300.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,090.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 8,900.0 | 1.05× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 1,550.0 | 1.05× faster |
| arccos | 1,024 elements | 4,562.3 | 4,334.7 | 1.05× faster |
| arctan | 1,024 elements | 3,587.5 | 3,403.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,100.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,000.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| sin | 1,024 elements | 4,109.3 | 3,881.8 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 4,670.0 | 4,410.0 | 1.06× faster |
| integer abs | 1,024 elements, int64 | 437.0 | 412.4 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,800.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| log2 | 1,024 elements | 3,121.0 | 2,937.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 10,900.0 | 1.06× faster |
| log | 1,024 elements | 3,150.0 | 2,958.5 | 1.06× faster |
| integer absolute | 1,024 elements, int64 | 438.2 | 411.3 | 1.07× faster |
| tan | 1,024 elements | 3,719.5 | 3,488.8 | 1.07× faster |
| sin out | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| expm1 | 1,024 elements | 2,965.0 | 2,762.5 | 1.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 2,160.0 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 6,300.0 | 1.08× faster |
| cos | 1,024 elements | 2,843.4 | 2,631.8 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 207.3 | 191.4 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,800.0 | 1.08× faster |
| integer operator.not equal | 1,024 elements, int64 | 482.5 | 441.0 | 1.09× faster |
| exp | 1,024 elements | 2,306.5 | 2,099.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,450.0 | 1.10× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,800.0 | 1.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 445.2 | 402.7 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,700.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,700.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,450.0 | 3,100.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,179.0 | 44,735.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,665.5 | 49,456.5 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.0 | 1.13× faster |
| sign | 1,024 elements | 956.5 | 837.8 | 1.14× faster |
| Array method: transpose | 1,024 elements | 175.5 | 153.5 | 1.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 2,230.0 | 1.14× faster |
| integer operator.equal | 1,024 elements, int64 | 513.3 | 447.6 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,707.0 | 10,184.5 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 4,400.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,400.0 | 1.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 370.0 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.0 | 1,140.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 2,050.0 | 1.17× faster |
| count nonzero | 1,024 elements | 587.0 | 501.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 370.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,105.0 | 2,590.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: transpose | 3 elements | 175.5 | 146.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| amax | 1,024 elements | 983.3 | 813.5 | 1.21× faster |
| amin | 1,024 elements | 983.7 | 813.6 | 1.21× faster |
| hypot | 1,024 elements | 3,041.5 | 2,513.4 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 4,250.0 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 325.0 | 1.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,365.0 | 2,725.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.7 | 79.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 4,200.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,900.0 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 290.0 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 3,300.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 169.0 | 136.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.5 | 78.4 | 1.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,140.0 | 20,150.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 1,240.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 200.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 137.1 | 109.6 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,215.0 | 20,155.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 370.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| fromiter | 1,024 elements | 13,608.0 | 10,707.0 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 700.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,703.0 | 1,335.0 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 20,100.0 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,070.0 | 5,500.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,850.0 | 20,090.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,845.0 | 4,530.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 4,515.0 | 1.29× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 1,500.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,009.5 | 39,164.0 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,550.0 | 1,950.0 | 1.31× faster |
| float64 | scalar 3 | 105.5 | 80.5 | 1.31× faster |
| float64 | scalar 1,024 | 105.5 | 80.5 | 1.31× faster |
| clip | 1,024 elements | 1,944.1 | 1,481.8 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,510.0 | 20,180.0 | 1.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 250.0 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 20,165.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.3 | 1,013.2 | 1.33× faster |
| subtract | 3 elements | 248.5 | 187.3 | 1.33× faster |
| bincount | 1,024 elements | 1,540.0 | 1,160.0 | 1.33× faster |
| add | 3 elements | 250.8 | 188.7 | 1.33× faster |
| pow | 3 elements | 281.4 | 211.4 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,089.0 | 35,315.5 | 1.33× faster |
| power | 3 elements | 281.6 | 210.8 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,930.0 | 20,130.0 | 1.34× faster |
| multiply | 3 elements | 250.8 | 186.9 | 1.34× faster |
| mod | 3 elements | 268.6 | 199.9 | 1.34× faster |
| iterable | 1,024 elements | 107.5 | 80.0 | 1.34× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,130.0 | 20,110.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| zeros | 1,024 elements | 231.4 | 171.3 | 1.35× faster |
| remainder | 3 elements | 270.8 | 199.6 | 1.36× faster |
| iterable | 3 elements | 108.0 | 79.5 | 1.36× faster |
| nvarray | 3 elements | 119.3 | 87.4 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 9,300.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,005.0 | 730.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,655.0 | 11,330.0 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 9,200.0 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 119.5 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 9,400.0 | 1.39× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 215.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 9,500.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 499.9 | 1.40× faster |
| frombuffer | 3 elements | 164.0 | 117.0 | 1.40× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 320.0 | 1.41× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 320.0 | 1.41× faster |
| nvarray | 1,024 elements | 229.5 | 163.2 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 517.4 | 367.3 | 1.41× faster |
| frombuffer.writable | 3 elements | 167.0 | 118.5 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 9,000.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 518.5 | 367.1 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,705.0 | 11,060.0 | 1.42× faster |
| frombuffer | 1,024 elements | 167.0 | 117.5 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 225.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 8,900.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 3,120.0 | 1.43× faster |
| zeros | 3 elements | 121.8 | 84.9 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 9,100.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: reshape | 3 elements | 137.1 | 95.2 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 590.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,700.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 9,000.0 | 1.44× faster |
| isneginf | 1,024 elements | 1,331.0 | 920.5 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 855.0 | 590.0 | 1.45× faster |
| empty | 3 elements | 120.2 | 82.9 | 1.45× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 310.0 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,805.0 | 10,870.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 550.0 | 1.45× faster |
| floor divide | 3 elements | 276.2 | 189.3 | 1.46× faster |
| mod | 1,024 elements | 7,484.0 | 5,123.2 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 415.0 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 500.0 | 340.0 | 1.47× faster |
| remainder | 1,024 elements | 7,496.3 | 5,096.9 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 665.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,211.4 | 1,495.0 | 1.48× faster |
| trunc | 3 elements | 246.0 | 166.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D vector subtraction | pre-existing rows | 260.8 | 175.1 | 1.49× faster |
| random.seed | seed value | 1,426.0 | 953.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| square | 3 elements | 247.0 | 164.5 | 1.50× faster |
| true divide | 3 elements | 243.3 | 161.4 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 260.3 | 171.8 | 1.52× faster |
| interp | 1,024 elements | 4,806.5 | 3,154.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,200.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,305.0 | 1,510.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| divide | 3 elements | 247.5 | 161.3 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 8,500.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,400.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,200.0 | 1.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| fromiter | 3 elements | 378.5 | 246.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 660.0 | 1.55× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| equal | 1,024 elements | 595.4 | 385.2 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.5 | 169.7 | 1.55× faster |
| 2D vector addition | pre-existing rows | 262.3 | 169.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,715.0 | 2,390.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| ceil | 1,024 elements | 427.1 | 273.6 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 7,900.0 | 1.56× faster |
| 3D vector addition | pre-existing rows | 265.4 | 169.7 | 1.56× faster |
| floor | 1,024 elements | 429.3 | 274.4 | 1.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,500.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 8,100.0 | 1.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.4 | 168.4 | 1.57× faster |
| empty | 1,024 elements | 141.2 | 89.9 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,365.5 | 16,144.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| not equal | 1,024 elements | 600.1 | 381.6 | 1.57× faster |
| less equal | 1,024 elements | 591.4 | 375.2 | 1.58× faster |
| ndim | 3 elements | 154.5 | 98.0 | 1.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,300.0 | 1.58× faster |
| ndim | 1,024 elements | 154.0 | 97.5 | 1.58× faster |
| less | 1,024 elements | 593.1 | 375.5 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 7,850.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| greater | 1,024 elements | 596.2 | 376.2 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| greater equal | 1,024 elements | 597.6 | 375.4 | 1.59× faster |
| concatenate | 3 elements | 432.5 | 271.5 | 1.59× faster |
| in-place bitwise and | 1,024 elements | 799.9 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 280.0 | 1.61× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,930.0 | 1,200.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,100.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| negative | 1,024 elements | 426.0 | 262.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,150.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 5,900.0 | 1.63× faster |
| absolute | 1,024 elements | 427.1 | 261.6 | 1.63× faster |
| fabs | 3 elements | 254.0 | 155.5 | 1.63× faster |
| squeeze | 1 × 3 | 246.0 | 150.5 | 1.63× faster |
| vecdot | 1,024 elements | 887.0 | 542.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 165.0 | 1.64× faster |
| abs | 1,024 elements | 429.0 | 261.7 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 3,350.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.4 | 146.7 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| fmin | 3 elements | 280.5 | 170.0 | 1.65× faster |
| arcsinh | 3 elements | 260.0 | 157.5 | 1.65× faster |
| prod | 1,024 elements | 2,170.5 | 1,314.0 | 1.65× faster |
| copysign | 3 elements | 282.0 | 170.5 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,889.1 | 2,348.4 | 1.66× faster |
| array | 3 elements | 223.9 | 135.1 | 1.66× faster |
| var | 1,024 elements | 5,519.0 | 3,311.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| var | 3 elements | 4,610.0 | 2,766.0 | 1.67× faster |
| atleast 1d | 3 elements | 226.0 | 135.5 | 1.67× faster |
| fmax | 3 elements | 284.0 | 170.0 | 1.67× faster |
| add | 1,024 elements | 490.6 | 293.3 | 1.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 750.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 6,200.0 | 1.68× faster |
| multiply | 1,024 elements | 490.5 | 292.4 | 1.68× faster |
| subtract | 1,024 elements | 490.7 | 291.8 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| atleast 1d | 1,024 elements | 228.5 | 135.5 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,900.0 | 1.69× faster |
| arange | 1,024 elements | 448.8 | 264.7 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 7,360.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Array method: flatten | 3 elements | 167.9 | 98.7 | 1.70× faster |
| empty like | 3 elements | 205.0 | 120.5 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 248.9 | 146.3 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,700.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 405.0 | 1.70× faster |
| flip | 3 elements | 342.5 | 201.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 6,100.0 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,365.0 | 800.0 | 1.71× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 380.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,600.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,000.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,400.0 | 1.72× faster |
| Array method: copy | 3 elements | 167.8 | 97.5 | 1.72× faster |
| flip | 1,024 elements | 340.0 | 197.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| size | 1,024 elements | 180.0 | 104.5 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,850.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 6,400.0 | 1.73× faster |
| sinh | 3 elements | 257.0 | 148.5 | 1.73× faster |
| ones | 1,024 elements | 724.7 | 418.6 | 1.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,005.0 | 580.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| size | 3 elements | 180.5 | 104.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,670.0 | 17,070.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| arcsin | 3 elements | 255.5 | 146.0 | 1.75× faster |
| expm1 | 3 elements | 251.0 | 143.0 | 1.76× faster |
| degrees | 3 elements | 227.8 | 129.7 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,934.5 | 1,097.8 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| rad2deg | 3 elements | 228.1 | 129.2 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| arctan | 3 elements | 261.0 | 147.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,295.0 | 17,060.0 | 1.78× faster |
| integer less equal | 3 elements, int64 | 248.7 | 139.9 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,575.0 | 8,760.0 | 1.78× faster |
| rint | 3 elements | 252.5 | 142.0 | 1.78× faster |
| fmin.different | 3 elements | 254.5 | 143.0 | 1.78× faster |
| isposinf | 1,024 elements | 1,638.5 | 920.0 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| integer not equal | 3 elements, int64 | 251.6 | 141.1 | 1.78× faster |
| integer equal | 3 elements, int64 | 248.4 | 139.2 | 1.78× faster |
| integer greater equal | 3 elements, int64 | 251.0 | 140.6 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 515.0 | 1.79× faster |
| diagonal | 1 × 3 | 454.0 | 254.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| integer greater | 3 elements, int64 | 250.9 | 140.1 | 1.79× faster |
| integer less | 3 elements, int64 | 249.2 | 139.1 | 1.79× faster |
| log2 | 3 elements | 247.0 | 137.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| diagonal | 32 × 32 | 459.0 | 255.0 | 1.80× faster |
| exp | 3 elements | 253.0 | 140.5 | 1.80× faster |
| log1p | 3 elements | 267.5 | 148.5 | 1.80× faster |
| integer pow | 3 elements, int64 | 247.9 | 137.5 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 255.0 | 1.80× faster |
| integer power | 3 elements, int64 | 247.6 | 137.2 | 1.80× faster |
| deg2rad | 3 elements | 228.9 | 126.4 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,900.0 | 1.82× faster |
| radians | 3 elements | 228.9 | 126.0 | 1.82× faster |
| logical xor | 3 elements | 249.6 | 137.3 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,300.0 | 1.82× faster |
| left shift | 3 elements | 246.5 | 135.3 | 1.82× faster |
| 3D vector component-wise division | pre-existing rows | 259.9 | 142.6 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 256.9 | 140.3 | 1.83× faster |
| square | 1,024 elements | 450.5 | 246.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| equal | 3 elements | 255.3 | 139.2 | 1.83× faster |
| unique: return counts | 512 elements | 7,275.0 | 3,965.0 | 1.83× faster |
| log10 | 3 elements | 263.0 | 143.0 | 1.84× faster |
| less | 3 elements | 257.1 | 139.7 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| greater | 3 elements | 260.1 | 141.0 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| Array method: flatten | 1,024 elements | 337.3 | 182.4 | 1.85× faster |
| right shift | 3 elements | 247.9 | 134.0 | 1.85× faster |
| Array method: copy | 1,024 elements | 337.0 | 181.9 | 1.85× faster |
| integer remainder | 3 elements, int64 | 248.3 | 134.0 | 1.85× faster |
| integer mod | 3 elements, int64 | 248.5 | 133.9 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| greater equal | 3 elements | 261.3 | 140.6 | 1.86× faster |
| full | 1,024 elements | 671.0 | 360.5 | 1.86× faster |
| not equal | 3 elements | 262.1 | 140.8 | 1.86× faster |
| less equal | 3 elements | 259.7 | 139.4 | 1.86× faster |
| bitwise xor | 3 elements | 254.7 | 136.4 | 1.87× faster |
| Output reuse: equal | 512 × 3, float64 | 785.0 | 420.0 | 1.87× faster |
| integer add | 3 elements, int64 | 247.9 | 132.6 | 1.87× faster |
| bitwise and | 3 elements | 253.5 | 135.3 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 810.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,450.0 | 2,900.0 | 1.88× faster |
| operator.divmod | 3 elements | 560.0 | 297.8 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,748.0 | 927.0 | 1.89× faster |
| integer subtract | 3 elements, int64 | 245.7 | 130.2 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,290.0 | 4,390.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| bitwise or | 3 elements | 256.9 | 135.7 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 473.4 | 249.9 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,950.0 | 1.90× faster |
| signbit | 3 elements | 250.5 | 132.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,000.0 | 1.90× faster |
| log | 3 elements | 255.5 | 134.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 650.0 | 1.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,900.0 | 1.92× faster |
| unique | 1,024 elements | 12,385.5 | 6,452.0 | 1.92× faster |
| integer add | 1,024 elements, int64 | 483.4 | 251.8 | 1.92× faster |
| integer multiply | 3 elements, int64 | 249.1 | 129.7 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,778.5 | 923.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| bincount | 3 elements | 272.0 | 141.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| arctan2 | 3 elements | 269.4 | 139.3 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,900.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,190.0 | 17,080.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 5,000.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| isinf | 3 elements | 258.5 | 132.5 | 1.95× faster |
| integer divmod | 3 elements, int64 | 552.8 | 283.1 | 1.95× faster |
| isnan | 3 elements | 254.0 | 130.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| logical or | 3 elements | 272.0 | 139.0 | 1.96× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,690.0 | 1.96× faster |
| where | 1,024 elements | 1,096.7 | 559.8 | 1.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 9,160.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,580.0 | 17,015.0 | 1.97× faster |
| Array method: astype | 3 elements | 217.4 | 109.9 | 1.98× faster |
| isfinite | 3 elements | 261.0 | 131.0 | 1.99× faster |
| isscalar | 3 elements | 451.5 | 226.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| arange | 3 elements | 263.8 | 131.8 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,780.0 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,305.3 | 649.4 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,305.5 | 649.4 | 2.01× faster |
| atleast 2d | 1,024 elements | 389.0 | 193.5 | 2.01× faster |
| isscalar | 1,024 elements | 445.0 | 220.5 | 2.02× faster |
| logical and | 3 elements | 256.6 | 127.1 | 2.02× faster |
| atleast 2d | 3 elements | 392.0 | 194.0 | 2.02× faster |
| integer operator.equal | 3 elements, int64 | 268.3 | 132.7 | 2.02× faster |
| full like | 1,024 elements | 811.0 | 400.0 | 2.03× faster |
| hypot | 3 elements | 252.3 | 124.1 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 241.0 | 118.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 1,160.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| floor | 3 elements | 232.3 | 113.3 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 7,650.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 7,400.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| operator.left shift | 3 elements | 258.3 | 125.4 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,510.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 7,400.0 | 2.06× faster |
| ceil | 3 elements | 232.7 | 112.9 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 484.6 | 235.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 935.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,600.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,500.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 7,500.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,980.0 | 1,440.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| round.decimals | 3 elements | 1,453.5 | 700.5 | 2.07× faster |
| concatenate | 1,024 elements | 958.0 | 461.5 | 2.08× faster |
| repeat | 1,024 elements | 1,703.0 | 819.5 | 2.08× faster |
| around.decimals | 3 elements | 1,507.0 | 725.0 | 2.08× faster |
| operator.floordiv | 3 elements | 265.8 | 127.8 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 7,400.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,322.4 | 634.9 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,215.0 | 3,940.0 | 2.09× faster |
| integer operator.less equal | 3 elements, int64 | 263.0 | 126.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 7,300.0 | 2.10× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.5 | 124.9 | 2.10× faster |
| integer operator.less | 3 elements, int64 | 263.6 | 125.3 | 2.10× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 775.7 | 367.6 | 2.11× faster |
| operator.xor | 3 elements | 262.3 | 124.2 | 2.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,240.0 | 1,060.0 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| operator.right shift | 3 elements | 260.1 | 122.9 | 2.12× faster |
| result type | 1,024 elements | 143.2 | 67.5 | 2.12× faster |
| normalize | 1,024 elements | 1,914.7 | 902.4 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| result type | 3 elements | 143.8 | 67.6 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| ones like | 1,024 elements | 946.5 | 444.0 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 268.0 | 125.5 | 2.14× faster |
| integer operator.greater equal | 3 elements, int64 | 269.9 | 126.1 | 2.14× faster |
| copy | 1,024 elements | 500.5 | 233.5 | 2.14× faster |
| integer operator.greater | 3 elements, int64 | 267.1 | 124.6 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 508.3 | 236.3 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 261.8 | 121.5 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 3,289.4 | 1,526.1 | 2.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.8 | 122.7 | 2.16× faster |
| maximum | 3 elements | 253.3 | 117.2 | 2.16× faster |
| copy | 3 elements | 326.0 | 150.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 800.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 261.4 | 119.4 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 4,220.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| logical not | 3 elements | 230.8 | 104.2 | 2.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| arccos | 3 elements | 238.2 | 107.0 | 2.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 788.1 | 353.1 | 2.23× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 229.0 | 102.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 440.0 | 2.24× faster |
| integer negative | 3 elements, int64 | 230.9 | 103.0 | 2.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 285.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| cos | 3 elements | 231.8 | 102.8 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| linalg.norm | 1,024 elements | 1,245.7 | 551.8 | 2.26× faster |
| tan | 3 elements | 237.1 | 105.0 | 2.26× faster |
| bitwise not | 3 elements | 230.6 | 102.1 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| positive | 3 elements | 232.0 | 102.5 | 2.26× faster |
| integer operator.subtract | 3 elements, int64 | 262.1 | 115.6 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 292.5 | 129.0 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 267.4 | 117.9 | 2.27× faster |
| invert | 3 elements | 231.3 | 101.9 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,850.0 | 2.27× faster |
| bitwise invert | 3 elements | 233.5 | 102.8 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 425.8 | 187.4 | 2.27× faster |
| bool | scalar 1,024 | 178.5 | 78.5 | 2.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| sin | 3 elements | 241.1 | 105.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| bool | scalar 3 | 178.5 | 78.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 261.9 | 114.4 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,795.0 | 4,715.0 | 2.29× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,600.0 | 2.30× faster |
| sign | 3 elements | 234.8 | 101.7 | 2.31× faster |
| integer minimum | 3 elements, int64 | 248.1 | 107.4 | 2.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 232.5 | 100.4 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,650.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 560.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 248.6 | 106.9 | 2.33× faster |
| indices | 32 × 32 | 2,321.0 | 996.5 | 2.33× faster |
| unravel index | 3 elements | 500.0 | 214.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| count nonzero | 3 elements | 218.5 | 93.5 | 2.34× faster |
| transpose | 1 × 3 | 280.5 | 120.0 | 2.34× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 790.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| integer absolute | 3 elements, int64 | 233.6 | 99.6 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,600.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Array method: all | 1,024 elements | 1,132.3 | 480.7 | 2.36× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 1,320.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| minimum | 3 elements | 282.9 | 119.2 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| transpose | 16 × 64 | 285.0 | 119.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,670.0 | 2.41× faster |
| absolute | 3 elements | 236.5 | 97.4 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 350.0 | 2.43× faster |
| sqrt | 3 elements | 225.5 | 92.8 | 2.43× faster |
| frombuffer.offset | 3 elements | 322.5 | 132.5 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 236.6 | 97.2 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 437.1 | 179.3 | 2.44× faster |
| array equal | 1,024 elements | 1,357.0 | 556.5 | 2.44× faster |
| array equiv | 1,024 elements | 1,525.5 | 625.5 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 7,000.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| isclose | 1,024 elements | 10,546.0 | 4,309.0 | 2.45× faster |
| abs | 3 elements | 236.9 | 96.5 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 1,535.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| Array method: min | 3 elements | 375.7 | 152.1 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 235.7 | 95.4 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 133.5 | 2.48× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 245.0 | 97.8 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,110.0 | 1,640.0 | 2.51× faster |
| fliplr | 3 elements | 262.0 | 104.0 | 2.52× faster |
| negative | 3 elements | 236.7 | 93.9 | 2.52× faster |
| Array method: max | 3 elements | 376.3 | 149.2 | 2.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 150.0 | 2.53× faster |
| take | 1,024 elements | 2,443.5 | 963.5 | 2.54× faster |
| nonzero | 3 elements | 391.0 | 154.0 | 2.54× faster |
| divmod | 3 elements | 564.1 | 221.8 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 243.2 | 95.4 | 2.55× faster |
| column stack | 1,024 elements | 2,331.5 | 909.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,350.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 249.3 | 96.6 | 2.58× faster |
| fliplr | 1,024 elements | 269.5 | 104.0 | 2.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,555.0 | 600.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,795.0 | 4,520.0 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 244.4 | 93.5 | 2.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,360.0 | 2,810.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,312.0 | 7,350.0 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 247.7 | 94.2 | 2.63× faster |
| reshape | 1,024 elements | 441.5 | 167.5 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: vecdot | 8 × 3, float64 | 725.0 | 275.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,603.0 | 7,431.1 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,855.0 | 700.0 | 2.65× faster |
| int64 | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| int64 | scalar 1,024 | 197.5 | 74.5 | 2.65× faster |
| intp | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 244.8 | 92.1 | 2.66× faster |
| intp | scalar 1,024 | 199.5 | 75.0 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 4,000.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| array equiv | 3 elements | 1,048.5 | 389.0 | 2.70× faster |
| Array method: prod | 3 elements | 438.0 | 162.0 | 2.70× faster |
| integer divide | 1,024 elements, int64 | 1,699.4 | 628.4 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.7 | 188.8 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,702.6 | 628.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.6 | 188.4 | 2.72× faster |
| diag | 32 elements | 963.0 | 353.5 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.9 | 187.5 | 2.74× faster |
| matmul | 1,024 elements | 902.6 | 329.3 | 2.74× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.7 | 189.8 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 560.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.4 | 193.0 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.1 | 185.6 | 2.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.6 | 185.0 | 2.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,240.0 | 4,750.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| allclose | 1,024 elements | 11,807.5 | 4,222.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 575.0 | 2.80× faster |
| outer | 1,024 elements | 7,028.0 | 2,507.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,350.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.0 | 190.3 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.0 | 179.5 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 537.1 | 189.7 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.2 | 180.3 | 2.84× faster |
| 2D vector negation | pre-existing rows | 246.5 | 86.9 | 2.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,731.2 | 610.3 | 2.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.7 | 189.6 | 2.84× faster |
| 3D vector negation | pre-existing rows | 249.5 | 87.7 | 2.84× faster |
| squared distance | 1,024 elements | 1,362.1 | 478.4 | 2.85× faster |
| unravel index | 1,024 elements | 1,968.0 | 690.5 | 2.85× faster |
| Array method: sum | 1,024 elements | 591.7 | 207.5 | 2.85× faster |
| Output reuse: clip | 8 × 3, float64 | 1,255.0 | 440.0 | 2.85× faster |
| array equal | 3 elements | 905.5 | 317.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 1,015.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,240.0 | 4,620.0 | 2.87× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 540.4 | 187.8 | 2.88× faster |
| diag | 3 elements | 739.0 | 255.5 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 90.0 | 2.90× faster |
| random.rand | 3 elements | 404.5 | 139.0 | 2.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 790.0 | 2.91× faster |
| Array method: astype | 1,024 elements | 661.9 | 227.3 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,312.0 | 3,883.5 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.0 | 187.2 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,050.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.1 | 181.9 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| eye | 32 × 32 | 1,017.5 | 347.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 760.0 | 2.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 437.5 | 148.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.5 | 181.3 | 2.95× faster |
| sort | 3 elements, non-monotonic | 598.5 | 202.0 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,265.0 | 4,470.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,335.0 | 4,490.0 | 2.97× faster |
| where(condition): 2d | 512 × 2 | 4,515.0 | 1,520.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,900.0 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,000.0 | 1,340.0 | 2.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,400.0 | 4,480.0 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 540.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| Array method: any | 3 elements | 760.5 | 253.5 | 3.00× faster |
| column stack | 3 elements | 1,277.0 | 425.0 | 3.00× faster |
| trace | 32 × 32 | 707.5 | 234.5 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| matmul | 3 elements | 475.0 | 157.1 | 3.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.6 | 137.9 | 3.03× faster |
| eye | 2 × 2 | 732.5 | 241.5 | 3.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 500.0 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,720.0 | 4,475.0 | 3.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 730.0 | 3.07× faster |
| reshape | 3 elements | 470.0 | 153.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.0 | 136.1 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 600.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| vstack | 1,024 elements | 1,951.0 | 626.0 | 3.12× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 205.0 | 3.12× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.4 | 135.9 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 595.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,490.0 | 3.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.3 | 135.3 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| operator.matmul | 1,024 elements | 918.0 | 291.0 | 3.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 730.0 | 3.16× faster |
| vstack | 3 elements | 1,367.0 | 432.5 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,170.0 | 3.16× faster |
| diff | 1,024 elements | 1,555.0 | 491.5 | 3.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as left operand | 426.4 | 133.7 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| trace | 1 × 3 | 701.5 | 219.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,860.0 | 4,320.0 | 3.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.7 | 139.3 | 3.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 690.0 | 3.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.7 | 129.8 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,050.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,050.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.2 | 137.8 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,930.0 | 4,320.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,950.0 | 4,325.0 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 480.0 | 3.23× faster |
| diff | 3 elements | 1,263.0 | 391.0 | 3.23× faster |
| 2D vector addition | existing row, tuple as right operand | 435.5 | 134.4 | 3.24× faster |
| determinant | 32 × 32 | 6,306.3 | 1,944.1 | 3.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as right operand | 442.9 | 136.0 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.6 | 137.1 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,350.0 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 450.5 | 137.8 | 3.27× faster |
| Arguments: unique equal nan | 512 elements | 7,750.0 | 2,370.0 | 3.27× faster |
| Array protocol: iter | 3 int64 elements | 388.1 | 118.6 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 416.9 | 126.8 | 3.29× faster |
| 3D vector addition | existing row, tuple as left operand | 447.0 | 135.4 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| linalg.det | 32 × 32 | 6,455.4 | 1,939.3 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,262.9 | 1,273.2 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 570.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 380.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| integer divide | 3 elements, int64 | 536.4 | 158.5 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,595.0 | 470.0 | 3.39× faster |
| integer true divide | 3 elements, int64 | 538.8 | 158.7 | 3.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 447.6 | 131.8 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 850.0 | 250.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 510.0 | 3.41× faster |
| dot | 1,024 elements | 819.0 | 240.0 | 3.41× faster |
| ravel multi index | 3 elements | 609.5 | 178.5 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| inner | 1,024 elements | 952.0 | 277.5 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.4 | 128.6 | 3.44× faster |
| positive | 1,024 elements | 645.6 | 187.2 | 3.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,275.0 | 1,520.0 | 3.47× faster |
| broadcast arrays | 1,024 elements | 824.5 | 237.0 | 3.48× faster |
| integer operator.matmul | 3 elements, int64 | 469.7 | 134.8 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,640.0 | 1,330.0 | 3.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,205.0 | 3.50× faster |
| nonzero | 1,024 elements | 2,967.5 | 846.5 | 3.51× faster |
| broadcast arrays | 3 elements | 828.0 | 236.0 | 3.51× faster |
| rollaxis | 1 × 3 | 514.0 | 146.5 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,130.0 | 3.51× faster |
| rollaxis | 16 × 64 | 517.0 | 147.0 | 3.52× faster |
| vecdot | 3 elements | 444.0 | 126.0 | 3.52× faster |
| distance | 1,024 elements | 1,821.1 | 515.8 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,650.0 | 1,600.0 | 3.53× faster |
| empty like | 1,024 elements | 418.0 | 118.0 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,055.0 | 1,990.0 | 3.55× faster |
| take | 3 elements | 624.5 | 175.5 | 3.56× faster |
| all | 1,024 elements | 1,555.8 | 437.2 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,395.0 | 670.0 | 3.57× faster |
| moveaxis | 16 × 64 | 1,708.0 | 476.0 | 3.59× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| flatnonzero | 3 elements | 748.5 | 208.5 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 905.0 | 250.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| identity | 32 × 32 | 1,354.5 | 372.5 | 3.64× faster |
| stack | 1,024 elements | 1,940.9 | 533.3 | 3.64× faster |
| moveaxis | 1 × 3 | 1,712.5 | 469.0 | 3.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,450.0 | 2,850.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 930.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| squared length | 1,024 elements | 856.2 | 230.2 | 3.72× faster |
| flatnonzero | 1,024 elements | 3,351.0 | 900.0 | 3.72× faster |
| cross | 1,024 × 3 | 16,805.5 | 4,508.3 | 3.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| full like | 3 elements | 623.0 | 165.0 | 3.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 360.0 | 3.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 470.0 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 215.0 | 3.81× faster |
| degrees | 1,024 elements | 1,214.3 | 317.6 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,425.0 | 1,680.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,440.0 | 3.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,450.0 | 1,159.5 | 3.84× faster |
| rad2deg | 1,024 elements | 1,213.2 | 316.1 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| integer operator.true divide | 3 elements, int64 | 543.0 | 140.9 | 3.85× faster |
| meshgrid | two 32-element vectors | 7,004.5 | 1,816.5 | 3.86× faster |
| operator.matmul | 3 elements | 473.5 | 122.5 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| where | 3 elements | 493.1 | 126.6 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| identity | 2 × 2 | 1,050.0 | 268.0 | 3.92× faster |
| unique: return index | 512 elements | 13,115.0 | 3,340.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 819.5 | 207.5 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,925.0 | 740.0 | 3.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 640.0 | 3.95× faster |
| interp.unordered | 1,024 elements | 42,389.0 | 10,716.0 | 3.96× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,590.0 | 400.0 | 3.98× faster |
| full | 3 elements | 493.0 | 123.5 | 3.99× faster |
| stack | 3 elements | 1,354.3 | 339.1 | 3.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| interp.unordered | 3 elements | 646.0 | 160.5 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,105.0 | 520.0 | 4.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,115.0 | 275.0 | 4.05× faster |
| broadcast shapes | 3 elements | 837.5 | 206.5 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,325.0 | 4.08× faster |
| searchsorted | 3 elements | 593.5 | 145.5 | 4.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 530.0 | 4.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| std | 1,024 elements | 5,901.0 | 1,430.5 | 4.13× faster |
| repeat | 3 elements | 573.5 | 139.0 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,330.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 350.0 | 4.14× faster |
| Array method: sum | 3 elements | 374.8 | 90.1 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,135.0 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 500.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,251.0 | 1,006.5 | 4.22× faster |
| Array method: mean | 1,024 elements | 1,576.5 | 372.5 | 4.23× faster |
| interp | 3 elements | 650.0 | 153.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| ix  | 1,024 elements | 1,462.8 | 343.8 | 4.25× faster |
| Array protocol: repr | 1,024 int64 elements | 16,855.0 | 3,937.0 | 4.28× faster |
| Array method: all | 3 elements | 643.7 | 150.2 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 410.0 | 4.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 630.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,142.7 | 260.7 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 760.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 313.3 | 70.1 | 4.47× faster |
| ix  | 3 elements | 1,464.9 | 327.6 | 4.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 380.0 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,360.0 | 6,990.0 | 4.49× faster |
| broadcast to | 3 elements | 1,503.5 | 335.0 | 4.49× faster |
| broadcast to | 1,024 elements | 1,497.0 | 333.5 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,380.0 | 750.0 | 4.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 480.0 | 4.52× faster |
| expand dims | 3 elements | 1,044.0 | 229.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| expand dims | 1,024 elements | 1,056.5 | 230.5 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,655.0 | 6,890.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,925.0 | 6,020.0 | 4.64× faster |
| argmax | 3 elements | 654.0 | 140.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,270.0 | 700.0 | 4.67× faster |
| hstack | 1,024 elements | 1,521.2 | 323.9 | 4.70× faster |
| ravel multi index | 1,024 elements | 3,665.0 | 779.0 | 4.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| argmin | 3 elements | 664.0 | 140.5 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,475.0 | 310.0 | 4.76× faster |
| inner | 3 elements | 515.0 | 108.0 | 4.77× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,925.0 | 610.0 | 4.80× faster |
| fabs | 1,024 elements | 1,545.0 | 320.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,625.0 | 5,920.0 | 4.84× faster |
| Array method: any | 1,024 elements | 1,223.5 | 252.5 | 4.85× faster |
| array split | 1,024 elements | 3,850.5 | 793.5 | 4.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,915.0 | 2,040.0 | 4.86× faster |
| argsort | 3 elements, non-monotonic | 774.0 | 159.0 | 4.87× faster |
| split | 1,024 elements | 4,253.5 | 869.5 | 4.89× faster |
| around | 3 elements | 648.5 | 132.5 | 4.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,030.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,295.0 | 465.0 | 4.94× faster |
| array split | 3 elements | 3,268.0 | 659.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| split | 3 elements | 3,672.5 | 734.0 | 5.00× faster |
| sum | 1,024 elements | 1,099.3 | 219.1 | 5.02× faster |
| zeros like | 1,024 elements | 872.0 | 172.9 | 5.04× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 450.0 | 5.07× faster |
| meshgrid | two 3-element vectors | 6,369.5 | 1,252.5 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,625.0 | 5,220.0 | 5.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 5,220.0 | 5.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 180.0 | 5.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,915.0 | 560.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 245.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| array | 1,024 elements | 21,058.0 | 3,981.4 | 5.29× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,840.0 | 4,680.0 | 5.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,445.0 | 5,170.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,470.0 | 5,140.0 | 5.34× faster |
| zeros like: dtype=float | 512 elements | 910.0 | 170.0 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,190.0 | 4,690.0 | 5.37× faster |
| 3D vector dot product | pre-existing rows | 388.3 | 71.9 | 5.40× faster |
| dot | 3 elements | 388.8 | 71.5 | 5.44× faster |
| Array method: mean | 3 elements | 1,342.0 | 245.5 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| argwhere | 1,024 elements | 3,941.2 | 710.8 | 5.54× faster |
| 2D vector dot product | pre-existing rows | 392.0 | 70.6 | 5.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,565.0 | 4,595.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,965.0 | 4,630.0 | 5.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,340.0 | 590.0 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| radians | 1,024 elements | 1,210.3 | 213.4 | 5.67× faster |
| deg2rad | 1,024 elements | 1,212.6 | 213.6 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| round | 3 elements | 606.1 | 104.5 | 5.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 130.0 | 5.85× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 140.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| ones like | 3 elements | 744.5 | 126.5 | 5.89× faster |
| random.uniform | 3 elements | 1,081.0 | 181.0 | 5.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,640.0 | 440.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,990.0 | 3,475.0 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| ones | 3 elements | 535.2 | 88.2 | 6.07× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 910.0 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| diagflat | 32 elements | 2,541.5 | 411.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 20,525.0 | 3,280.0 | 6.26× faster |
| Arguments: interp period | 8 elements | 5,845.0 | 930.0 | 6.28× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,590.0 | 410.0 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,770.0 | 280.0 | 6.32× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,630.0 | 410.0 | 6.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| unique: return index | 8 elements | 2,745.0 | 420.0 | 6.54× faster |
| prod | 3 elements | 906.0 | 138.5 | 6.54× faster |
| cumsum | 3 elements | 885.5 | 133.5 | 6.63× faster |
| mean | 1,024 elements | 1,833.0 | 272.5 | 6.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,225.0 | 180.0 | 6.81× faster |
| squared length | 3 elements | 425.4 | 62.1 | 6.85× faster |
| hstack | 3 elements | 957.8 | 139.6 | 6.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 160.0 | 6.88× faster |
| tile | 1,024 elements | 2,169.0 | 313.5 | 6.92× faster |
| isneginf | 3 elements | 856.0 | 123.5 | 6.93× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,866.0 | 1,989.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 460.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 140.0 | 7.00× faster |
| 3D vector squared length | pre-existing rows | 433.8 | 61.8 | 7.02× faster |
| interp.periodic | 3 elements | 5,563.5 | 787.5 | 7.06× faster |
| any | 3 elements | 1,174.5 | 166.0 | 7.08× faster |
| outer | 3 elements | 1,280.5 | 180.5 | 7.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,700.0 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 432.4 | 60.5 | 7.15× faster |
| diagflat | 3 elements | 2,229.5 | 311.0 | 7.17× faster |
| ptp | 3 elements | 1,358.5 | 189.5 | 7.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| zeros like | 3 elements | 686.7 | 95.6 | 7.18× faster |
| clip | 3 elements | 1,182.0 | 161.5 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,650.0 | 1,700.0 | 7.44× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,765.0 | 25,110.0 | 7.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,655.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 370.0 | 7.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,440.0 | 1,650.0 | 7.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| indices | 2 × 2 | 1,527.5 | 197.5 | 7.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| amin | 3 elements | 851.0 | 108.0 | 7.88× faster |
| cumprod | 3 elements | 818.2 | 103.7 | 7.89× faster |
| amax | 3 elements | 844.4 | 106.9 | 7.90× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 150.0 | 7.93× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 365.0 | 8.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| isposinf | 3 elements | 1,043.5 | 124.0 | 8.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,700.0 | 200.0 | 8.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,295.0 | 150.0 | 8.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 891.4 | 102.7 | 8.68× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 300.0 | 8.70× faster |
| squared distance | 3 elements | 667.3 | 75.0 | 8.90× faster |
| linspace: endpoint=False | 8 samples | 2,420.0 | 270.0 | 8.96× faster |
| linspace | 1,024 elements | 3,188.8 | 354.0 | 9.01× faster |
| roll | 1,024 elements | 3,893.5 | 432.0 | 9.01× faster |
| 3D vector squared distance | pre-existing rows | 676.6 | 74.7 | 9.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| distance | 3 elements | 1,091.4 | 118.3 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,093.8 | 116.7 | 9.37× faster |
| 2D vector distance | pre-existing rows | 1,081.4 | 114.7 | 9.43× faster |
| 2D vector squared distance | pre-existing rows | 677.6 | 71.8 | 9.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| nansum | 3 elements, finite/NaN | 2,249.0 | 231.5 | 9.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 699.9 | 9.93× faster |
| random.randint | 3 elements | 2,333.5 | 234.0 | 9.97× faster |
| any | 1,024 elements | 1,656.0 | 166.0 | 9.98× faster |
| all | 3 elements | 1,059.6 | 106.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,930.0 | 790.0 | 10.04× faster |
| determinant | 3 × 3 | 1,383.1 | 136.1 | 10.16× faster |
| 3D vector length (norm) | pre-existing rows | 796.2 | 78.3 | 10.17× faster |
| mean | 3 elements | 1,581.5 | 155.0 | 10.20× faster |
| linalg.norm | 3 elements | 801.5 | 78.5 | 10.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| 2D vector length (norm) | pre-existing rows | 798.0 | 76.8 | 10.39× faster |
| linalg.det | 3 × 3 | 1,442.7 | 136.1 | 10.60× faster |
| tile | 3 elements | 1,660.0 | 143.5 | 11.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,225.0 | 190.0 | 11.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,570.0 | 130.0 | 12.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| argwhere | 3 elements | 1,326.9 | 106.5 | 12.46× faster |
| Output reuse: var | 8 × 3, float64 | 5,245.0 | 420.0 | 12.49× faster |
| unique: return counts | 8 elements | 4,880.0 | 390.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| normalize | 3 elements | 1,202.9 | 92.0 | 13.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmax | 3 elements, finite/NaN | 1,615.5 | 121.5 | 13.30× faster |
| nanmin | 3 elements, finite/NaN | 1,603.0 | 120.5 | 13.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,575.0 | 410.0 | 13.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,905.0 | 140.0 | 13.61× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,655.0 | 195.0 | 13.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,395.0 | 615.0 | 13.65× faster |
| roll | 3 elements | 3,603.0 | 263.5 | 13.67× faster |
| 3D vector normalization | pre-existing rows | 1,243.1 | 90.8 | 13.69× faster |
| 2D vector normalization | pre-existing rows | 1,240.9 | 88.5 | 14.02× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| linspace | 3 elements | 2,458.7 | 174.0 | 14.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 510.0 | 14.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| unique: axis=0, return counts | 512 × 2 | 138,450.0 | 9,360.0 | 14.79× faster |
| Arguments: unique equal nan | 8 elements | 4,635.0 | 310.0 | 14.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| Array protocol: contains | 3 int64 elements | 908.3 | 59.6 | 15.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: unique options | 8 elements | 8,220.0 | 525.0 | 15.66× faster |
| unique: axis=0, return index | 512 × 2 | 145,460.0 | 9,010.0 | 16.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,040.0 | 9,370.0 | 16.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,500.0 | 320.0 | 17.19× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 310.0 | 17.29× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 290.0 | 18.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.0 | 310.0 | 18.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 300.0 | 19.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 290.0 | 19.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 290.0 | 19.48× faster |
| unique | 3 elements | 3,700.0 | 189.7 | 19.50× faster |
| std | 3 elements | 4,962.0 | 205.0 | 24.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,475.0 | 670.0 | 26.08× faster |
| isclose | 3 elements | 8,121.0 | 264.0 | 30.76× faster |
| unique: axis=0, return index | 8 × 2 | 14,285.0 | 420.0 | 34.01× faster |
| unique: axis=0, return counts | 8 × 2 | 15,940.0 | 450.0 | 35.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,615.0 | 550.0 | 35.66× faster |
| allclose | 3 elements | 9,179.0 | 181.5 | 50.57× faster |
| 3D vector cross product | pre-existing rows | 9,723.0 | 96.0 | 101.28× faster |
| cross | 3 elements | 9,782.0 | 95.8 | 102.11× faster |
| Array protocol: repr | 3 int64 elements | 11,163.0 | 86.5 | 129.05× faster |
| coplanar | 4 points | 12,308.0 | 66.0 | 186.48× faster |
| coplanar | 1,024 points | 751,218.5 | 986.0 | 761.88× faster |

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
