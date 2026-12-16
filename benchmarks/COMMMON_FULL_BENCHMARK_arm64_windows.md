# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 17:56 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1852/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.83× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,218.0 | 4,037.5 | 3.31× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 1,535.0 | 3.27× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,500.0 | 3.26× slower |
| minimum **NumPy wins** | 1,024 elements | 516.7 | 1,494.1 | 2.89× slower |
| maximum **NumPy wins** | 1,024 elements | 522.3 | 1,501.9 | 2.88× slower |
| argmax **NumPy wins** | 1,024 elements | 1,214.0 | 3,434.0 | 2.83× slower |
| Array method: max **NumPy wins** | 1,024 elements | 540.5 | 1,408.6 | 2.61× slower |
| Array method: min **NumPy wins** | 1,024 elements | 537.7 | 1,374.4 | 2.56× slower |
| fmax **NumPy wins** | 1,024 elements | 554.5 | 1,376.5 | 2.48× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 850.0 | 2,010.0 | 2.36× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 850.0 | 2,005.0 | 2.36× slower |
| fmin.different **NumPy wins** | 1,024 elements | 525.0 | 1,217.0 | 2.32× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| rint **NumPy wins** | 1,024 elements | 461.0 | 1,043.0 | 2.26× slower |
| trunc **NumPy wins** | 1,024 elements | 473.5 | 1,068.5 | 2.26× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 450.0 | 990.0 | 2.20× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 450.0 | 990.0 | 2.20× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 460.0 | 990.0 | 2.15× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 870.0 | 1,780.0 | 2.05× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| fmin **NumPy wins** | 1,024 elements | 557.0 | 1,079.0 | 1.94× slower |
| right shift **NumPy wins** | 1,024 elements | 550.7 | 1,057.0 | 1.92× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 563.5 | 1,047.0 | 1.86× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 720.0 | 1,275.0 | 1.77× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,530.0 | 1.76× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 700.0 | 1.71× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,638.5 | 16,335.5 | 1.69× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,828.5 | 6,432.0 | 1.68× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,350.0 | 1.67× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 720.0 | 1,160.0 | 1.61× slower |
| isfinite **NumPy wins** | 1,024 elements | 439.5 | 699.0 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,090.0 | 1.59× slower |
| ptp **NumPy wins** | 1,024 elements | 1,736.5 | 2,726.5 | 1.57× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| isinf **NumPy wins** | 1,024 elements | 451.0 | 692.0 | 1.53× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,386.7 | 2,123.1 | 1.53× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,520.0 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,400.0 | 1.52× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 4,300.0 | 1.51× slower |
| isnan **NumPy wins** | 1,024 elements | 460.5 | 691.5 | 1.50× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 860.0 | 1,270.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 743.5 | 1,074.0 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 937.5 | 1,324.4 | 1.41× slower |
| divmod **NumPy wins** | 1,024 elements | 7,909.4 | 11,107.5 | 1.40× slower |
| left shift **NumPy wins** | 1,024 elements | 526.6 | 732.1 | 1.39× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,671.0 | 6,480.0 | 1.39× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,567.5 | 2,160.9 | 1.38× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 850.0 | 1,170.0 | 1.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 850.0 | 1,160.0 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,090.0 | 1.36× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 490.0 | 660.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| amax **NumPy wins** | 1,024 elements | 1,024.4 | 1,378.9 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,536.8 | 10,088.0 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,450.0 | 1.33× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 544.9 | 721.0 | 1.32× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 3,500.0 | 1.32× slower |
| divide **NumPy wins** | 1,024 elements | 513.9 | 674.0 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 12,050.0 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 515.0 | 673.7 | 1.31× slower |
| logical and **NumPy wins** | 1,024 elements | 1,041.1 | 1,356.0 | 1.30× slower |
| amin **NumPy wins** | 1,024 elements | 1,024.8 | 1,334.7 | 1.30× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,206.5 | 10,668.0 | 1.30× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,426.7 | 1,839.7 | 1.29× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,429.0 | 1,838.5 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,700.0 | 1.27× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,443.4 | 1,825.3 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 17,700.0 | 1.26× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,010.0 | 1,260.0 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,200.0 | 17,700.0 | 1.25× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 940.0 | 1,170.0 | 1.24× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 950.0 | 1,170.0 | 1.23× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,470.0 | 16,430.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 12,000.0 | 1.21× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,437.5 | 1,736.3 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 17,600.0 | 1.20× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,933.7 | 2,306.6 | 1.19× slower |
| round **NumPy wins** | 1,024 elements | 842.1 | 1,002.0 | 1.19× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,448.1 | 1,719.7 | 1.19× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,966.9 | 2,321.3 | 1.18× slower |
| logical not **NumPy wins** | 1,024 elements | 692.7 | 817.5 | 1.18× slower |
| signbit **NumPy wins** | 1,024 elements | 426.0 | 502.0 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,250.0 | 2,640.0 | 1.17× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,820.0 | 14,990.0 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,200.0 | 17,600.0 | 1.16× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 720.0 | 830.0 | 1.15× slower |
| around **NumPy wins** | 1,024 elements | 900.0 | 1,037.0 | 1.15× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,450.0 | 1.15× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 720.0 | 820.0 | 1.14× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 725.0 | 820.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,310.0 | 2,600.0 | 1.13× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,540.0 | 13,970.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 15,200.0 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 83.5 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 15,150.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 15,200.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 15,200.0 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 83.5 | 1.08× slower |
| sqrt **NumPy wins** | 1,024 elements | 653.6 | 703.7 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 81.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 495.1 | 526.3 | 1.06× slower |
| bitwise and **NumPy wins** | 1,024 elements | 495.1 | 526.1 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| bitwise or **NumPy wins** | 1,024 elements | 503.4 | 526.4 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 15,100.0 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,100.0 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 15,100.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.1 | 15,000.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,845.0 | 7,080.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,800.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,100.0 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,600.0 | 15,000.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,830.0 | 10,015.0 | 1.02× slower |
| operator.xor **NumPy wins** | 1,024 elements | 508.9 | 515.7 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,730.0 | 4,792.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,861.6 | 6,916.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.6 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,865.1 | 6,915.5 | 1.01× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 443.5 | 446.5 | 1.01× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 513.0 | 515.7 | 1.01× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 446.2 | 446.9 | 1.00× slower |
| bitwise not **NumPy wins** | 1,024 elements | 446.6 | 447.0 | 1.00× slower |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,500.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 110.0 | same speed |
| round.decimals | 1,024 elements | 2,121.5 | 2,120.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.3 | 51.2 | 1.00× faster |
| arcsinh | 1,024 elements | 6,738.5 | 6,723.5 | 1.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 518.5 | 516.3 | 1.00× faster |
| integer less | 1,024 elements, int64 | 458.9 | 456.9 | 1.00× faster |
| integer less equal | 1,024 elements, int64 | 457.4 | 455.4 | 1.00× faster |
| logical or | 1,024 elements | 1,039.5 | 1,034.5 | 1.00× faster |
| invert | 1,024 elements | 449.1 | 446.9 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 10,100.0 | 1.01× faster |
| around.decimals | 1,024 elements | 2,139.5 | 2,120.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 11,000.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,185.0 | 7,110.0 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 460.8 | 455.8 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 463.8 | 458.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 14,700.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,150.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 6,940.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 11,900.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,190.0 | 6,060.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 9,000.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,694.8 | 8,483.2 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| integer greater | 1,024 elements, int64 | 467.8 | 455.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.5 | 194.2 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 4,380.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 5,080.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| arccos | 1,024 elements | 4,292.7 | 4,166.5 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,390.0 | 11,050.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 4,400.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,510.0 | 5,340.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,590.0 | 4,430.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 4,040.0 | 1.04× faster |
| sinh | 1,024 elements | 4,949.0 | 4,770.5 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 5,200.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 5,200.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 4,380.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,950.0 | 1.04× faster |
| integer operator.negative | 1,024 elements, int64 | 459.0 | 439.4 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,440.0 | 4,245.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| log1p | 1,024 elements | 4,886.0 | 4,667.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,260.0 | 3,110.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,050.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| integer operator.invert | 1,024 elements, int64 | 462.0 | 439.2 | 1.05× faster |
| log | 1,024 elements | 3,184.0 | 3,025.0 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,800.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,258.5 | 4,043.0 | 1.05× faster |
| Array method: tolist | 3 elements | 104.2 | 98.5 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 472.3 | 444.9 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| arctan | 1,024 elements | 3,619.5 | 3,399.5 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 488.4 | 458.5 | 1.07× faster |
| sin out | 512 elements | 2,750.0 | 2,580.0 | 1.07× faster |
| sqrt out | 512 elements | 480.0 | 450.0 | 1.07× faster |
| log2 | 1,024 elements | 3,140.5 | 2,937.5 | 1.07× faster |
| integer abs | 1,024 elements, int64 | 444.6 | 415.6 | 1.07× faster |
| tan | 1,024 elements | 3,735.3 | 3,488.1 | 1.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,335.0 | 2,170.0 | 1.08× faster |
| integer operator.greater | 1,024 elements, int64 | 474.5 | 439.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.5 | 78.2 | 1.08× faster |
| integer operator.less | 1,024 elements, int64 | 475.3 | 439.7 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 475.0 | 439.0 | 1.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 474.9 | 438.8 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,800.0 | 1.08× faster |
| integer absolute | 1,024 elements, int64 | 452.5 | 416.6 | 1.09× faster |
| sin | 1,024 elements | 4,231.2 | 3,881.1 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 120.0 | 110.0 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 120.0 | 110.0 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 120.0 | 110.0 | 1.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,720.0 | 1,570.0 | 1.10× faster |
| expm1 | 1,024 elements | 3,029.5 | 2,764.5 | 1.10× faster |
| cos | 1,024 elements | 2,896.4 | 2,632.6 | 1.10× faster |
| exp | 1,024 elements | 2,319.5 | 2,101.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 4,800.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,944.5 | 45,822.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 214.8 | 191.8 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 4,650.0 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 503.2 | 439.4 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 2,400.0 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,351.5 | 49,953.0 | 1.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 4,600.0 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 650.0 | 1.15× faster |
| sign | 1,024 elements | 972.0 | 840.2 | 1.16× faster |
| integer operator.absolute | 1,024 elements, int64 | 466.5 | 401.6 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,565.5 | 9,938.6 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 350.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.5 | 138.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 130.0 | 110.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 130.0 | 110.0 | 1.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,640.0 | 2,230.0 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 176.5 | 147.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,315.0 | 2,750.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,550.0 | 3,765.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.5 | 100.5 | 1.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,150.0 | 2,605.0 | 1.21× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 1,155.0 | 1.21× faster |
| hypot | 1,024 elements | 3,057.2 | 2,518.6 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 4,100.0 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 370.0 | 300.0 | 1.23× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 300.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 4,200.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 4,200.0 | 1.24× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 290.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 475.0 | 380.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,215.0 | 20,140.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,245.0 | 20,150.0 | 1.25× faster |
| count nonzero | 1,024 elements | 587.0 | 467.5 | 1.26× faster |
| Output reuse: expm1 | 8 × 3, float64 | 340.0 | 270.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| Array method: transpose | 3 elements | 184.5 | 145.5 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 720.0 | 1.28× faster |
| Array method: ravel | 3 elements | 100.2 | 78.3 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 1,250.0 | 1.28× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 250.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 100.3 | 78.3 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,715.0 | 1,336.5 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,815.0 | 20,110.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,850.0 | 20,100.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 290.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,856.0 | 35,708.5 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 290.0 | 220.0 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,020.0 | 4,540.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,775.0 | 20,170.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,020.0 | 4,530.0 | 1.33× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,547.0 | 39,411.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: exp | 8 × 3, float64 | 320.0 | 240.0 | 1.33× faster |
| clip | 1,024 elements | 1,981.6 | 1,483.1 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,970.0 | 20,160.0 | 1.34× faster |
| Output reuse: log | 8 × 3, float64 | 335.0 | 250.0 | 1.34× faster |
| bincount | 1,024 elements | 1,558.0 | 1,161.5 | 1.34× faster |
| iterable | 1,024 elements | 108.0 | 80.5 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,020.0 | 20,130.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 151.2 | 112.4 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,250.0 | 5,375.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| iterable | 3 elements | 108.0 | 80.0 | 1.35× faster |
| fromiter | 1,024 elements | 14,094.0 | 10,439.5 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.0 | 20,130.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,410.0 | 1,040.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,379.3 | 1,011.5 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| float64 | scalar 1,024 | 108.0 | 78.5 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Output reuse: square | 8 × 3, float64 | 270.0 | 195.0 | 1.38× faster |
| float64 | scalar 3 | 109.5 | 79.0 | 1.39× faster |
| zeros | 1,024 elements | 246.8 | 177.8 | 1.39× faster |
| add | 3 elements | 267.7 | 192.5 | 1.39× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| pow | 3 elements | 293.8 | 209.8 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,450.0 | 9,600.0 | 1.40× faster |
| power | 3 elements | 293.6 | 209.4 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 9,300.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 9,300.0 | 1.41× faster |
| frombuffer.writable | 3 elements | 166.5 | 118.0 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 118.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,990.0 | 11,330.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 340.0 | 240.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 9,500.0 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,055.0 | 740.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 770.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,490.0 | 3,140.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,850.0 | 11,040.0 | 1.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,775.0 | 10,985.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| subtract | 3 elements | 270.2 | 187.6 | 1.44× faster |
| frombuffer | 3 elements | 171.5 | 119.0 | 1.44× faster |
| multiply | 3 elements | 268.4 | 186.2 | 1.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,800.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 9,200.0 | 1.46× faster |
| Output reuse: sin | 8 × 3, float64 | 335.0 | 230.0 | 1.46× faster |
| frombuffer | 1,024 elements | 170.5 | 117.0 | 1.46× faster |
| integer maximum | 1,024 elements, int64 | 538.2 | 368.8 | 1.46× faster |
| isneginf | 1,024 elements | 1,346.0 | 922.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 8,900.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 8,900.0 | 1.46× faster |
| integer minimum | 1,024 elements, int64 | 540.0 | 368.2 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,350.0 | 9,100.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,600.0 | 1.47× faster |
| mod | 1,024 elements | 7,523.7 | 5,116.8 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| remainder | 1,024 elements | 7,538.7 | 5,116.8 | 1.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,005.0 | 680.0 | 1.48× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| remainder | 3 elements | 294.8 | 199.1 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,550.0 | 1.48× faster |
| mod | 3 elements | 296.6 | 199.4 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| random.seed | seed value | 1,453.5 | 952.5 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 340.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 235.0 | 1.53× faster |
| interp | 1,024 elements | 4,823.0 | 3,147.5 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,460.0 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,400.0 | 1.54× faster |
| concatenate | 3 elements | 445.0 | 289.5 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,280.6 | 1,479.0 | 1.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 910.0 | 590.0 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 910.0 | 590.0 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,700.0 | 1.56× faster |
| zeros | 3 elements | 134.9 | 86.5 | 1.56× faster |
| nvarray | 1,024 elements | 247.8 | 158.8 | 1.56× faster |
| Array method: reshape | 3 elements | 150.5 | 96.4 | 1.56× faster |
| nvarray | 3 elements | 135.0 | 86.0 | 1.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,395.0 | 1,525.0 | 1.57× faster |
| ndim | 1,024 elements | 155.5 | 99.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: rint | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 8,300.0 | 1.59× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 660.0 | 1.59× faster |
| ndim | 3 elements | 157.5 | 99.0 | 1.59× faster |
| equal | 1,024 elements | 608.7 | 382.4 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,100.0 | 1.59× faster |
| floor divide | 3 elements | 298.2 | 187.0 | 1.59× faster |
| ceil | 1,024 elements | 440.5 | 276.1 | 1.60× faster |
| floor | 1,024 elements | 441.2 | 276.4 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 499.9 | 1.60× faster |
| interp.periodic | 1,024 elements | 25,819.5 | 16,126.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| not equal | 1,024 elements | 609.1 | 378.1 | 1.61× faster |
| less equal | 1,024 elements | 607.5 | 377.1 | 1.61× faster |
| empty | 3 elements | 135.0 | 83.8 | 1.61× faster |
| greater | 1,024 elements | 609.3 | 378.1 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,250.0 | 1.61× faster |
| greater equal | 1,024 elements | 609.1 | 377.6 | 1.61× faster |
| less | 1,024 elements | 608.3 | 376.8 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| divide | 3 elements | 261.8 | 161.6 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 585.0 | 360.0 | 1.62× faster |
| true divide | 3 elements | 262.9 | 161.6 | 1.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,935.0 | 1,180.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,897.3 | 2,369.6 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 7,700.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 7,700.0 | 1.65× faster |
| fromiter | 3 elements | 402.5 | 244.0 | 1.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,730.0 | 1,045.0 | 1.66× faster |
| 3D vector subtraction | pre-existing rows | 283.7 | 171.3 | 1.66× faster |
| trunc | 3 elements | 276.0 | 166.5 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 6,000.0 | 1.66× faster |
| 3D vector addition | pre-existing rows | 283.9 | 170.8 | 1.66× faster |
| abs | 1,024 elements | 439.3 | 264.2 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,150.0 | 7,900.0 | 1.66× faster |
| 2D vector addition | pre-existing rows | 282.2 | 169.4 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| negative | 1,024 elements | 438.3 | 262.2 | 1.67× faster |
| vecdot | 1,024 elements | 911.0 | 544.5 | 1.67× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.0 | 169.7 | 1.67× faster |
| absolute | 1,024 elements | 442.4 | 264.1 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| prod | 1,024 elements | 2,200.5 | 1,309.5 | 1.68× faster |
| Arguments: take clip | 8 × 3, float64 | 740.0 | 440.0 | 1.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.8 | 167.4 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,932.5 | 1,147.0 | 1.68× faster |
| square | 3 elements | 281.5 | 167.0 | 1.69× faster |
| 2D vector subtraction | pre-existing rows | 284.8 | 168.9 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| squeeze | 1 × 3 | 257.5 | 152.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,555.0 | 7,380.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,450.0 | 3,200.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,100.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 6,100.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 290.0 | 170.0 | 1.71× faster |
| copysign | 3 elements | 297.0 | 173.5 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.1 | 146.8 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 2,000.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| multiply | 1,024 elements | 507.6 | 293.8 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,655.0 | 17,150.0 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,420.0 | 820.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| array | 3 elements | 234.6 | 135.3 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| subtract | 1,024 elements | 510.4 | 294.1 | 1.74× faster |
| empty | 1,024 elements | 158.7 | 91.3 | 1.74× faster |
| add | 1,024 elements | 513.7 | 295.4 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 740.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 390.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,700.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 399.9 | 1.75× faster |
| flip | 1,024 elements | 350.5 | 200.0 | 1.75× faster |
| atleast 1d | 3 elements | 233.5 | 133.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,800.0 | 3,300.0 | 1.76× faster |
| flip | 3 elements | 350.5 | 199.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| fmax | 3 elements | 311.0 | 176.5 | 1.76× faster |
| fabs | 3 elements | 276.0 | 156.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| fmin | 3 elements | 307.0 | 173.5 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,350.0 | 17,140.0 | 1.77× faster |
| atleast 1d | 1,024 elements | 235.0 | 132.5 | 1.77× faster |
| var | 1,024 elements | 5,905.5 | 3,322.5 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,040.0 | 585.0 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,750.0 | 6,600.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,400.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,400.0 | 1.78× faster |
| diagonal | 32 × 32 | 474.5 | 266.0 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Array method: copy | 3 elements | 172.5 | 96.5 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,800.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,800.0 | 1.79× faster |
| sqrt out | 8 elements | 260.0 | 145.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,000.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 6,000.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: invert | 8 × 3, int64 | 270.0 | 150.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 499.9 | 1.80× faster |
| empty like | 3 elements | 227.0 | 126.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| size | 1,024 elements | 187.0 | 103.5 | 1.81× faster |
| Array method: flatten | 3 elements | 175.6 | 97.1 | 1.81× faster |
| size | 3 elements | 187.5 | 103.5 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,775.0 | 8,690.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.0 | 520.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| diagonal | 1 × 3 | 487.5 | 267.0 | 1.83× faster |
| var | 3 elements | 5,056.0 | 2,769.0 | 1.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: negative | 8 × 3, float64 | 275.0 | 150.0 | 1.83× faster |
| arange | 1,024 elements | 485.7 | 264.4 | 1.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,850.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 810.0 | 440.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 810.0 | 440.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| isposinf | 1,024 elements | 1,707.0 | 920.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| isscalar | 3 elements | 437.0 | 235.0 | 1.86× faster |
| ones | 1,024 elements | 775.3 | 416.8 | 1.86× faster |
| sinh | 3 elements | 283.0 | 152.0 | 1.86× faster |
| degrees | 3 elements | 241.3 | 129.5 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| rad2deg | 3 elements | 242.4 | 129.6 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 825.0 | 440.0 | 1.88× faster |
| integer floor divide | 3 elements, int64 | 268.7 | 143.2 | 1.88× faster |
| fmin.different | 3 elements | 274.0 | 146.0 | 1.88× faster |
| integer less equal | 3 elements, int64 | 264.2 | 140.6 | 1.88× faster |
| arcsinh | 3 elements | 296.0 | 157.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 825.0 | 1.89× faster |
| integer equal | 3 elements, int64 | 266.5 | 140.8 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,390.0 | 1.90× faster |
| integer greater equal | 3 elements, int64 | 267.0 | 140.8 | 1.90× faster |
| integer less | 3 elements, int64 | 267.9 | 141.2 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 499.9 | 1.90× faster |
| logical xor | 3 elements | 264.6 | 139.2 | 1.90× faster |
| integer greater | 3 elements, int64 | 267.5 | 140.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| deg2rad | 3 elements | 241.6 | 126.5 | 1.91× faster |
| square | 1,024 elements | 478.5 | 250.5 | 1.91× faster |
| arcsin | 3 elements | 285.0 | 149.0 | 1.91× faster |
| integer not equal | 3 elements, int64 | 272.7 | 142.4 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| expm1 | 3 elements | 280.0 | 146.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| bincount | 3 elements | 277.5 | 144.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| arctan | 3 elements | 284.5 | 147.5 | 1.93× faster |
| unique: return counts | 512 elements | 7,460.0 | 3,860.0 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| not equal | 3 elements | 273.7 | 141.5 | 1.93× faster |
| less | 3 elements | 272.5 | 140.8 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,305.0 | 17,205.0 | 1.94× faster |
| log1p | 3 elements | 291.5 | 150.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| radians | 3 elements | 242.6 | 125.1 | 1.94× faster |
| less equal | 3 elements | 273.9 | 141.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 350.0 | 180.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| left shift | 3 elements | 263.7 | 135.1 | 1.95× faster |
| greater equal | 3 elements | 275.2 | 140.9 | 1.95× faster |
| rint | 3 elements | 278.5 | 142.5 | 1.95× faster |
| integer pow | 3 elements, int64 | 270.1 | 138.2 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| exp | 3 elements | 279.0 | 142.0 | 1.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,670.0 | 17,115.0 | 1.97× faster |
| greater | 3 elements | 277.8 | 141.2 | 1.97× faster |
| integer power | 3 elements, int64 | 271.9 | 138.2 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 1,780.0 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,100.0 | 9,170.0 | 1.97× faster |
| integer add | 1,024 elements, int64 | 502.2 | 254.0 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 281.6 | 141.9 | 1.98× faster |
| full | 1,024 elements | 724.5 | 365.0 | 1.98× faster |
| logical or | 3 elements | 276.3 | 138.6 | 1.99× faster |
| isscalar | 1,024 elements | 446.5 | 223.5 | 2.00× faster |
| integer mod | 3 elements, int64 | 270.5 | 135.4 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| Array method: astype | 3 elements | 219.0 | 109.5 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| operator.divmod | 3 elements | 597.1 | 298.5 | 2.00× faster |
| 2D vector component-wise division | pre-existing rows | 278.7 | 139.3 | 2.00× faster |
| bitwise or | 3 elements | 269.1 | 134.4 | 2.00× faster |
| bitwise xor | 3 elements | 267.9 | 133.8 | 2.00× faster |
| bitwise and | 3 elements | 268.8 | 133.9 | 2.01× faster |
| right shift | 3 elements | 268.3 | 133.6 | 2.01× faster |
| integer remainder | 3 elements, int64 | 271.8 | 135.3 | 2.01× faster |
| Array method: copy | 1,024 elements | 365.0 | 181.6 | 2.01× faster |
| log10 | 3 elements | 286.0 | 142.0 | 2.01× faster |
| Output reuse: remainder | 8 × 3, float64 | 645.0 | 320.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 5,000.0 | 2.02× faster |
| isfinite | 3 elements | 281.5 | 139.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,189.5 | 1,574.2 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,920.0 | 1,440.0 | 2.03× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 1,700.0 | 2.03× faster |
| equal | 3 elements | 288.7 | 142.1 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| arctan2 | 3 elements | 287.1 | 141.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,800.0 | 2.04× faster |
| integer subtract | 1,024 elements, int64 | 514.1 | 251.4 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 630.0 | 2.05× faster |
| signbit | 3 elements | 277.5 | 135.5 | 2.05× faster |
| where | 1,024 elements | 1,143.9 | 558.3 | 2.05× faster |
| integer pow | 1,024 elements, int64 | 1,332.0 | 650.1 | 2.05× faster |
| integer add | 3 elements, int64 | 275.2 | 134.2 | 2.05× faster |
| Array method: flatten | 1,024 elements | 371.9 | 181.3 | 2.05× faster |
| integer power | 1,024 elements, int64 | 1,333.7 | 649.8 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,305.0 | 4,530.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 900.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 5,000.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 165.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| repeat | 1,024 elements | 1,696.0 | 822.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 7,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| unique | 1,024 elements | 13,368.0 | 6,466.0 | 2.07× faster |
| integer divmod | 3 elements, int64 | 585.9 | 282.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| round.decimals | 3 elements | 1,535.5 | 741.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 272.1 | 131.3 | 2.07× faster |
| log2 | 3 elements | 284.0 | 137.0 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,918.5 | 925.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| log | 3 elements | 281.5 | 135.5 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 3,950.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,922.0 | 923.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 7,600.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,620.0 | 2.09× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 320.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,400.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 7,600.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 7,400.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| array split | 1,024 elements | 4,008.0 | 1,897.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 7,350.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 7,500.0 | 2.12× faster |
| concatenate | 1,024 elements | 987.0 | 465.5 | 2.12× faster |
| squeeze | 1 × 16 × 64 | 254.5 | 120.0 | 2.12× faster |
| full like | 1,024 elements | 851.0 | 401.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,190.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 280.5 | 131.6 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| integer operator.power | 1,024 elements, int64 | 1,354.6 | 634.2 | 2.14× faster |
| floor | 3 elements | 250.2 | 117.1 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 7,300.0 | 2.14× faster |
| copy | 1,024 elements | 526.5 | 245.5 | 2.14× faster |
| ceil | 3 elements | 246.5 | 114.9 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,650.0 | 1,700.0 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 940.0 | 2.15× faster |
| atleast 2d | 1,024 elements | 410.5 | 191.0 | 2.15× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| copy | 3 elements | 344.5 | 159.5 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| atleast 2d | 3 elements | 413.5 | 190.5 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 521.0 | 239.5 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| normalize | 1,024 elements | 1,970.6 | 904.2 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,360.0 | 1,080.0 | 2.19× faster |
| integer multiply | 1,024 elements, int64 | 808.2 | 369.7 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| shape | 1,024 elements | 175.0 | 80.0 | 2.19× faster |
| arange | 3 elements | 288.0 | 131.6 | 2.19× faster |
| isinf | 3 elements | 288.0 | 131.5 | 2.19× faster |
| hypot | 3 elements | 270.3 | 123.4 | 2.19× faster |
| around.decimals | 3 elements | 1,567.0 | 714.5 | 2.19× faster |
| logical and | 3 elements | 278.1 | 126.7 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 4,240.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| isnan | 3 elements | 290.5 | 132.0 | 2.20× faster |
| integer operator.subtract | 1,024 elements, int64 | 522.7 | 237.3 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 530.0 | 2.21× faster |
| shape | 3 elements | 175.5 | 79.5 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| split | 1,024 elements | 4,409.5 | 1,974.0 | 2.23× faster |
| operator.floordiv | 3 elements | 287.1 | 128.4 | 2.24× faster |
| result type | 1,024 elements | 152.0 | 67.6 | 2.25× faster |
| operator.xor | 3 elements | 281.3 | 125.1 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 399.9 | 2.25× faster |
| result type | 3 elements | 152.0 | 67.5 | 2.25× faster |
| operator.left shift | 3 elements | 280.4 | 124.4 | 2.25× faster |
| Output reuse: round | 8 × 3, float64 | 655.0 | 290.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| linalg.norm | 1,024 elements | 1,255.7 | 554.8 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,700.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 284.2 | 125.3 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 296.0 | 129.0 | 2.29× faster |
| maximum | 3 elements | 271.9 | 118.4 | 2.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| operator.right shift | 3 elements | 281.5 | 122.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 284.1 | 123.2 | 2.31× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.7 | 122.9 | 2.31× faster |
| integer operator.bitwise or | 3 elements, int64 | 283.9 | 122.8 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.greater | 3 elements, int64 | 285.2 | 123.3 | 2.31× faster |
| array split | 3 elements | 3,427.5 | 1,481.5 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 284.6 | 122.9 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| sin | 3 elements | 252.4 | 108.9 | 2.32× faster |
| tan | 3 elements | 249.8 | 107.7 | 2.32× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 435.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 1,700.0 | 2.32× faster |
| minimum | 3 elements | 273.0 | 117.3 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 287.2 | 123.4 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 287.3 | 123.4 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 287.3 | 123.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| arccos | 3 elements | 251.0 | 107.2 | 2.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 826.1 | 352.4 | 2.34× faster |
| Arguments: interp period | 512 elements | 11,075.0 | 4,720.0 | 2.35× faster |
| positive | 3 elements | 246.0 | 104.5 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 810.0 | 2.36× faster |
| integer abs | 3 elements, int64 | 244.8 | 103.5 | 2.37× faster |
| transpose | 1 × 3 | 285.5 | 120.5 | 2.37× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| invert | 3 elements | 244.0 | 102.9 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 285.3 | 120.0 | 2.38× faster |
| cos | 3 elements | 247.3 | 104.0 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| integer positive | 3 elements, int64 | 247.9 | 103.9 | 2.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,360.0 | 570.0 | 2.39× faster |
| logical not | 3 elements | 248.7 | 104.1 | 2.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| transpose | 16 × 64 | 289.0 | 120.5 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 250.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 250.0 | 2.40× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,690.0 | 2.40× faster |
| bitwise not | 3 elements | 245.3 | 102.1 | 2.40× faster |
| Array method: all | 1,024 elements | 1,157.1 | 481.4 | 2.40× faster |
| integer negative | 3 elements, int64 | 248.4 | 103.3 | 2.40× faster |
| indices | 32 × 32 | 2,409.0 | 1,001.0 | 2.41× faster |
| bitwise invert | 3 elements | 245.9 | 102.1 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,750.0 | 2,800.0 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 1,330.0 | 2.43× faster |
| sign | 3 elements | 253.8 | 104.1 | 2.44× faster |
| split | 3 elements | 3,872.0 | 1,587.0 | 2.44× faster |
| count nonzero | 3 elements | 229.5 | 94.0 | 2.44× faster |
| integer absolute | 3 elements, int64 | 256.2 | 104.9 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 7,000.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,550.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,200.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| integer positive | 1,024 elements, int64 | 460.2 | 187.3 | 2.46× faster |
| integer maximum | 3 elements, int64 | 266.8 | 108.2 | 2.47× faster |
| integer operator.add | 3 elements, int64 | 287.2 | 116.4 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| unravel index | 3 elements | 536.0 | 217.0 | 2.47× faster |
| integer minimum | 3 elements, int64 | 265.1 | 107.2 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,300.0 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 247.7 | 99.3 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| absolute | 3 elements | 248.6 | 99.2 | 2.51× faster |
| abs | 3 elements | 248.8 | 99.2 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| integer operator.multiply | 3 elements, int64 | 287.4 | 113.9 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,510.0 | 2,970.0 | 2.53× faster |
| array equal | 1,024 elements | 1,410.5 | 556.0 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 249.7 | 98.4 | 2.54× faster |
| linspace: dtype=bool | 512 samples | 3,940.0 | 1,550.0 | 2.54× faster |
| take | 1,024 elements | 2,460.0 | 966.5 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| array equiv | 1,024 elements | 1,608.0 | 630.0 | 2.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 615.0 | 2.55× faster |
| integer operator.positive | 1,024 elements, int64 | 456.5 | 178.4 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 294.1 | 114.9 | 2.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,500.0 | 2.57× faster |
| fliplr | 1,024 elements | 273.5 | 106.5 | 2.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| fliplr | 3 elements | 275.5 | 107.0 | 2.57× faster |
| sqrt | 3 elements | 239.6 | 92.9 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 344.5 | 133.0 | 2.59× faster |
| isclose | 1,024 elements | 11,171.0 | 4,312.0 | 2.59× faster |
| bool | scalar 1,024 | 199.5 | 77.0 | 2.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| bool | scalar 3 | 200.5 | 77.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,300.0 | 1,650.0 | 2.61× faster |
| column stack | 1,024 elements | 2,392.5 | 916.5 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.1 | 2,600.0 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 620.0 | 2.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,604.0 | 7,351.5 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| nonzero | 3 elements | 412.5 | 154.5 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 700.0 | 2.67× faster |
| Array method: min | 3 elements | 410.1 | 153.1 | 2.68× faster |
| negative | 3 elements | 251.9 | 94.0 | 2.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,170.0 | 4,535.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,945.0 | 7,427.4 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 145.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| frombuffer.offset | 3 elements | 363.5 | 133.5 | 2.72× faster |
| Array method: max | 3 elements | 414.7 | 152.3 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| integer operator.positive | 3 elements, int64 | 260.5 | 95.3 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 258.5 | 94.2 | 2.74× faster |
| ones like | 1,024 elements | 1,230.5 | 447.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 770.0 | 280.0 | 2.75× faster |
| integer divide | 1,024 elements, int64 | 1,764.3 | 640.2 | 2.76× faster |
| integer operator.invert | 3 elements, int64 | 260.8 | 94.6 | 2.76× faster |
| divmod | 3 elements | 622.7 | 225.6 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 260.5 | 94.2 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.negative | 3 elements, int64 | 267.4 | 96.4 | 2.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| integer operator.absolute | 3 elements, int64 | 261.7 | 93.2 | 2.81× faster |
| reshape | 1,024 elements | 472.0 | 168.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 450.0 | 160.0 | 2.81× faster |
| integer true divide | 1,024 elements, int64 | 1,767.6 | 628.1 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,560.0 | 4,775.0 | 2.84× faster |
| unravel index | 1,024 elements | 1,979.0 | 696.0 | 2.84× faster |
| matmul | 1,024 elements | 930.3 | 326.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 335.0 | 2.87× faster |
| Arguments: index range | 8 × 3, float64 | 1,290.0 | 450.0 | 2.87× faster |
| diag | 32 elements | 1,008.0 | 351.0 | 2.87× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,610.0 | 560.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.0 | 90.0 | 2.88× faster |
| Array method: prod | 3 elements | 467.0 | 162.0 | 2.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,300.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 280.0 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,420.0 | 4,630.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,350.0 | 1,500.0 | 2.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,776.0 | 610.8 | 2.91× faster |
| array equiv | 3 elements | 1,141.5 | 392.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: clip | 8 × 3, float64 | 1,310.0 | 450.0 | 2.91× faster |
| allclose | 1,024 elements | 12,295.5 | 4,221.5 | 2.91× faster |
| where(condition): 2d | 512 × 2 | 4,515.0 | 1,550.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| squared distance | 1,024 elements | 1,407.8 | 481.9 | 2.92× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 1,030.0 | 2.94× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 550.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 618.6 | 208.6 | 2.97× faster |
| array equal | 3 elements | 949.5 | 319.5 | 2.97× faster |
| outer | 1,024 elements | 7,206.0 | 2,418.5 | 2.98× faster |
| 3D vector negation | pre-existing rows | 264.9 | 88.6 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 780.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,559.5 | 3,853.0 | 3.00× faster |
| 2D vector negation | pre-existing rows | 264.0 | 87.8 | 3.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 800.0 | 3.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,530.0 | 4,490.0 | 3.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,510.0 | 4,480.0 | 3.02× faster |
| random.rand | 3 elements | 415.5 | 137.5 | 3.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,610.0 | 4,500.0 | 3.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 563.0 | 185.5 | 3.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,090.0 | 1,345.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 557.1 | 182.4 | 3.05× faster |
| diag | 3 elements | 779.5 | 254.0 | 3.07× faster |
| Array method: astype | 1,024 elements | 653.5 | 212.9 | 3.07× faster |
| sort | 3 elements, non-monotonic | 614.5 | 200.0 | 3.07× faster |
| intp | scalar 1,024 | 230.5 | 75.0 | 3.07× faster |
| eye | 32 × 32 | 1,070.5 | 348.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 3 | 231.0 | 75.0 | 3.08× faster |
| int64 | scalar 1,024 | 229.5 | 74.5 | 3.08× faster |
| column stack | 3 elements | 1,310.0 | 425.0 | 3.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 566.7 | 183.6 | 3.09× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 515.0 | 3.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 561.8 | 181.8 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 3 | 230.5 | 74.5 | 3.09× faster |
| Array method: any | 3 elements | 780.5 | 252.0 | 3.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 620.0 | 3.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 458.3 | 147.6 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,505.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D vector addition | indexed row, tuple as left operand | 565.7 | 180.7 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 750.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 210.0 | 3.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 578.2 | 183.9 | 3.14× faster |
| reshape | 3 elements | 483.0 | 153.5 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 589.8 | 187.2 | 3.15× faster |
| eye | 2 × 2 | 772.5 | 245.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,180.0 | 3.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 620.0 | 3.16× faster |
| matmul | 3 elements | 499.0 | 157.7 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 556.3 | 175.1 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 715.0 | 225.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 587.6 | 184.5 | 3.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 583.8 | 183.2 | 3.19× faster |
| Output reuse: std | 512 × 3, float64 | 14,375.0 | 4,500.0 | 3.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 590.8 | 184.8 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| operator.matmul | 1,024 elements | 923.5 | 288.5 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 569.6 | 177.2 | 3.21× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,380.0 | 3.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 603.7 | 186.7 | 3.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 574.1 | 177.4 | 3.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| vstack | 1,024 elements | 2,013.5 | 621.5 | 3.24× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 500.0 | 3.24× faster |
| diff | 1,024 elements | 1,587.0 | 489.5 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 594.2 | 182.7 | 3.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,440.0 | 750.0 | 3.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 584.1 | 179.3 | 3.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,095.0 | 4,320.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: std correction | 512 × 3, float64 | 14,150.0 | 4,320.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| vstack | 3 elements | 1,385.0 | 422.5 | 3.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,215.0 | 4,330.0 | 3.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 585.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 700.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 395.0 | 118.5 | 3.33× faster |
| linalg.det | 32 × 32 | 6,520.1 | 1,953.3 | 3.34× faster |
| Arguments: unique equal nan | 512 elements | 7,950.0 | 2,380.0 | 3.34× faster |
| determinant | 32 × 32 | 6,532.4 | 1,947.7 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,304.6 | 1,276.8 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 525.0 | 3.39× faster |
| 2D vector subtraction | existing row, tuple as right operand | 465.8 | 137.3 | 3.39× faster |
| broadcast arrays | 1,024 elements | 857.5 | 251.5 | 3.41× faster |
| trace | 32 × 32 | 775.0 | 227.0 | 3.41× faster |
| broadcast arrays | 3 elements | 857.5 | 251.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,710.0 | 500.0 | 3.42× faster |
| integer divide | 3 elements, int64 | 581.6 | 169.7 | 3.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 465.4 | 135.6 | 3.43× faster |
| 2D vector subtraction | existing row, tuple as left operand | 468.7 | 136.5 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,340.0 | 390.0 | 3.44× faster |
| 2D vector addition | existing row, tuple as right operand | 472.2 | 137.3 | 3.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,350.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,000.0 | 3.45× faster |
| integer true divide | 3 elements, int64 | 585.3 | 169.5 | 3.45× faster |
| 2D vector addition | existing row, tuple as left operand | 469.0 | 135.8 | 3.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 470.1 | 135.6 | 3.47× faster |
| Output reuse: stack | 8 × 3, float64 | 1,630.0 | 470.0 | 3.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 484.0 | 139.3 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| diff | 3 elements | 1,336.5 | 384.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,360.0 | 1,530.0 | 3.50× faster |
| empty like | 1,024 elements | 431.5 | 123.0 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 463.9 | 131.7 | 3.52× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 170.0 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,150.0 | 2,025.0 | 3.53× faster |
| nonzero | 1,024 elements | 2,989.0 | 846.0 | 3.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 484.9 | 137.2 | 3.53× faster |
| inner | 1,024 elements | 978.0 | 276.5 | 3.54× faster |
| 3D vector addition | existing row, tuple as right operand | 492.5 | 138.7 | 3.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.8 | 137.3 | 3.55× faster |
| positive | 1,024 elements | 665.8 | 187.4 | 3.55× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,015.0 | 1,130.0 | 3.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| dot | 1,024 elements | 855.4 | 240.2 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,080.0 | 3.56× faster |
| stack | 1,024 elements | 1,920.9 | 538.5 | 3.57× faster |
| moveaxis | 1 × 3 | 1,687.5 | 472.5 | 3.57× faster |
| 3D vector addition | existing row, tuple as left operand | 490.9 | 137.3 | 3.58× faster |
| 3D vector subtraction | existing row, tuple as left operand | 496.0 | 138.3 | 3.59× faster |
| trace | 1 × 3 | 777.0 | 216.5 | 3.59× faster |
| rollaxis | 16 × 64 | 533.5 | 148.5 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 480.7 | 133.4 | 3.60× faster |
| distance | 1,024 elements | 1,859.6 | 515.2 | 3.61× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,180.0 | 3.61× faster |
| rollaxis | 1 × 3 | 531.0 | 147.0 | 3.61× faster |
| moveaxis | 16 × 64 | 1,719.0 | 475.5 | 3.62× faster |
| ravel multi index | 3 elements | 667.0 | 184.5 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| all | 1,024 elements | 1,588.5 | 437.9 | 3.63× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 465.9 | 127.6 | 3.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 310.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,490.0 | 945.0 | 3.69× faster |
| take | 3 elements | 645.0 | 174.5 | 3.70× faster |
| identity | 32 × 32 | 1,387.0 | 373.5 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 499.7 | 134.5 | 3.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,530.0 | 680.0 | 3.72× faster |
| flatnonzero | 1,024 elements | 3,375.0 | 905.5 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 486.6 | 129.6 | 3.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,900.0 | 3.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 500.0 | 3.76× faster |
| cross | 1,024 × 3 | 16,601.0 | 4,408.6 | 3.77× faster |
| flatnonzero | 3 elements | 810.0 | 213.5 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,470.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 1,230.0 | 3.84× faster |
| squared length | 1,024 elements | 886.4 | 230.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 230.0 | 3.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,850.0 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 220.0 | 3.91× faster |
| rad2deg | 1,024 elements | 1,234.6 | 313.4 | 3.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,625.0 | 1,680.0 | 3.94× faster |
| vecdot | 3 elements | 489.0 | 124.0 | 3.94× faster |
| degrees | 1,024 elements | 1,236.5 | 313.3 | 3.95× faster |
| nansum | 1,024 elements, finite/NaN | 4,537.0 | 1,146.5 | 3.96× faster |
| meshgrid | two 32-element vectors | 7,249.0 | 1,827.0 | 3.97× faster |
| Array protocol: repr | 1,024 int64 elements | 15,934.0 | 3,999.1 | 3.98× faster |
| stack | 3 elements | 1,374.4 | 343.7 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 390.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 150.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,420.0 | 1,355.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 399.9 | 4.00× faster |
| broadcast to | 1,024 elements | 1,534.0 | 383.0 | 4.01× faster |
| unique: return index | 512 elements | 13,250.0 | 3,295.0 | 4.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 470.0 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,485.0 | 1,350.0 | 4.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,650.0 | 650.0 | 4.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 750.0 | 4.09× faster |
| identity | 2 × 2 | 1,106.0 | 270.0 | 4.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 550.0 | 4.11× faster |
| where | 3 elements | 524.8 | 127.5 | 4.12× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 220.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,160.0 | 280.0 | 4.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 530.0 | 4.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 1,140.0 | 4.18× faster |
| operator.matmul | 3 elements | 503.0 | 120.0 | 4.19× faster |
| interp.unordered | 3 elements | 675.0 | 161.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| full like | 3 elements | 703.5 | 167.5 | 4.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 440.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| broadcast to | 3 elements | 1,543.0 | 365.5 | 4.22× faster |
| searchsorted | 3 elements | 621.0 | 147.0 | 4.22× faster |
| integer operator.true divide | 3 elements, int64 | 594.7 | 140.1 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,303.0 | 1,008.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| broadcast shapes | 1,024 elements | 868.5 | 202.5 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 430.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 390.0 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 515.0 | 4.31× faster |
| broadcast shapes | 3 elements | 880.5 | 204.0 | 4.32× faster |
| full | 3 elements | 550.5 | 127.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 1,024 elements | 1,513.9 | 341.5 | 4.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 640.0 | 4.45× faster |
| interp | 3 elements | 682.0 | 153.0 | 4.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,460.0 | 775.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,245.0 | 6,955.0 | 4.49× faster |
| std | 1,024 elements | 6,331.0 | 1,408.0 | 4.50× faster |
| Array method: mean | 1,024 elements | 1,649.0 | 366.5 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 899.9 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| Array method: all | 3 elements | 677.0 | 150.3 | 4.50× faster |
| Array method: sum | 3 elements | 408.7 | 90.4 | 4.52× faster |
| repeat | 3 elements | 637.5 | 141.0 | 4.52× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,645.0 | 6,940.0 | 4.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,280.0 | 500.0 | 4.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,480.0 | 760.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 499.9 | 4.60× faster |
| ix  | 3 elements | 1,513.3 | 327.6 | 4.62× faster |
| hstack | 1,024 elements | 1,515.2 | 327.9 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| expand dims | 1,024 elements | 1,068.0 | 230.5 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,940.0 | 6,020.0 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| expand dims | 3 elements | 1,079.0 | 231.0 | 4.67× faster |
| argmin | 3 elements | 677.0 | 144.5 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,712.0 | 780.0 | 4.76× faster |
| interp.unordered | 1,024 elements | 50,787.0 | 10,658.5 | 4.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 710.0 | 4.79× faster |
| argmax | 3 elements | 682.0 | 142.0 | 4.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,255.7 | 261.0 | 4.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,970.0 | 2,060.0 | 4.84× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,550.0 | 320.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,985.0 | 2,060.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| fabs | 1,024 elements | 1,566.0 | 322.0 | 4.86× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 620.0 | 4.92× faster |
| 2D vector cross product | pre-existing rows | 348.3 | 70.7 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| around | 3 elements | 680.5 | 135.5 | 5.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 195.0 | 5.08× faster |
| argsort | 3 elements, non-monotonic | 790.0 | 155.0 | 5.10× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,255.0 | 5,935.0 | 5.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 200.0 | 5.10× faster |
| inner | 3 elements | 544.0 | 106.5 | 5.11× faster |
| Array method: any | 1,024 elements | 1,260.5 | 246.5 | 5.11× faster |
| sum | 1,024 elements | 1,140.9 | 221.5 | 5.15× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,375.0 | 460.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,305.0 | 250.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 180.0 | 5.22× faster |
| meshgrid | two 3-element vectors | 6,679.0 | 1,278.5 | 5.22× faster |
| Output reuse: amax | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 180.0 | 5.28× faster |
| array | 1,024 elements | 20,996.0 | 3,962.9 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 599.9 | 5.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,935.0 | 5,220.0 | 5.35× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,020.0 | 5,210.0 | 5.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 560.0 | 5.38× faster |
| zeros like | 1,024 elements | 911.4 | 169.1 | 5.39× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 310.0 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 820.0 | 150.0 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 150.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,140.0 | 4,690.0 | 5.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,335.0 | 4,680.0 | 5.63× faster |
| argwhere | 1,024 elements | 4,015.9 | 712.3 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 140.0 | 5.71× faster |
| Array method: mean | 3 elements | 1,417.5 | 247.5 | 5.73× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,345.0 | 4,930.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,355.0 | 4,910.0 | 5.77× faster |
| deg2rad | 1,024 elements | 1,229.9 | 212.3 | 5.79× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 150.0 | 5.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,015.0 | 175.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| radians | 1,024 elements | 1,235.2 | 212.3 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 200.0 | 5.85× faster |
| 3D vector dot product | pre-existing rows | 423.2 | 72.1 | 5.87× faster |
| round | 3 elements | 627.3 | 106.3 | 5.90× faster |
| dot | 3 elements | 426.1 | 72.0 | 5.92× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,130.0 | 190.0 | 5.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 580.0 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,220.0 | 205.0 | 5.95× faster |
| 2D vector dot product | pre-existing rows | 423.7 | 70.7 | 5.99× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 450.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 150.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,530.0 | 920.0 | 6.01× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,735.0 | 4,405.0 | 6.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,975.0 | 4,405.0 | 6.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,530.0 | 3,460.0 | 6.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,560.0 | 250.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 175.0 | 6.29× faster |
| Arguments: unique options | 512 elements | 20,880.0 | 3,320.0 | 6.29× faster |
| Arguments: interp period | 8 elements | 6,110.0 | 970.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| ones like | 3 elements | 840.5 | 131.5 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,660.0 | 415.0 | 6.41× faster |
| unique: return index | 8 elements | 2,905.0 | 450.0 | 6.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,660.0 | 410.0 | 6.49× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,820.0 | 280.0 | 6.50× faster |
| ones | 3 elements | 587.4 | 90.0 | 6.53× faster |
| cumsum | 3 elements | 897.5 | 137.5 | 6.53× faster |
| random.uniform | 3 elements | 1,162.0 | 177.5 | 6.55× faster |
| Output reuse: all | 8 × 3, float64 | 1,245.0 | 190.0 | 6.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,245.0 | 190.0 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| diagflat | 32 elements | 2,725.0 | 408.0 | 6.68× faster |
| outer | 3 elements | 1,222.0 | 181.0 | 6.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,857.0 | 1,997.5 | 6.94× faster |
| tile | 1,024 elements | 2,219.5 | 319.5 | 6.95× faster |
| prod | 3 elements | 929.0 | 133.5 | 6.96× faster |
| linspace: dtype=int64 | 8 samples | 3,420.0 | 490.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| mean | 1,024 elements | 1,907.5 | 272.0 | 7.01× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 160.0 | 7.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,280.0 | 180.0 | 7.11× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| isneginf | 3 elements | 896.0 | 125.5 | 7.14× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,700.0 | 7.18× faster |
| any | 3 elements | 1,220.5 | 169.5 | 7.20× faster |
| hstack | 3 elements | 1,016.6 | 140.5 | 7.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,090.0 | 150.0 | 7.27× faster |
| 3D vector squared length | pre-existing rows | 452.8 | 62.2 | 7.28× faster |
| squared length | 3 elements | 457.4 | 62.2 | 7.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,720.0 | 25,360.0 | 7.36× faster |
| clip | 3 elements | 1,235.9 | 167.3 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,840.0 | 1,720.0 | 7.47× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,540.0 | 1,670.0 | 7.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,600.0 | 7.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,600.0 | 1,660.0 | 7.59× faster |
| zeros like | 3 elements | 743.3 | 96.8 | 7.68× faster |
| ptp | 3 elements | 1,491.5 | 192.5 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D vector squared length | pre-existing rows | 472.6 | 60.8 | 7.77× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,020.0 | 130.0 | 7.85× faster |
| diagflat | 3 elements | 2,431.0 | 309.0 | 7.87× faster |
| interp.periodic | 3 elements | 6,409.5 | 814.0 | 7.87× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,130.0 | 270.0 | 7.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 160.0 | 7.94× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,365.0 | 170.0 | 8.03× faster |
| linspace: dtype=float64 | 8 samples | 2,995.0 | 370.0 | 8.09× faster |
| cumprod | 3 elements | 841.8 | 103.9 | 8.10× faster |
| amin | 3 elements | 885.4 | 108.7 | 8.15× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 220.0 | 8.18× faster |
| amax | 3 elements | 890.7 | 108.1 | 8.24× faster |
| indices | 2 × 2 | 1,647.0 | 197.5 | 8.34× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 210.0 | 8.57× faster |
| linspace: dtype=bool | 8 samples | 3,190.0 | 370.0 | 8.62× faster |
| Output reuse: any | 512 × 3, float64 | 4,350.0 | 490.0 | 8.88× faster |
| sum | 3 elements | 908.7 | 101.7 | 8.94× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 310.0 | 8.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| isposinf | 3 elements | 1,131.5 | 125.0 | 9.05× faster |
| roll | 1,024 elements | 4,008.0 | 434.5 | 9.22× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 280.0 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,380.0 | 250.0 | 9.52× faster |
| linspace | 1,024 elements | 3,369.2 | 352.9 | 9.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,405.0 | 250.0 | 9.62× faster |
| Output reuse: all | 512 × 3, float64 | 4,650.0 | 480.0 | 9.69× faster |
| squared distance | 3 elements | 730.8 | 75.3 | 9.71× faster |
| 3D vector squared distance | pre-existing rows | 726.5 | 74.8 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| any | 1,024 elements | 1,660.0 | 169.0 | 9.82× faster |
| 3D vector distance | pre-existing rows | 1,160.4 | 117.6 | 9.87× faster |
| distance | 3 elements | 1,164.5 | 116.7 | 9.98× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 180.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,153.4 | 115.2 | 10.01× faster |
| nansum | 3 elements, finite/NaN | 2,344.5 | 234.0 | 10.02× faster |
| 2D vector squared distance | pre-existing rows | 729.3 | 72.1 | 10.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,230.0 | 800.0 | 10.29× faster |
| linalg.norm | 3 elements | 823.0 | 79.8 | 10.31× faster |
| determinant | 3 × 3 | 1,468.9 | 142.4 | 10.32× faster |
| all | 3 elements | 1,103.3 | 106.7 | 10.34× faster |
| 3D vector length (norm) | pre-existing rows | 826.1 | 79.8 | 10.35× faster |
| random.randint | 3 elements | 2,459.0 | 235.5 | 10.44× faster |
| linalg.det | 3 × 3 | 1,493.0 | 142.8 | 10.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 700.0 | 10.50× faster |
| 2D vector length (norm) | pre-existing rows | 828.5 | 78.1 | 10.61× faster |
| mean | 3 elements | 1,689.0 | 155.0 | 10.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 200.0 | 11.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,685.0 | 140.0 | 12.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 600.0 | 12.08× faster |
| tile | 3 elements | 1,754.0 | 143.0 | 12.27× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 430.0 | 12.86× faster |
| unique: return counts | 8 elements | 5,050.0 | 390.0 | 12.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,590.0 | 200.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| argwhere | 3 elements | 1,408.6 | 105.8 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,810.0 | 660.0 | 13.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 205.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.1 | 500.0 | 13.60× faster |
| nanmax | 3 elements, finite/NaN | 1,711.0 | 124.5 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,080.0 | 150.0 | 13.87× faster |
| Output reuse: std | 8 × 3, float64 | 5,835.0 | 420.0 | 13.89× faster |
| roll | 3 elements | 3,759.5 | 265.5 | 14.16× faster |
| normalize | 3 elements | 1,290.2 | 90.8 | 14.21× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 400.0 | 14.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,725.0 | 530.0 | 14.58× faster |
| unique: axis=0, return counts | 512 × 2 | 136,455.0 | 9,290.0 | 14.69× faster |
| nanmin | 3 elements, finite/NaN | 1,780.0 | 121.0 | 14.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 3D vector normalization | pre-existing rows | 1,345.2 | 90.9 | 14.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D vector normalization | pre-existing rows | 1,337.0 | 88.6 | 15.09× faster |
| linspace | 3 elements | 2,699.2 | 175.3 | 15.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: unique options | 8 elements | 8,705.0 | 550.0 | 15.83× faster |
| Arguments: unique equal nan | 8 elements | 4,910.0 | 310.0 | 15.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,500.0 | 400.0 | 16.25× faster |
| unique: axis=0, return index | 512 × 2 | 145,555.0 | 8,850.0 | 16.45× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,120.0 | 9,290.0 | 16.48× faster |
| Array protocol: contains | 3 int64 elements | 1,006.9 | 60.5 | 16.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,765.0 | 330.0 | 17.47× faster |
| Arguments: var correction | 8 × 3, float64 | 5,635.0 | 310.0 | 18.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,580.0 | 300.0 | 18.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,925.0 | 310.0 | 19.11× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,090.0 | 305.0 | 19.97× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,945.0 | 290.0 | 20.50× faster |
| unique | 3 elements | 4,000.0 | 190.5 | 21.00× faster |
| std | 3 elements | 5,423.5 | 209.5 | 25.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,700.0 | 670.0 | 26.42× faster |
| isclose | 3 elements | 8,541.0 | 279.0 | 30.61× faster |
| unique: axis=0, return index | 8 × 2 | 14,610.0 | 420.0 | 34.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,095.0 | 550.0 | 36.54× faster |
| unique: axis=0, return counts | 8 × 2 | 16,520.0 | 410.0 | 40.29× faster |
| allclose | 3 elements | 9,546.5 | 182.5 | 52.31× faster |
| 3D vector cross product | pre-existing rows | 10,006.0 | 96.8 | 103.37× faster |
| cross | 3 elements | 10,058.0 | 96.4 | 104.34× faster |
| Array protocol: repr | 3 int64 elements | 11,314.5 | 86.3 | 131.11× faster |
| coplanar | 4 points | 12,826.5 | 67.0 | 191.44× faster |
| coplanar | 1,024 points | 806,668.5 | 989.0 | 815.64× faster |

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
