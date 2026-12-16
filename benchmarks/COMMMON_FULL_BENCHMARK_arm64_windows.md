# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 20:31 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1845/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.72× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,187.0 | 4,032.0 | 3.40× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 450.0 | 1,510.0 | 3.36× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 1,485.0 | 3.30× slower |
| minimum **NumPy wins** | 1,024 elements | 489.7 | 1,494.4 | 3.05× slower |
| maximum **NumPy wins** | 1,024 elements | 494.3 | 1,497.0 | 3.03× slower |
| argmax **NumPy wins** | 1,024 elements | 1,200.5 | 3,430.5 | 2.86× slower |
| fmax **NumPy wins** | 1,024 elements | 540.0 | 1,371.0 | 2.54× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,990.0 | 2.46× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,985.0 | 2.45× slower |
| rint **NumPy wins** | 1,024 elements | 433.0 | 1,044.5 | 2.41× slower |
| fmin.different **NumPy wins** | 1,024 elements | 507.0 | 1,212.0 | 2.39× slower |
| trunc **NumPy wins** | 1,024 elements | 454.0 | 1,068.5 | 2.35× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,300.0 | 2.30× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,770.0 | 2.06× slower |
| fmin **NumPy wins** | 1,024 elements | 531.0 | 1,086.5 | 2.05× slower |
| right shift **NumPy wins** | 1,024 elements | 523.1 | 1,059.7 | 2.03× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 540.3 | 1,049.7 | 1.94× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,270.0 | 1.90× slower |
| Array method: max **NumPy wins** | 1,024 elements | 503.9 | 909.0 | 1.80× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 4,300.0 | 1.79× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,520.0 | 1.75× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,100.0 | 1.75× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 395.0 | 690.0 | 1.75× slower |
| Array method: min **NumPy wins** | 1,024 elements | 494.8 | 859.7 | 1.74× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,160.0 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,587.5 | 16,327.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,838.0 | 6,445.0 | 1.68× slower |
| isnan **NumPy wins** | 1,024 elements | 431.0 | 713.5 | 1.66× slower |
| isfinite **NumPy wins** | 1,024 elements | 424.5 | 693.0 | 1.63× slower |
| isinf **NumPy wins** | 1,024 elements | 428.0 | 695.5 | 1.62× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,500.0 | 2,400.0 | 1.60× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,575.0 | 4,070.0 | 1.58× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 4,300.0 | 1.56× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 4,300.0 | 1.56× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 960.0 | 1,500.0 | 1.56× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 830.0 | 1,250.0 | 1.51× slower |
| copysign **NumPy wins** | 1,024 elements | 717.0 | 1,074.0 | 1.50× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,500.0 | 2,200.0 | 1.47× slower |
| left shift **NumPy wins** | 1,024 elements | 501.4 | 733.3 | 1.46× slower |
| logical xor **NumPy wins** | 1,024 elements | 912.1 | 1,324.1 | 1.45× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 805.0 | 1,150.0 | 1.43× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 810.0 | 1,150.0 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,609.5 | 6,485.0 | 1.41× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 514.6 | 723.3 | 1.41× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 660.0 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 3,500.0 | 1.40× slower |
| divmod **NumPy wins** | 1,024 elements | 7,854.3 | 10,663.5 | 1.36× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,506.0 | 10,133.5 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,009.5 | 1,355.8 | 1.34× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,634.6 | 2,189.1 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,406.7 | 1,843.1 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,408.8 | 1,842.5 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,400.0 | 1.31× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 11,900.0 | 1.29× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,414.2 | 1,825.0 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 11,700.0 | 1.29× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 900.0 | 1,155.0 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,700.0 | 1.27× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 1,145.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,200.0 | 17,700.0 | 1.25× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,592.0 | 10,680.5 | 1.24× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,240.0 | 1.24× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,406.0 | 1,736.7 | 1.24× slower |
| signbit **NumPy wins** | 1,024 elements | 405.5 | 499.5 | 1.23× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 424.2 | 521.5 | 1.23× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 670.0 | 820.0 | 1.22× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,180.0 | 2,660.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 11,700.0 | 1.22× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 665.0 | 810.0 | 1.22× slower |
| round **NumPy wins** | 1,024 elements | 824.1 | 1,003.5 | 1.22× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,412.9 | 1,719.9 | 1.22× slower |
| logical not **NumPy wins** | 1,024 elements | 671.0 | 816.5 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,500.0 | 1.22× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 675.0 | 820.0 | 1.21× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 430.0 | 521.2 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,919.4 | 2,323.5 | 1.21× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,450.0 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 11,900.0 | 1.20× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,390.0 | 16,070.0 | 1.20× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,925.7 | 2,308.6 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,700.0 | 17,600.0 | 1.20× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 437.3 | 512.3 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 3,500.0 | 1.17× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,245.0 | 2,570.0 | 1.14× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 799.9 | 1.14× slower |
| around **NumPy wins** | 1,024 elements | 910.5 | 1,036.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,775.0 | 14,505.0 | 1.14× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 468.7 | 527.9 | 1.13× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,520.0 | 13,975.0 | 1.12× slower |
| bitwise and **NumPy wins** | 1,024 elements | 474.8 | 527.7 | 1.11× slower |
| bitwise or **NumPy wins** | 1,024 elements | 475.0 | 526.8 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 15,000.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,850.0 | 15,000.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 15,000.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,900.0 | 1.07× slower |
| ptp **NumPy wins** | 1,024 elements | 1,557.5 | 1,664.0 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 484.6 | 511.9 | 1.06× slower |
| true divide **NumPy wins** | 1,024 elements | 487.2 | 512.3 | 1.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 424.9 | 446.2 | 1.05× slower |
| invert **NumPy wins** | 1,024 elements | 425.3 | 446.4 | 1.05× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 436.5 | 458.1 | 1.05× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 434.4 | 453.9 | 1.04× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 496.6 | 518.3 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 436.5 | 455.1 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 428.7 | 446.3 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 81.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,950.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 79.0 | 82.0 | 1.04× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 444.5 | 461.1 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,600.0 | 14,100.0 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 14,900.0 | 1.03× slower |
| operator.xor **NumPy wins** | 1,024 elements | 501.0 | 518.2 | 1.03× slower |
| logical or **NumPy wins** | 1,024 elements | 1,004.9 | 1,037.9 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,030.0 | 1.03× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,150.0 | 5,300.0 | 1.03× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 504.4 | 518.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 20,800.0 | 1.02× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,150.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,800.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,810.0 | 10,000.0 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 450.2 | 457.3 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 14,000.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,700.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,829.3 | 6,917.2 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,837.1 | 6,914.5 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,711.0 | 4,762.0 | 1.01× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 435.8 | 438.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.5 | 1.01× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 460.4 | 462.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.2 | 51.3 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,200.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,800.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Output reuse: power | 512 × 3, float64 | 10,135.0 | 10,080.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,900.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,000.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 7,090.0 | 1.01× faster |
| integer operator.equal | 1,024 elements, int64 | 446.9 | 441.8 | 1.01× faster |
| arcsinh | 1,024 elements | 6,812.5 | 6,725.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,800.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,662.1 | 8,520.8 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 8,800.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 11,000.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 6,925.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,040.0 | 1.02× faster |
| Array method: tolist | 3 elements | 100.6 | 98.4 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,350.0 | 11,100.0 | 1.02× faster |
| integer operator.less equal | 1,024 elements, int64 | 454.5 | 444.3 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.5 | 193.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 8,200.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 5,060.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,345.0 | 11,040.0 | 1.03× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.5 | 442.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 4,365.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,950.0 | 1.03× faster |
| Output reuse: sin | 512 × 3, float64 | 4,560.0 | 4,430.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 4,390.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 5,330.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 9,000.0 | 1.03× faster |
| sinh | 1,024 elements | 4,929.5 | 4,762.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,400.0 | 13,900.0 | 1.04× faster |
| round.decimals | 1,024 elements | 2,207.5 | 2,130.5 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 4,020.0 | 1.04× faster |
| log1p | 1,024 elements | 4,865.0 | 4,683.5 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.0 | 6,350.0 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 474.2 | 456.2 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,900.0 | 1.04× faster |
| around.decimals | 1,024 elements | 2,208.5 | 2,116.5 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 1,550.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,000.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| integer operator.less | 1,024 elements, int64 | 459.2 | 438.4 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 4,850.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.4 | 77.4 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 4,650.0 | 4,420.0 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,800.0 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,261.5 | 4,048.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,100.0 | 1.05× faster |
| arctan | 1,024 elements | 3,595.0 | 3,406.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| sin | 1,024 elements | 4,107.9 | 3,886.4 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,285.0 | 2,160.0 | 1.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,480.0 | 4,230.0 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,429.8 | 1,349.7 | 1.06× faster |
| Output reuse: exp | 512 × 3, float64 | 3,280.0 | 3,090.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| log | 1,024 elements | 3,134.5 | 2,948.0 | 1.06× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.9 | 448.0 | 1.06× faster |
| sin out | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| log2 | 1,024 elements | 3,130.0 | 2,934.0 | 1.07× faster |
| cos | 1,024 elements | 2,836.6 | 2,636.5 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,300.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 205.9 | 190.7 | 1.08× faster |
| tan | 1,024 elements | 3,786.7 | 3,491.8 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,700.0 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 4,700.0 | 1.09× faster |
| arccos | 1,024 elements | 4,389.8 | 4,043.5 | 1.09× faster |
| exp | 1,024 elements | 2,309.5 | 2,118.5 | 1.09× faster |
| expm1 | 1,024 elements | 3,026.0 | 2,763.5 | 1.09× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 110.5 | 99.5 | 1.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,800.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,719.0 | 45,418.0 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,800.0 | 1.13× faster |
| sign | 1,024 elements | 950.9 | 839.9 | 1.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,305.0 | 1,150.0 | 1.13× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 370.0 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,400.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,052.0 | 50,173.5 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 136.5 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 2,000.0 | 1.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,565.0 | 2,230.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,400.0 | 1.16× faster |
| Array method: transpose | 3 elements | 170.5 | 147.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 170.5 | 147.0 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,950.0 | 3,400.0 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 3,400.0 | 1.16× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 370.0 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 105.0 | 90.0 | 1.17× faster |
| amax | 1,024 elements | 965.8 | 813.6 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,600.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,100.0 | 2,610.0 | 1.19× faster |
| amin | 1,024 elements | 966.7 | 813.7 | 1.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,320.0 | 2,770.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,250.0 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 650.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| hypot | 1,024 elements | 3,037.5 | 2,516.5 | 1.21× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,200.0 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist | 1,024 elements | 12,280.0 | 10,047.0 | 1.22× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 1,240.0 | 1.23× faster |
| Array method: ravel | 3 elements | 97.3 | 78.4 | 1.24× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 715.0 | 1.24× faster |
| multiply | 3 elements | 248.7 | 199.7 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.4 | 78.2 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,165.0 | 20,140.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,600.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,000.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 280.0 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 320.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 137.4 | 109.8 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,235.0 | 20,130.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| power | 3 elements | 267.6 | 211.5 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,050.0 | 3,200.0 | 1.27× faster |
| pow | 3 elements | 268.3 | 211.7 | 1.27× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 260.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,703.0 | 1,341.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 4,530.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| float64 | scalar 3 | 103.5 | 80.5 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 699.9 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.0 | 4,510.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| clip | 1,024 elements | 1,925.3 | 1,482.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 2,000.0 | 1.30× faster |
| float64 | scalar 1,024 | 105.0 | 80.5 | 1.30× faster |
| fromiter | 1,024 elements | 13,632.5 | 10,441.5 | 1.31× faster |
| subtract | 3 elements | 250.1 | 191.4 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,295.0 | 39,188.5 | 1.31× faster |
| add | 3 elements | 248.5 | 189.6 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,360.0 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,515.0 | 20,180.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,440.0 | 20,110.0 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,293.5 | 35,767.5 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,610.0 | 20,090.0 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,710.0 | 20,160.0 | 1.32× faster |
| frombuffer.writable | 1,024 elements | 159.0 | 120.0 | 1.32× faster |
| bincount | 1,024 elements | 1,545.0 | 1,164.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,905.0 | 20,120.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,353.2 | 1,009.5 | 1.34× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,150.0 | 1,600.0 | 1.34× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 985.0 | 730.0 | 1.35× faster |
| mod | 3 elements | 271.8 | 201.4 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.0 | 20,110.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,750.0 | 9,400.0 | 1.36× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,250.0 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 9,700.0 | 1.36× faster |
| remainder | 3 elements | 274.4 | 201.6 | 1.36× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 235.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 9,450.0 | 1.37× faster |
| zeros | 1,024 elements | 230.9 | 168.8 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| nvarray | 3 elements | 119.8 | 87.4 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 225.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 167.0 | 120.5 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 9,800.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 9,150.0 | 1.39× faster |
| zeros | 3 elements | 119.7 | 86.2 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| iterable | 3 elements | 108.5 | 78.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 513.1 | 368.8 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 9,400.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 513.8 | 368.6 | 1.39× faster |
| Arguments: fromiter count | 8 Python integers | 495.0 | 355.0 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 9,100.0 | 1.40× faster |
| iterable | 1,024 elements | 109.0 | 78.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,575.0 | 11,135.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 605.0 | 430.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,880.0 | 11,280.0 | 1.41× faster |
| isneginf | 1,024 elements | 1,311.5 | 929.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| frombuffer | 3 elements | 166.0 | 117.5 | 1.41× faster |
| frombuffer | 1,024 elements | 166.0 | 117.5 | 1.41× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Array method: reshape | 3 elements | 136.7 | 96.3 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,900.0 | 1.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,485.0 | 3,140.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,450.0 | 9,400.0 | 1.43× faster |
| floor divide | 3 elements | 269.6 | 188.4 | 1.43× faster |
| empty | 3 elements | 120.2 | 83.8 | 1.43× faster |
| sqrt | 1,024 elements | 620.8 | 432.5 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| count nonzero | 1,024 elements | 583.5 | 405.0 | 1.44× faster |
| mod | 1,024 elements | 7,469.0 | 5,178.1 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,745.0 | 10,880.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| remainder | 1,024 elements | 7,457.1 | 5,123.5 | 1.46× faster |
| divide | 3 elements | 243.1 | 166.2 | 1.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| nvarray | 1,024 elements | 234.2 | 159.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,600.0 | 1.47× faster |
| true divide | 3 elements | 245.0 | 166.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 3D vector subtraction | pre-existing rows | 261.3 | 175.3 | 1.49× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.4 | 175.0 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,400.0 | 8,300.0 | 1.49× faster |
| fromiter | 3 elements | 372.5 | 248.5 | 1.50× faster |
| floor | 1,024 elements | 415.4 | 277.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 750.0 | 500.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| random.seed | seed value | 1,430.0 | 953.0 | 1.50× faster |
| 3D vector addition | pre-existing rows | 262.3 | 174.2 | 1.51× faster |
| ceil | 1,024 elements | 419.4 | 278.4 | 1.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,050.0 | 1.51× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.1 | 170.8 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 261.9 | 172.5 | 1.52× faster |
| interp | 1,024 elements | 4,797.0 | 3,155.5 | 1.52× faster |
| 2D vector addition | pre-existing rows | 263.2 | 173.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 2,440.0 | 1.52× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 295.0 | 1.53× faster |
| ndim | 3 elements | 152.0 | 99.5 | 1.53× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 180.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,700.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,300.0 | 1.53× faster |
| concatenate | 3 elements | 424.0 | 277.0 | 1.53× faster |
| sqrt out | 512 elements | 460.0 | 300.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 8,000.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,750.0 | 1.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 635.0 | 1.54× faster |
| ndim | 1,024 elements | 151.5 | 98.0 | 1.55× faster |
| trunc | 3 elements | 259.0 | 167.5 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 3,100.0 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,905.0 | 1,230.0 | 1.55× faster |
| not equal | 1,024 elements | 583.9 | 377.0 | 1.55× faster |
| less | 1,024 elements | 585.9 | 377.3 | 1.55× faster |
| equal | 1,024 elements | 586.2 | 376.7 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,250.0 | 8,500.0 | 1.56× faster |
| empty | 1,024 elements | 142.7 | 91.4 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,000.0 | 1.56× faster |
| greater equal | 1,024 elements | 586.0 | 374.9 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| greater | 1,024 elements | 587.8 | 375.4 | 1.57× faster |
| square | 3 elements | 257.0 | 164.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| fabs | 3 elements | 251.5 | 160.0 | 1.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,300.0 | 1.58× faster |
| array | 3 elements | 220.9 | 139.9 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,525.5 | 16,136.5 | 1.58× faster |
| less equal | 1,024 elements | 596.4 | 376.7 | 1.58× faster |
| negative | 1,024 elements | 416.4 | 263.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,842.6 | 2,405.0 | 1.60× faster |
| abs | 1,024 elements | 422.6 | 264.2 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 2,500.0 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| absolute | 1,024 elements | 422.3 | 263.5 | 1.60× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,512.2 | 1,562.9 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| subtract | 1,024 elements | 479.3 | 297.8 | 1.61× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,550.0 | 8,400.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 243.0 | 150.2 | 1.62× faster |
| multiply | 1,024 elements | 498.7 | 308.0 | 1.62× faster |
| vecdot | 1,024 elements | 878.5 | 542.5 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| copysign | 3 elements | 281.0 | 172.5 | 1.63× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 270.0 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| fmax | 3 elements | 283.0 | 173.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| add | 1,024 elements | 487.9 | 297.7 | 1.64× faster |
| var | 1,024 elements | 5,519.0 | 3,359.5 | 1.64× faster |
| prod | 1,024 elements | 2,156.5 | 1,312.5 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 5,900.0 | 1.64× faster |
| var | 3 elements | 4,604.5 | 2,797.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| squeeze | 1 × 3 | 255.5 | 155.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 3,350.0 | 1.66× faster |
| Array method: copy | 3 elements | 164.0 | 98.9 | 1.66× faster |
| empty like | 3 elements | 206.0 | 124.0 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 805.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,350.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 6,100.0 | 1.67× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 610.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 740.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: left shift | 8 × 3, int64 | 455.0 | 270.0 | 1.69× faster |
| flip | 3 elements | 335.5 | 199.0 | 1.69× faster |
| flip | 1,024 elements | 335.5 | 199.0 | 1.69× faster |
| arange | 1,024 elements | 452.0 | 267.9 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| Array method: flatten | 3 elements | 167.3 | 98.8 | 1.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,470.0 | 7,360.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 590.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,900.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| diagonal | 1 × 3 | 446.0 | 262.0 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| arcsinh | 3 elements | 269.0 | 157.5 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,950.0 | 6,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| atleast 1d | 1,024 elements | 227.5 | 132.5 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| atleast 1d | 3 elements | 227.0 | 132.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 6,100.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| fmin | 3 elements | 294.5 | 171.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 247.7 | 143.8 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,200.0 | 1.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| sinh | 3 elements | 262.5 | 151.5 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.0 | 17,060.0 | 1.74× faster |
| rint | 3 elements | 250.0 | 144.0 | 1.74× faster |
| ones | 1,024 elements | 725.1 | 417.6 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,300.0 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 905.0 | 520.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| arctan | 3 elements | 261.0 | 149.0 | 1.75× faster |
| integer less equal | 3 elements, int64 | 247.2 | 140.7 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,600.0 | 1.76× faster |
| fmin.different | 3 elements | 257.5 | 146.5 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,800.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,800.0 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,590.0 | 8,860.0 | 1.76× faster |
| integer equal | 3 elements, int64 | 248.6 | 140.9 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 6,300.0 | 1.77× faster |
| integer pow | 3 elements, int64 | 247.7 | 139.9 | 1.77× faster |
| arcsin | 3 elements | 265.0 | 149.5 | 1.77× faster |
| integer power | 3 elements, int64 | 249.0 | 140.3 | 1.77× faster |
| 3D vector component-wise division | pre-existing rows | 256.8 | 144.6 | 1.78× faster |
| size | 3 elements | 179.5 | 101.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| logical xor | 3 elements | 250.7 | 141.0 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,039.7 | 1,145.6 | 1.78× faster |
| integer not equal | 3 elements, int64 | 249.5 | 139.9 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| integer greater equal | 3 elements, int64 | 249.5 | 139.4 | 1.79× faster |
| degrees | 3 elements | 226.5 | 126.5 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| size | 1,024 elements | 181.0 | 101.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| less | 3 elements | 254.7 | 141.5 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer greater | 3 elements, int64 | 251.1 | 139.4 | 1.80× faster |
| rad2deg | 3 elements | 227.0 | 125.9 | 1.80× faster |
| left shift | 3 elements | 246.6 | 136.6 | 1.81× faster |
| expm1 | 3 elements | 262.0 | 145.0 | 1.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,865.0 | 17,060.0 | 1.81× faster |
| bincount | 3 elements | 268.0 | 148.0 | 1.81× faster |
| radians | 3 elements | 224.1 | 123.7 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 425.0 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 425.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| log1p | 3 elements | 271.0 | 149.5 | 1.81× faster |
| not equal | 3 elements | 255.1 | 140.7 | 1.81× faster |
| greater | 3 elements | 255.5 | 140.9 | 1.81× faster |
| isposinf | 1,024 elements | 1,672.0 | 922.0 | 1.81× faster |
| square | 1,024 elements | 448.0 | 247.0 | 1.81× faster |
| exp | 3 elements | 257.0 | 141.5 | 1.82× faster |
| diagonal | 32 × 32 | 476.5 | 262.0 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 258.7 | 142.2 | 1.82× faster |
| logical or | 3 elements | 255.9 | 140.4 | 1.82× faster |
| integer less | 3 elements, int64 | 256.1 | 140.4 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| integer remainder | 3 elements, int64 | 253.4 | 138.7 | 1.83× faster |
| less equal | 3 elements | 256.1 | 140.1 | 1.83× faster |
| bitwise xor | 3 elements | 248.0 | 135.6 | 1.83× faster |
| equal | 3 elements | 256.6 | 140.3 | 1.83× faster |
| full | 1,024 elements | 664.0 | 363.0 | 1.83× faster |
| operator.divmod | 3 elements | 560.4 | 306.3 | 1.83× faster |
| integer mod | 3 elements, int64 | 253.4 | 138.5 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| deg2rad | 3 elements | 227.4 | 123.8 | 1.84× faster |
| right shift | 3 elements | 247.4 | 134.6 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Array method: astype | 3 elements | 204.4 | 110.9 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| log10 | 3 elements | 265.0 | 143.5 | 1.85× faster |
| greater equal | 3 elements | 257.6 | 139.3 | 1.85× faster |
| log | 3 elements | 252.5 | 136.5 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Array method: copy | 1,024 elements | 335.8 | 181.3 | 1.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| integer add | 3 elements, int64 | 247.6 | 133.3 | 1.86× faster |
| integer add | 1,024 elements, int64 | 467.9 | 251.9 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,950.0 | 3,200.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,215.0 | 3,880.0 | 1.86× faster |
| Array method: flatten | 1,024 elements | 339.2 | 181.6 | 1.87× faster |
| bitwise and | 3 elements | 253.5 | 135.4 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| bitwise or | 3 elements | 253.9 | 135.2 | 1.88× faster |
| integer divmod | 3 elements, int64 | 539.3 | 287.1 | 1.88× faster |
| signbit | 3 elements | 253.0 | 134.5 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 815.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 4,390.0 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 478.5 | 251.5 | 1.90× faster |
| integer multiply | 3 elements, int64 | 250.7 | 131.7 | 1.90× faster |
| isnan | 3 elements | 253.5 | 133.0 | 1.91× faster |
| integer subtract | 3 elements, int64 | 252.7 | 132.4 | 1.91× faster |
| arctan2 | 3 elements | 269.9 | 141.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| log2 | 3 elements | 266.0 | 139.0 | 1.91× faster |
| unique | 1,024 elements | 12,346.5 | 6,451.6 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,772.0 | 924.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| floor | 3 elements | 229.2 | 119.1 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,690.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,850.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,787.5 | 924.5 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,550.0 | 1.94× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,485.0 | 1,800.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 160.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,100.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| arange | 3 elements | 262.7 | 135.2 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,170.0 | 17,050.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| ceil | 3 elements | 231.7 | 118.4 | 1.96× faster |
| logical and | 3 elements | 254.9 | 130.2 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 120.0 | 1.96× faster |
| isinf | 3 elements | 260.5 | 133.0 | 1.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 9,160.0 | 1.97× faster |
| where | 1,024 elements | 1,104.4 | 560.2 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 1,850.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,925.0 | 1,480.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,620.0 | 17,010.0 | 1.98× faster |
| isfinite | 3 elements | 263.0 | 132.5 | 1.98× faster |
| hypot | 3 elements | 250.0 | 125.8 | 1.99× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,350.0 | 1,180.0 | 1.99× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 620.0 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,297.9 | 650.8 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,301.9 | 651.4 | 2.00× faster |
| in-place floor divide | 3 elements | 599.9 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 799.9 | 2.00× faster |
| isscalar | 3 elements | 450.5 | 224.0 | 2.01× faster |
| full like | 1,024 elements | 813.0 | 404.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 7,800.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,700.0 | 2.01× faster |
| atleast 2d | 1,024 elements | 396.0 | 196.5 | 2.02× faster |
| operator.floordiv | 3 elements | 262.5 | 130.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,150.0 | 7,500.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 7,500.0 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 243.5 | 120.5 | 2.02× faster |
| isscalar | 1,024 elements | 444.5 | 219.5 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,500.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 4,700.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,165.5 | 1,557.4 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| concatenate | 1,024 elements | 940.5 | 462.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 7,900.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,750.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 7,500.0 | 2.04× faster |
| atleast 2d | 3 elements | 401.0 | 196.5 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,700.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 485.4 | 237.6 | 2.04× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,520.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| operator.left shift | 3 elements | 259.9 | 126.2 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 1,060.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,316.7 | 636.3 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.4 | 236.9 | 2.07× faster |
| operator.right shift | 3 elements | 257.4 | 124.1 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 940.0 | 2.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,185.0 | 3,940.0 | 2.08× faster |
| normalize | 1,024 elements | 1,899.5 | 914.3 | 2.08× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| repeat | 1,024 elements | 1,712.0 | 821.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 773.1 | 369.5 | 2.09× faster |
| integer operator.equal | 3 elements, int64 | 262.8 | 125.6 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,610.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 260.2 | 123.9 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 185.0 | 2.11× faster |
| copy | 3 elements | 319.5 | 151.5 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.8 | 126.0 | 2.11× faster |
| integer operator.less equal | 3 elements, int64 | 265.4 | 125.8 | 2.11× faster |
| operator.xor | 3 elements | 262.5 | 124.3 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| arccos | 3 elements | 236.4 | 111.5 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| shape | 1,024 elements | 165.5 | 78.0 | 2.12× faster |
| maximum | 3 elements | 252.2 | 118.7 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| result type | 3 elements | 143.7 | 67.6 | 2.13× faster |
| result type | 1,024 elements | 143.8 | 67.6 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 268.1 | 125.9 | 2.13× faster |
| minimum | 3 elements | 253.2 | 118.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| integer operator.greater | 3 elements, int64 | 268.7 | 125.7 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| ones like | 1,024 elements | 948.5 | 443.5 | 2.14× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.2 | 124.3 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 269.4 | 125.7 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 268.8 | 125.1 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 226.9 | 105.3 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 264.3 | 122.5 | 2.16× faster |
| cos | 3 elements | 231.1 | 107.1 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,800.0 | 2.17× faster |
| integer operator.add | 3 elements, int64 | 259.9 | 119.8 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 530.0 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| invert | 3 elements | 227.8 | 104.7 | 2.18× faster |
| tan | 3 elements | 235.6 | 108.2 | 2.18× faster |
| copy | 1,024 elements | 513.5 | 235.5 | 2.18× faster |
| round.decimals | 3 elements | 1,575.5 | 721.0 | 2.19× faster |
| positive | 3 elements | 228.9 | 104.7 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| sin | 3 elements | 237.5 | 108.5 | 2.19× faster |
| bitwise not | 3 elements | 229.2 | 104.7 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| bitwise invert | 3 elements | 229.3 | 104.6 | 2.19× faster |
| around.decimals | 3 elements | 1,575.5 | 717.5 | 2.20× faster |
| linalg.norm | 1,024 elements | 1,212.6 | 552.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,285.0 | 4,220.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 227.9 | 103.4 | 2.20× faster |
| integer operator.multiply | 1,024 elements, int64 | 781.8 | 354.3 | 2.21× faster |
| integer absolute | 3 elements, int64 | 230.4 | 104.4 | 2.21× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,550.0 | 700.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 700.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 230.9 | 104.1 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| logical not | 3 elements | 231.4 | 103.7 | 2.23× faster |
| integer maximum | 3 elements, int64 | 245.5 | 109.9 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 418.7 | 187.2 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 262.8 | 117.0 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 246.6 | 109.0 | 2.26× faster |
| integer negative | 1,024 elements, int64 | 423.5 | 187.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 385.0 | 170.0 | 2.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,850.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 265.2 | 116.8 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 293.5 | 129.0 | 2.28× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,330.0 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,710.0 | 4,700.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| transpose | 1 × 3 | 280.5 | 122.0 | 2.30× faster |
| transpose | 16 × 64 | 280.5 | 122.0 | 2.30× faster |
| sign | 3 elements | 235.9 | 102.3 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| indices | 32 × 32 | 2,324.5 | 1,001.0 | 2.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 555.0 | 2.32× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 275.0 | 2.33× faster |
| sqrt | 3 elements | 224.2 | 96.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,600.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Array method: all | 1,024 elements | 1,125.9 | 480.1 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 6,300.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| abs | 3 elements | 233.0 | 99.0 | 2.35× faster |
| bool | scalar 3 | 179.0 | 76.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,100.0 | 2.36× faster |
| bool | scalar 1,024 | 182.0 | 77.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,300.0 | 2.37× faster |
| absolute | 3 elements | 234.7 | 99.2 | 2.37× faster |
| count nonzero | 3 elements | 218.0 | 92.0 | 2.37× faster |
| unravel index | 3 elements | 511.0 | 215.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 780.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 233.6 | 97.9 | 2.39× faster |
| integer operator.negative | 1,024 elements, int64 | 426.8 | 177.9 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,710.0 | 1,540.0 | 2.41× faster |
| array equal | 1,024 elements | 1,349.5 | 558.0 | 2.42× faster |
| array equiv | 1,024 elements | 1,519.5 | 627.5 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 434.1 | 178.8 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| frombuffer.offset | 1,024 elements | 323.0 | 132.5 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,565.0 | 640.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 6,990.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,110.0 | 1,670.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| negative | 3 elements | 235.6 | 95.2 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,050.0 | 2.48× faster |
| linspace: dtype=int64 | 512 samples | 4,065.0 | 1,640.0 | 2.48× faster |
| isclose | 1,024 elements | 10,685.5 | 4,308.0 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 244.7 | 98.3 | 2.49× faster |
| fliplr | 1,024 elements | 263.0 | 105.5 | 2.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 150.0 | 2.50× faster |
| nonzero | 3 elements | 393.0 | 156.5 | 2.51× faster |
| frombuffer.offset | 3 elements | 331.5 | 132.0 | 2.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| fliplr | 3 elements | 266.5 | 106.0 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 243.0 | 96.6 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,385.0 | 2,925.0 | 2.52× faster |
| take | 1,024 elements | 2,458.0 | 972.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 243.5 | 95.7 | 2.54× faster |
| column stack | 1,024 elements | 2,334.0 | 915.5 | 2.55× faster |
| Array method: max | 3 elements | 388.1 | 151.9 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 242.0 | 94.6 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 240.9 | 93.9 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 246.3 | 95.8 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 620.0 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 245.8 | 94.6 | 2.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 710.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,890.0 | 4,530.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,306.0 | 7,351.8 | 2.63× faster |
| divmod | 3 elements | 583.3 | 221.5 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| intp | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,596.0 | 7,420.7 | 2.64× faster |
| Array method: min | 3 elements | 404.3 | 153.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| intp | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,000.0 | 2.65× faster |
| Array method: prod | 3 elements | 441.5 | 166.5 | 2.65× faster |
| reshape | 1,024 elements | 450.0 | 169.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| matmul | 1,024 elements | 898.2 | 336.2 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,688.1 | 631.6 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| diag | 32 elements | 978.0 | 365.5 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.2 | 189.1 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,694.7 | 632.0 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 650.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.9 | 187.8 | 2.69× faster |
| array equiv | 3 elements | 1,057.0 | 391.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| int64 | scalar 1,024 | 203.0 | 75.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 560.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.5 | 187.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,230.0 | 4,795.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| linspace: endpoint=False | 512 samples | 2,825.0 | 1,020.0 | 2.77× faster |
| allclose | 1,024 elements | 11,687.5 | 4,219.0 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 576.4 | 207.5 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 445.0 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,708.5 | 612.4 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 518.7 | 185.9 | 2.79× faster |
| diag | 3 elements | 752.0 | 269.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| array equal | 3 elements | 905.0 | 322.5 | 2.81× faster |
| squared distance | 1,024 elements | 1,349.3 | 480.7 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.4 | 186.6 | 2.81× faster |
| 3D vector negation | pre-existing rows | 246.2 | 87.6 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,950.0 | 690.5 | 2.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.5 | 191.2 | 2.83× faster |
| random.rand | 3 elements | 393.5 | 139.0 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.6 | 188.9 | 2.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.7 | 183.6 | 2.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.4 | 182.3 | 2.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 780.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,185.0 | 4,630.0 | 2.85× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.0 | 178.7 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.0 | 188.2 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 542.4 | 189.2 | 2.87× faster |
| 2D vector negation | pre-existing rows | 249.3 | 86.9 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.0 | 189.2 | 2.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,235.0 | 3,901.5 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 536.6 | 186.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| Array method: any | 3 elements | 734.5 | 253.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 90.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 439.1 | 150.9 | 2.91× faster |
| outer | 1,024 elements | 7,180.0 | 2,466.5 | 2.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.2 | 184.5 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,260.0 | 430.0 | 2.93× faster |
| Array method: astype | 1,024 elements | 626.4 | 213.4 | 2.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 790.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,185.0 | 4,470.0 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,320.0 | 4,500.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,280.0 | 4,480.0 | 2.96× faster |
| eye | 32 × 32 | 1,041.0 | 351.0 | 2.97× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,515.0 | 510.0 | 2.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.4 | 181.1 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,650.0 | 1,900.0 | 2.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 760.0 | 2.97× faster |
| where(condition): 2d | 512 × 2 | 4,565.0 | 1,530.0 | 2.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,025.0 | 1,340.0 | 3.00× faster |
| matmul | 3 elements | 471.9 | 156.6 | 3.01× faster |
| 2D vector addition | existing row, tuple as right operand | 414.5 | 137.2 | 3.02× faster |
| column stack | 3 elements | 1,287.5 | 426.0 | 3.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.5 | 136.6 | 3.03× faster |
| sort | 3 elements, non-monotonic | 602.5 | 198.5 | 3.04× faster |
| 2D vector addition | existing row, tuple as left operand | 415.5 | 136.8 | 3.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 610.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.6 | 137.6 | 3.06× faster |
| eye | 2 × 2 | 759.5 | 248.0 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 416.8 | 135.9 | 3.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,150.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,730.0 | 4,470.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.1 | 2,200.0 | 3.09× faster |
| diff | 1,024 elements | 1,553.5 | 502.5 | 3.09× faster |
| trace | 32 × 32 | 727.5 | 235.0 | 3.10× faster |
| vstack | 1,024 elements | 1,962.5 | 633.5 | 3.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,500.0 | 3.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.4 | 137.7 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 510.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,550.0 | 2,100.0 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 750.0 | 3.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,250.0 | 400.0 | 3.12× faster |
| reshape | 3 elements | 482.0 | 154.0 | 3.13× faster |
| 3D vector addition | existing row, tuple as right operand | 435.8 | 139.1 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,180.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.3 | 139.5 | 3.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.4 | 133.5 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as left operand | 443.6 | 139.5 | 3.18× faster |
| operator.matmul | 1,024 elements | 914.5 | 287.5 | 3.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 690.0 | 3.19× faster |
| trace | 1 × 3 | 708.5 | 221.5 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| ravel multi index | 3 elements | 614.5 | 192.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,815.0 | 4,310.0 | 3.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.9 | 140.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,880.0 | 4,325.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,890.0 | 4,320.0 | 3.22× faster |
| vstack | 3 elements | 1,398.0 | 434.5 | 3.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,710.0 | 530.0 | 3.23× faster |
| determinant | 32 × 32 | 6,311.3 | 1,955.2 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 7,725.0 | 2,390.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,500.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.0 | 138.7 | 3.24× faster |
| integer divide | 3 elements, int64 | 525.3 | 162.1 | 3.24× faster |
| diff | 3 elements | 1,271.5 | 392.0 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 400.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 440.6 | 135.5 | 3.25× faster |
| integer true divide | 3 elements, int64 | 529.4 | 162.7 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,400.0 | 1,350.0 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.0 | 138.0 | 3.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| linalg.det | 32 × 32 | 6,378.7 | 1,940.6 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.5 | 127.8 | 3.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 575.0 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 395.0 | 118.6 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise xor | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,300.0 | 390.0 | 3.33× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 480.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,262.7 | 1,273.8 | 3.35× faster |
| rollaxis | 16 × 64 | 502.0 | 149.5 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,350.0 | 400.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,615.0 | 1,360.0 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 515.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 515.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| rollaxis | 1 × 3 | 507.0 | 149.0 | 3.40× faster |
| inner | 1,024 elements | 938.5 | 275.0 | 3.41× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.4 | 130.5 | 3.41× faster |
| Output reuse: mean | 512 × 3, float64 | 5,230.0 | 1,530.0 | 3.42× faster |
| positive | 1,024 elements | 640.0 | 187.1 | 3.42× faster |
| dot | 1,024 elements | 821.0 | 239.9 | 3.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 490.0 | 3.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| empty like | 1,024 elements | 412.0 | 119.5 | 3.45× faster |
| integer operator.matmul | 3 elements, int64 | 466.4 | 134.3 | 3.47× faster |
| distance | 1,024 elements | 1,807.7 | 517.4 | 3.49× faster |
| take | 3 elements | 618.5 | 177.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| broadcast arrays | 3 elements | 835.5 | 238.0 | 3.51× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 675.0 | 3.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,210.0 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,130.0 | 3.51× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,990.0 | 3.53× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.0 | 1,080.0 | 3.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 3,050.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 842.5 | 237.5 | 3.55× faster |
| all | 1,024 elements | 1,557.0 | 437.7 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| moveaxis | 1 × 3 | 1,697.5 | 476.0 | 3.57× faster |
| stack | 1,024 elements | 1,940.7 | 543.8 | 3.57× faster |
| moveaxis | 16 × 64 | 1,701.0 | 475.5 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 310.0 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,345.0 | 370.0 | 3.64× faster |
| identity | 32 × 32 | 1,386.5 | 380.0 | 3.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,950.0 | 3,000.0 | 3.65× faster |
| vecdot | 3 elements | 445.5 | 122.0 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,650.0 | 450.0 | 3.67× faster |
| cross | 1,024 × 3 | 16,516.0 | 4,493.3 | 3.68× faster |
| nonzero | 1,024 elements | 2,975.5 | 809.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| squared length | 1,024 elements | 855.4 | 230.5 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| flatnonzero | 3 elements | 778.5 | 209.5 | 3.72× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 930.0 | 3.72× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| integer operator.true divide | 3 elements, int64 | 536.9 | 143.2 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,530.0 | 1,470.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| full | 3 elements | 482.0 | 127.5 | 3.78× faster |
| where | 3 elements | 492.1 | 130.1 | 3.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,385.0 | 1,680.0 | 3.80× faster |
| full like | 3 elements | 637.5 | 167.5 | 3.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,875.0 | 490.0 | 3.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,413.0 | 1,148.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,220.0 | 3.85× faster |
| stack | 3 elements | 1,350.0 | 350.1 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| identity | 2 × 2 | 1,069.5 | 276.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| degrees | 1,024 elements | 1,207.3 | 311.4 | 3.88× faster |
| rad2deg | 1,024 elements | 1,205.9 | 310.5 | 3.88× faster |
| flatnonzero | 1,024 elements | 3,369.5 | 866.5 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| meshgrid | two 32-element vectors | 6,996.5 | 1,797.0 | 3.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 400.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 805.0 | 205.5 | 3.92× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 740.0 | 3.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 555.0 | 3.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 460.0 | 3.93× faster |
| interp.unordered | 3 elements | 646.0 | 163.5 | 3.95× faster |
| unique: return index | 512 elements | 13,080.0 | 3,310.0 | 3.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 640.0 | 3.95× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 440.0 | 3.95× faster |
| interp.unordered | 1,024 elements | 42,064.5 | 10,586.5 | 3.97× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 795.0 | 200.0 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| broadcast shapes | 3 elements | 818.5 | 205.5 | 3.98× faster |
| Array protocol: repr | 1,024 int64 elements | 15,947.0 | 3,987.1 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,365.0 | 340.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,355.0 | 1,330.0 | 4.03× faster |
| searchsorted | 3 elements | 600.0 | 147.5 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,430.0 | 1,330.0 | 4.08× faster |
| operator.matmul | 3 elements | 483.0 | 118.0 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| std | 1,024 elements | 5,905.0 | 1,429.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 270.0 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,140.0 | 4.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,745.0 | 420.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 510.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| interp | 3 elements | 654.0 | 154.5 | 4.23× faster |
| Array method: sum | 3 elements | 380.6 | 89.9 | 4.23× faster |
| Array method: all | 3 elements | 629.0 | 148.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,578.0 | 370.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 630.0 | 4.29× faster |
| int64 | scalar 3 | 319.5 | 74.5 | 4.29× faster |
| ix  | 1,024 elements | 1,466.0 | 341.6 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 500.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| cumsum | 1,024 elements | 4,370.5 | 1,008.5 | 4.33× faster |
| repeat | 3 elements | 614.5 | 141.5 | 4.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 500.0 | 4.36× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,325.0 | 760.0 | 4.38× faster |
| hstack | 1,024 elements | 1,446.6 | 329.2 | 4.39× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 380.0 | 4.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,147.3 | 259.8 | 4.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 760.0 | 4.42× faster |
| 2D vector cross product | pre-existing rows | 313.1 | 70.7 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 3 elements | 1,027.5 | 231.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,035.5 | 232.5 | 4.45× faster |
| broadcast to | 3 elements | 1,479.5 | 332.0 | 4.46× faster |
| ix  | 3 elements | 1,463.0 | 327.5 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,010.0 | 6,930.0 | 4.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 370.0 | 4.49× faster |
| broadcast to | 1,024 elements | 1,493.5 | 332.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,460.0 | 6,920.0 | 4.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 320.0 | 4.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 710.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,780.0 | 6,010.0 | 4.62× faster |
| argmin | 3 elements | 667.0 | 143.5 | 4.65× faster |
| ravel multi index | 1,024 elements | 3,678.0 | 789.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 610.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| argmax | 3 elements | 665.0 | 140.0 | 4.75× faster |
| Array method: any | 1,024 elements | 1,218.5 | 254.0 | 4.80× faster |
| fabs | 1,024 elements | 1,550.0 | 323.0 | 4.80× faster |
| inner | 3 elements | 515.5 | 107.0 | 4.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,245.0 | 465.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,915.0 | 2,040.0 | 4.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,240.0 | 460.0 | 4.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,935.0 | 2,040.0 | 4.87× faster |
| array split | 1,024 elements | 3,868.0 | 791.0 | 4.89× faster |
| around | 3 elements | 670.5 | 137.0 | 4.89× faster |
| split | 1,024 elements | 4,275.5 | 872.5 | 4.90× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,140.0 | 5,930.0 | 4.91× faster |
| zeros like | 1,024 elements | 864.6 | 175.1 | 4.94× faster |
| sum | 1,024 elements | 1,084.1 | 217.6 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| split | 3 elements | 3,729.5 | 745.0 | 5.01× faster |
| array split | 3 elements | 3,295.0 | 658.0 | 5.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,895.0 | 570.0 | 5.08× faster |
| argsort | 3 elements, non-monotonic | 785.5 | 154.5 | 5.08× faster |
| meshgrid | two 3-element vectors | 6,374.0 | 1,253.5 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 500.0 | 5.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,630.0 | 5,190.0 | 5.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,600.0 | 5,180.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 180.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 1,060.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,995.0 | 5,160.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,055.0 | 5,150.0 | 5.25× faster |
| array | 1,024 elements | 21,001.5 | 3,961.4 | 5.30× faster |
| Array method: mean | 3 elements | 1,327.5 | 250.0 | 5.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,860.0 | 4,670.0 | 5.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,990.0 | 4,690.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| dot | 3 elements | 386.4 | 71.9 | 5.37× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 384.7 | 71.5 | 5.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 386.8 | 71.0 | 5.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| argwhere | 1,024 elements | 3,975.8 | 712.5 | 5.58× faster |
| deg2rad | 1,024 elements | 1,204.4 | 212.0 | 5.68× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| round | 3 elements | 607.4 | 106.5 | 5.70× faster |
| radians | 1,024 elements | 1,207.0 | 211.1 | 5.72× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,220.0 | 560.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,620.0 | 455.0 | 5.76× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,760.0 | 4,610.0 | 5.80× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,745.0 | 4,595.0 | 5.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 140.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| ones like | 3 elements | 765.5 | 130.0 | 5.89× faster |
| diagflat | 32 elements | 2,533.0 | 426.5 | 5.94× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,935.0 | 3,480.0 | 6.02× faster |
| random.uniform | 3 elements | 1,087.0 | 179.5 | 6.06× faster |
| ones | 3 elements | 528.9 | 87.3 | 6.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| Arguments: interp period | 8 elements | 5,785.0 | 940.0 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| Arguments: unique options | 512 elements | 20,535.0 | 3,300.0 | 6.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 410.0 | 6.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 410.0 | 6.29× faster |
| isneginf | 3 elements | 843.0 | 132.5 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 280.0 | 6.43× faster |
| outer | 3 elements | 1,167.5 | 180.5 | 6.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| unique: return index | 8 elements | 2,740.0 | 420.0 | 6.52× faster |
| prod | 3 elements | 898.5 | 136.5 | 6.58× faster |
| mean | 1,024 elements | 1,812.0 | 275.0 | 6.59× faster |
| cumsum | 3 elements | 897.0 | 136.0 | 6.60× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 180.0 | 6.67× faster |
| hstack | 3 elements | 968.4 | 144.3 | 6.71× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 470.0 | 6.77× faster |
| diagflat | 3 elements | 2,229.0 | 329.0 | 6.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 180.0 | 6.78× faster |
| 3D vector squared length | pre-existing rows | 425.3 | 62.2 | 6.84× faster |
| tile | 1,024 elements | 2,148.5 | 313.5 | 6.85× faster |
| squared length | 3 elements | 426.7 | 62.0 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,820.5 | 1,991.0 | 6.94× faster |
| Output reuse: any | 512 × 3, float64 | 4,315.0 | 620.0 | 6.96× faster |
| 2D vector squared length | pre-existing rows | 420.9 | 60.4 | 6.97× faster |
| ptp | 3 elements | 1,342.5 | 192.0 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| zeros like | 3 elements | 686.4 | 97.8 | 7.02× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 140.0 | 7.07× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 1,700.0 | 7.12× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| any | 3 elements | 1,164.0 | 163.5 | 7.12× faster |
| clip | 3 elements | 1,189.4 | 166.3 | 7.15× faster |
| interp.periodic | 3 elements | 5,683.0 | 789.0 | 7.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 380.0 | 7.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,860.0 | 25,295.0 | 7.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,410.0 | 1,660.0 | 7.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,715.0 | 1,700.0 | 7.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,400.0 | 1,650.0 | 7.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| cumprod | 3 elements | 801.9 | 105.4 | 7.61× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 165.0 | 7.82× faster |
| indices | 2 × 2 | 1,560.0 | 198.5 | 7.86× faster |
| amax | 3 elements | 850.7 | 108.0 | 7.88× faster |
| amin | 3 elements | 853.1 | 107.7 | 7.92× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 370.0 | 8.08× faster |
| isposinf | 3 elements | 1,039.0 | 128.5 | 8.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 255.0 | 8.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 140.0 | 8.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,700.0 | 200.0 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| sum | 3 elements | 877.5 | 100.0 | 8.78× faster |
| linspace | 1,024 elements | 3,168.4 | 359.9 | 8.80× faster |
| 3D vector squared distance | pre-existing rows | 662.0 | 75.0 | 8.83× faster |
| squared distance | 3 elements | 674.0 | 75.5 | 8.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| roll | 1,024 elements | 3,970.5 | 439.0 | 9.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,920.0 | 860.0 | 9.21× faster |
| 2D vector distance | pre-existing rows | 1,079.4 | 117.2 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 669.2 | 71.6 | 9.35× faster |
| 3D vector distance | pre-existing rows | 1,084.6 | 115.4 | 9.40× faster |
| nansum | 3 elements, finite/NaN | 2,265.5 | 237.5 | 9.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| random.randint | 3 elements | 2,322.0 | 242.5 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,205.0 | 230.0 | 9.59× faster |
| distance | 3 elements | 1,085.8 | 112.9 | 9.62× faster |
| Output reuse: all | 512 × 3, float64 | 4,590.0 | 470.0 | 9.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 779.6 | 78.4 | 9.94× faster |
| mean | 3 elements | 1,573.0 | 157.0 | 10.02× faster |
| 3D vector length (norm) | pre-existing rows | 789.3 | 78.4 | 10.07× faster |
| any | 1,024 elements | 1,641.5 | 163.0 | 10.07× faster |
| all | 3 elements | 1,065.2 | 105.0 | 10.14× faster |
| 2D vector length (norm) | pre-existing rows | 781.2 | 76.8 | 10.17× faster |
| determinant | 3 × 3 | 1,395.9 | 136.8 | 10.20× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,770.0 | 170.0 | 10.41× faster |
| linalg.det | 3 × 3 | 1,441.3 | 136.8 | 10.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 650.0 | 10.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 600.0 | 11.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,654.0 | 143.0 | 11.57× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 450.0 | 12.22× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 415.0 | 12.60× faster |
| unique: return counts | 8 elements | 4,820.0 | 380.0 | 12.68× faster |
| argwhere | 3 elements | 1,328.2 | 104.7 | 12.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| nanmax | 3 elements, finite/NaN | 1,587.0 | 122.0 | 13.01× faster |
| normalize | 3 elements | 1,215.3 | 92.7 | 13.11× faster |
| linspace | 3 elements | 2,434.0 | 183.7 | 13.25× faster |
| roll | 3 elements | 3,603.5 | 269.0 | 13.40× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,680.0 | 200.0 | 13.40× faster |
| nanmin | 3 elements, finite/NaN | 1,594.0 | 118.5 | 13.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 410.0 | 13.46× faster |
| 3D vector normalization | pre-existing rows | 1,248.1 | 92.4 | 13.51× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,265.0 | 610.0 | 13.55× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| 2D vector normalization | pre-existing rows | 1,241.9 | 90.8 | 13.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,320.0 | 530.0 | 13.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 400.0 | 14.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 400.0 | 14.25× faster |
| unique: axis=0, return counts | 512 × 2 | 136,145.0 | 9,355.0 | 14.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Array protocol: contains | 3 int64 elements | 903.5 | 60.0 | 15.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| unique: axis=0, return index | 512 × 2 | 145,040.0 | 9,210.0 | 15.75× faster |
| Arguments: unique equal nan | 8 elements | 4,750.0 | 300.0 | 15.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: unique options | 8 elements | 8,370.0 | 520.0 | 16.10× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,810.0 | 9,300.0 | 16.54× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,470.0 | 330.0 | 16.58× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 310.0 | 17.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 300.0 | 17.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,735.0 | 300.0 | 19.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 290.0 | 19.41× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 290.0 | 19.41× faster |
| unique | 3 elements | 4,000.0 | 188.8 | 21.19× faster |
| std | 3 elements | 4,953.0 | 205.5 | 24.10× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,230.0 | 645.0 | 26.71× faster |
| isclose | 3 elements | 8,056.0 | 268.0 | 30.06× faster |
| unique: axis=0, return index | 8 × 2 | 14,105.0 | 410.0 | 34.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,330.0 | 550.0 | 35.15× faster |
| unique: axis=0, return counts | 8 × 2 | 15,955.0 | 420.0 | 37.99× faster |
| allclose | 3 elements | 9,053.0 | 178.0 | 50.86× faster |
| 3D vector cross product | pre-existing rows | 9,695.0 | 100.7 | 96.28× faster |
| cross | 3 elements | 9,772.0 | 99.9 | 97.82× faster |
| Array protocol: repr | 3 int64 elements | 11,375.0 | 86.2 | 131.96× faster |
| coplanar | 4 points | 12,235.0 | 66.0 | 185.38× faster |
| coplanar | 1,024 points | 757,902.0 | 987.5 | 767.50× faster |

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
