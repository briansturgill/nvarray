# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 23:59 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1860/1997**
Median nvarray vs NumPy: **2.26× faster** · Average nvarray vs NumPy: **3.90× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 470.0 | 1,485.0 | 3.16× slower |
| maximum **NumPy wins** | 1,024 elements | 509.1 | 1,500.7 | 2.95× slower |
| minimum **NumPy wins** | 1,024 elements | 513.9 | 1,493.6 | 2.91× slower |
| fmax **NumPy wins** | 1,024 elements | 556.5 | 1,369.5 | 2.46× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,990.0 | 2.37× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 845.0 | 1,990.0 | 2.36× slower |
| fmin.different **NumPy wins** | 1,024 elements | 525.0 | 1,216.5 | 2.32× slower |
| rint **NumPy wins** | 1,024 elements | 472.5 | 1,044.0 | 2.21× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| trunc **NumPy wins** | 1,024 elements | 467.0 | 990.0 | 2.12× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,300.0 | 2.09× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 870.0 | 1,760.0 | 2.02× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| fmin **NumPy wins** | 1,024 elements | 556.5 | 1,082.0 | 1.94× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| right shift **NumPy wins** | 1,024 elements | 557.4 | 1,057.8 | 1.90× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 570.3 | 1,048.7 | 1.84× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 720.0 | 1,270.0 | 1.76× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,585.0 | 4,520.0 | 1.75× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 4,300.0 | 1.69× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 690.0 | 1.68× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,200.0 | 1.68× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,723.0 | 16,323.0 | 1.68× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,867.5 | 6,430.0 | 1.66× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,300.0 | 1.65× slower |
| Array method: min **NumPy wins** | 1,024 elements | 529.7 | 858.1 | 1.62× slower |
| Array method: max **NumPy wins** | 1,024 elements | 539.9 | 858.8 | 1.59× slower |
| isfinite **NumPy wins** | 1,024 elements | 437.5 | 695.0 | 1.59× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 720.0 | 1,140.0 | 1.58× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,070.0 | 1.58× slower |
| isinf **NumPy wins** | 1,024 elements | 444.0 | 693.0 | 1.56× slower |
| isnan **NumPy wins** | 1,024 elements | 455.0 | 709.5 | 1.56× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 990.0 | 1,500.0 | 1.52× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 4,300.0 | 1.51× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 4,300.0 | 1.51× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 870.0 | 1,250.0 | 1.44× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 4,300.0 | 1.43× slower |
| copysign **NumPy wins** | 1,024 elements | 752.0 | 1,071.5 | 1.42× slower |
| left shift **NumPy wins** | 1,024 elements | 526.1 | 735.5 | 1.40× slower |
| logical xor **NumPy wins** | 1,024 elements | 946.9 | 1,322.4 | 1.40× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,711.5 | 6,495.0 | 1.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 835.0 | 1,140.0 | 1.37× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 480.0 | 655.0 | 1.36× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 840.0 | 1,145.0 | 1.36× slower |
| divmod **NumPy wins** | 1,024 elements | 7,894.1 | 10,703.0 | 1.36× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,563.9 | 10,093.0 | 1.33× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 548.3 | 726.0 | 1.32× slower |
| logical and **NumPy wins** | 1,024 elements | 1,040.0 | 1,355.3 | 1.30× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,425.4 | 1,851.5 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 11,900.0 | 1.29× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,652.0 | 2,132.2 | 1.29× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,426.9 | 1,839.8 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 17,800.0 | 1.29× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 3,400.0 | 1.28× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,351.5 | 10,672.5 | 1.28× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,700.0 | 1.27× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,436.9 | 1,824.2 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,400.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,700.0 | 1.26× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 930.0 | 1,160.0 | 1.25× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 930.0 | 1,150.0 | 1.24× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,230.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,600.0 | 1.22× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,433.2 | 1,733.6 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,452.2 | 1,736.3 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,750.0 | 17,600.0 | 1.19× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,947.7 | 2,321.5 | 1.19× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,390.0 | 15,950.0 | 1.19× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,940.4 | 2,301.6 | 1.19× slower |
| signbit **NumPy wins** | 1,024 elements | 425.0 | 501.5 | 1.18× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 443.8 | 522.2 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| logical not **NumPy wins** | 1,024 elements | 700.7 | 817.9 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 450.7 | 522.6 | 1.16× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,815.0 | 14,825.0 | 1.16× slower |
| round **NumPy wins** | 1,024 elements | 869.4 | 1,002.9 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 3,500.0 | 1.15× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,300.0 | 2,620.0 | 1.14× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 720.0 | 820.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,500.0 | 11,900.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| around **NumPy wins** | 1,024 elements | 920.0 | 1,035.5 | 1.13× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 720.0 | 810.0 | 1.12× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 720.0 | 810.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 15,600.0 | 1.12× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,320.0 | 2,590.0 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,550.0 | 13,985.0 | 1.11× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 462.7 | 513.7 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,400.0 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 509.8 | 555.7 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,850.0 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.5 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| true divide **NumPy wins** | 1,024 elements | 518.2 | 543.5 | 1.05× slower |
| bitwise and **NumPy wins** | 1,024 elements | 505.4 | 527.7 | 1.04× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 490.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| bitwise or **NumPy wins** | 1,024 elements | 507.0 | 527.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,860.0 | 7,040.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,300.0 | 20,750.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,000.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 5,500.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 5,500.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,840.0 | 10,000.0 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,600.0 | 1.01× slower |
| operator.xor **NumPy wins** | 1,024 elements | 512.1 | 519.0 | 1.01× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 512.7 | 518.5 | 1.01× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 523.3 | 528.8 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,859.9 | 6,918.3 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,866.1 | 6,922.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.8 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 447.0 | 448.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.5 | 1.00× slower |
| bitwise not **NumPy wins** | 1,024 elements | 448.0 | 448.8 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.1 | 14,500.1 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 2,200.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 14,000.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| arcsinh | 1,024 elements | 6,730.5 | 6,728.5 | 1.00× faster |
| log10 | 1,024 elements | 4,764.5 | 4,747.0 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 10,080.0 | 1.01× faster |
| logical or | 1,024 elements | 1,045.6 | 1,036.9 | 1.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 523.5 | 519.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 11,100.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 7,090.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,200.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 14,700.0 | 1.01× faster |
| invert | 1,024 elements | 455.2 | 448.7 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 462.1 | 454.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| integer greater equal | 1,024 elements, int64 | 468.8 | 460.7 | 1.02× faster |
| integer less equal | 1,024 elements, int64 | 463.5 | 455.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| integer less | 1,024 elements, int64 | 472.7 | 462.8 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 6,930.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| integer greater | 1,024 elements, int64 | 466.2 | 455.5 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 6,050.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 198.7 | 193.6 | 1.03× faster |
| arctan2 | 1,024 elements | 8,705.2 | 8,481.5 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,215.0 | 5,080.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,100.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,150.0 | 8,900.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 4,370.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,370.0 | 11,035.0 | 1.03× faster |
| arccos | 1,024 elements | 4,270.9 | 4,136.3 | 1.03× faster |
| around.decimals | 1,024 elements | 2,201.5 | 2,131.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,900.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,510.0 | 5,330.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 4,390.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,700.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,533.5 | 55,482.0 | 1.04× faster |
| sinh | 1,024 elements | 4,945.5 | 4,764.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,400.0 | 4,230.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 4,560.0 | 4,360.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| Output reuse: cos | 512 × 3, float64 | 4,210.0 | 4,020.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.0 | 6,300.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 5,000.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 3,090.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 4,640.0 | 4,410.0 | 1.05× faster |
| ptp | 1,024 elements | 1,757.5 | 1,666.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,000.0 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,255.5 | 4,030.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,450.0 | 8,000.0 | 1.06× faster |
| integer operator.invert | 1,024 elements, int64 | 466.4 | 440.4 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 5,000.0 | 1.06× faster |
| arctan | 1,024 elements | 3,616.5 | 3,399.5 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 10,900.0 | 1.06× faster |
| round.decimals | 1,024 elements | 2,262.5 | 2,125.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 9,000.0 | 1.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,750.0 | 1.07× faster |
| in-place left shift | 1,024 elements | 800.0 | 750.0 | 1.07× faster |
| sin | 1,024 elements | 4,144.9 | 3,881.9 | 1.07× faster |
| Array method: tobytes | 3 elements | 83.7 | 78.2 | 1.07× faster |
| tan | 1,024 elements | 3,733.1 | 3,486.4 | 1.07× faster |
| log | 1,024 elements | 3,160.0 | 2,948.0 | 1.07× faster |
| integer operator.greater equal | 1,024 elements, int64 | 477.3 | 445.1 | 1.07× faster |
| Array method: tolist | 3 elements | 104.2 | 97.1 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 474.0 | 440.3 | 1.08× faster |
| log2 | 1,024 elements | 3,157.0 | 2,932.5 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 476.8 | 442.6 | 1.08× faster |
| sin out | 512 elements | 2,760.0 | 2,560.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 6,300.0 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 479.1 | 442.9 | 1.08× faster |
| expm1 | 1,024 elements | 2,992.0 | 2,762.0 | 1.08× faster |
| cos | 1,024 elements | 2,865.7 | 2,636.8 | 1.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,360.0 | 2,170.0 | 1.09× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,690.0 | 1,550.0 | 1.09× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 550.0 | 1.09× faster |
| integer not equal | 1,024 elements, int64 | 498.4 | 455.7 | 1.09× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,900.0 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 4,800.0 | 1.10× faster |
| integer operator.greater | 1,024 elements, int64 | 489.5 | 441.7 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 215.3 | 192.8 | 1.12× faster |
| exp | 1,024 elements | 2,344.5 | 2,099.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,736.0 | 45,394.5 | 1.12× faster |
| log1p | 1,024 elements | 5,208.5 | 4,650.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,453.8 | 1,284.1 | 1.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 2,100.0 | 1.14× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,550.0 | 3,100.0 | 1.15× faster |
| integer operator.not equal | 1,024 elements, int64 | 505.4 | 440.8 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,744.5 | 10,174.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 173.5 | 150.0 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,450.0 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 370.0 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| sign | 1,024 elements | 977.1 | 837.3 | 1.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,400.0 | 1.18× faster |
| Array method: transpose | 3 elements | 175.0 | 148.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.5 | 137.0 | 1.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,650.0 | 2,230.0 | 1.19× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,250.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,325.0 | 2,760.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 4,300.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.0 | 100.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,540.0 | 3,750.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| hypot | 1,024 elements | 3,096.9 | 2,545.3 | 1.22× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 1,150.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 4,300.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 330.0 | 1.24× faster |
| amin | 1,024 elements | 1,013.5 | 815.3 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,225.0 | 20,150.0 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,275.0 | 2,615.0 | 1.25× faster |
| amax | 1,024 elements | 1,024.5 | 816.5 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 20,130.0 | 1.26× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 370.0 | 1.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 100.7 | 79.5 | 1.27× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 260.0 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| Array method: ravel | 3 elements | 100.7 | 79.2 | 1.27× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 290.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,850.0 | 20,100.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,900.0 | 20,095.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,333.5 | 39,791.0 | 1.29× faster |
| Array method: prod | 1,024 elements | 1,729.5 | 1,337.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,850.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 1,500.0 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,800.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,920.0 | 35,904.5 | 1.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,640.0 | 1,250.0 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 925.0 | 700.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,680.0 | 20,160.0 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,855.0 | 20,150.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,040.0 | 4,510.0 | 1.34× faster |
| clip | 1,024 elements | 1,988.8 | 1,483.9 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,070.0 | 4,520.0 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,050.0 | 20,120.0 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,880.0 | 11,765.0 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 10,000.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,275.0 | 5,370.0 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,550.0 | 10,000.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,250.0 | 20,110.0 | 1.36× faster |
| bincount | 1,024 elements | 1,574.5 | 1,161.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 280.0 | 1.36× faster |
| frombuffer.writable | 1,024 elements | 167.0 | 123.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,377.2 | 1,013.6 | 1.36× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,250.0 | 1.36× faster |
| fromiter | 1,024 elements | 14,141.0 | 10,395.5 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 9,700.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 9,700.0 | 1.36× faster |
| frombuffer.writable | 3 elements | 167.0 | 122.5 | 1.36× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| Array method: reshape | 1,024 elements | 151.1 | 110.3 | 1.37× faster |
| pow | 3 elements | 290.1 | 211.3 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| float64 | scalar 1,024 | 108.0 | 78.5 | 1.38× faster |
| power | 3 elements | 290.6 | 211.2 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,005.0 | 11,490.0 | 1.39× faster |
| float64 | scalar 3 | 109.5 | 78.5 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 730.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| frombuffer | 3 elements | 169.5 | 121.0 | 1.40× faster |
| subtract | 3 elements | 266.3 | 189.9 | 1.40× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 235.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| multiply | 3 elements | 269.6 | 190.6 | 1.41× faster |
| frombuffer | 1,024 elements | 170.5 | 120.5 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 600.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 530.4 | 374.0 | 1.42× faster |
| add | 3 elements | 267.6 | 188.4 | 1.42× faster |
| less | 1,024 elements | 617.8 | 434.9 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,060.0 | 11,305.0 | 1.42× faster |
| mod | 3 elements | 288.6 | 201.4 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,490.0 | 3,130.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: log2 | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 9,300.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 9,000.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 9,000.0 | 1.44× faster |
| count nonzero | 1,024 elements | 594.0 | 411.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 2,000.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| remainder | 3 elements | 292.4 | 200.9 | 1.46× faster |
| zeros | 1,024 elements | 245.9 | 168.9 | 1.46× faster |
| integer maximum | 1,024 elements, int64 | 540.5 | 370.7 | 1.46× faster |
| isneginf | 1,024 elements | 1,347.0 | 922.0 | 1.46× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| mod | 1,024 elements | 7,527.1 | 5,124.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,700.0 | 9,300.0 | 1.47× faster |
| remainder | 1,024 elements | 7,516.4 | 5,101.3 | 1.47× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 760.0 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 8,900.0 | 1.48× faster |
| sqrt | 1,024 elements | 645.6 | 431.2 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 600.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 600.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,284.7 | 1,519.3 | 1.50× faster |
| random.seed | seed value | 1,435.0 | 954.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,050.0 | 1.51× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.0 | 670.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 8,800.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| nvarray | 3 elements | 134.7 | 88.3 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,150.0 | 8,600.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 340.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| nvarray | 1,024 elements | 246.5 | 160.9 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| interp | 1,024 elements | 4,849.5 | 3,159.0 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,455.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,750.0 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| floor divide | 3 elements | 289.8 | 187.2 | 1.55× faster |
| zeros | 3 elements | 134.7 | 86.8 | 1.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,360.0 | 1,520.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Array method: reshape | 3 elements | 151.0 | 96.9 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| argmax | 1,024 elements | 1,220.5 | 773.5 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| sqrt out | 512 elements | 475.0 | 300.0 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| ceil | 1,024 elements | 436.6 | 275.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,715.0 | 16,140.5 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 8,200.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| empty | 3 elements | 135.0 | 84.3 | 1.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 660.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,841.5 | 2,385.5 | 1.61× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,885.0 | 1,170.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,700.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Output reuse: rint | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 7,800.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 7,800.0 | 1.63× faster |
| not equal | 1,024 elements | 616.3 | 378.4 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 8,100.0 | 1.63× faster |
| 3D vector subtraction | pre-existing rows | 284.0 | 174.1 | 1.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 300.0 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| greater equal | 1,024 elements | 614.7 | 375.5 | 1.64× faster |
| squeeze | 1 × 3 | 257.5 | 157.0 | 1.64× faster |
| greater | 1,024 elements | 617.6 | 376.3 | 1.64× faster |
| floor | 1,024 elements | 455.9 | 277.7 | 1.64× faster |
| divide | 3 elements | 265.7 | 161.8 | 1.64× faster |
| less equal | 1,024 elements | 617.0 | 375.6 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| equal | 1,024 elements | 619.4 | 376.1 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.5 | 169.8 | 1.65× faster |
| true divide | 3 elements | 267.2 | 161.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,450.0 | 1.66× faster |
| 3D vector component-wise multiplication | pre-existing rows | 285.1 | 172.1 | 1.66× faster |
| trunc | 3 elements | 274.5 | 165.5 | 1.66× faster |
| prod | 1,024 elements | 2,189.0 | 1,316.0 | 1.66× faster |
| ndim | 1,024 elements | 159.0 | 95.5 | 1.66× faster |
| 3D vector addition | pre-existing rows | 286.6 | 172.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 999.9 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| ndim | 3 elements | 160.0 | 96.0 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 286.8 | 171.9 | 1.67× faster |
| negative | 1,024 elements | 443.5 | 265.7 | 1.67× faster |
| fromiter | 3 elements | 411.0 | 246.0 | 1.67× faster |
| absolute | 1,024 elements | 446.5 | 266.0 | 1.68× faster |
| 2D vector addition | pre-existing rows | 285.2 | 169.4 | 1.68× faster |
| vecdot | 1,024 elements | 911.0 | 541.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| square | 3 elements | 277.0 | 164.0 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| abs | 1,024 elements | 450.1 | 265.2 | 1.70× faster |
| array | 3 elements | 235.7 | 138.3 | 1.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.8 | 148.3 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,560.0 | 7,360.0 | 1.71× faster |
| concatenate | 3 elements | 466.0 | 273.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 5,950.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| subtract | 1,024 elements | 504.4 | 293.4 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,100.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,900.0 | 1.73× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| empty | 1,024 elements | 158.3 | 91.3 | 1.73× faster |
| sin out | 8 elements | 295.0 | 170.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 6,100.0 | 1.74× faster |
| add | 1,024 elements | 515.6 | 296.2 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 505.0 | 290.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,725.0 | 17,060.0 | 1.74× faster |
| Array protocol: unpickle | 3 int64 elements | 2,023.3 | 1,161.1 | 1.74× faster |
| multiply | 1,024 elements | 512.6 | 293.7 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Array method: copy | 3 elements | 172.0 | 98.2 | 1.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 740.0 | 1.76× faster |
| copysign | 3 elements | 298.5 | 169.5 | 1.76× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| flip | 1,024 elements | 358.5 | 203.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 400.0 | 1.77× faster |
| atleast 1d | 3 elements | 235.5 | 132.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,330.0 | 17,060.0 | 1.78× faster |
| rad2deg | 3 elements | 241.6 | 135.5 | 1.78× faster |
| atleast 1d | 1,024 elements | 235.5 | 132.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| flip | 3 elements | 362.5 | 202.5 | 1.79× faster |
| degrees | 3 elements | 242.6 | 135.3 | 1.79× faster |
| var | 1,024 elements | 5,983.5 | 3,331.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Array method: flatten | 3 elements | 179.1 | 99.5 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,440.0 | 800.0 | 1.80× faster |
| fabs | 3 elements | 279.0 | 155.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 6,600.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,800.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 6,000.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| integer floor divide | 3 elements, int64 | 265.9 | 146.1 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| var | 3 elements | 5,228.5 | 2,869.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.0 | 580.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| arcsinh | 3 elements | 296.0 | 161.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| radians | 3 elements | 245.1 | 133.5 | 1.84× faster |
| deg2rad | 3 elements | 244.9 | 133.0 | 1.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,095.0 | 8,740.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 255.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| size | 3 elements | 186.0 | 100.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 5,700.0 | 1.85× faster |
| fmin | 3 elements | 313.0 | 169.0 | 1.85× faster |
| ones | 1,024 elements | 777.8 | 419.7 | 1.85× faster |
| fmax | 3 elements | 311.5 | 168.0 | 1.85× faster |
| Arguments: searchsorted right | 512 elements | 705.0 | 380.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| isposinf | 1,024 elements | 1,711.0 | 921.0 | 1.86× faster |
| diagonal | 1 × 3 | 484.0 | 260.5 | 1.86× faster |
| square | 1,024 elements | 461.0 | 248.0 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 465.0 | 250.0 | 1.86× faster |
| size | 1,024 elements | 186.0 | 100.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| arange | 1,024 elements | 501.4 | 267.6 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,650.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| empty like | 3 elements | 231.0 | 122.5 | 1.89× faster |
| sinh | 3 elements | 292.5 | 155.0 | 1.89× faster |
| logical xor | 3 elements | 264.7 | 139.8 | 1.89× faster |
| diagonal | 32 × 32 | 491.5 | 259.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| integer equal | 3 elements, int64 | 267.1 | 140.5 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| integer greater | 3 elements, int64 | 267.1 | 140.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,400.0 | 4,400.0 | 1.91× faster |
| unique: return counts | 512 elements | 7,415.0 | 3,880.0 | 1.91× faster |
| integer greater equal | 3 elements, int64 | 268.9 | 140.2 | 1.92× faster |
| integer mod | 3 elements, int64 | 265.4 | 138.2 | 1.92× faster |
| integer power | 3 elements, int64 | 268.4 | 139.7 | 1.92× faster |
| integer less | 3 elements, int64 | 270.8 | 140.9 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| rint | 3 elements | 275.0 | 143.0 | 1.92× faster |
| integer less equal | 3 elements, int64 | 270.7 | 140.6 | 1.93× faster |
| isscalar | 1,024 elements | 433.5 | 225.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: less | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 3D vector component-wise division | pre-existing rows | 279.6 | 144.4 | 1.94× faster |
| unique | 1,024 elements | 12,581.0 | 6,489.2 | 1.94× faster |
| integer pow | 3 elements, int64 | 270.7 | 139.4 | 1.94× faster |
| fmin.different | 3 elements | 279.0 | 143.5 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| less | 3 elements | 273.8 | 140.8 | 1.94× faster |
| left shift | 3 elements | 265.1 | 136.3 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| integer remainder | 3 elements, int64 | 268.6 | 137.9 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 760.0 | 390.0 | 1.95× faster |
| integer add | 1,024 elements, int64 | 492.0 | 252.3 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,580.0 | 810.0 | 1.95× faster |
| bitwise and | 3 elements | 267.6 | 136.8 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,365.0 | 17,050.0 | 1.96× faster |
| logical or | 3 elements | 275.8 | 140.9 | 1.96× faster |
| integer not equal | 3 elements, int64 | 276.5 | 141.2 | 1.96× faster |
| 2D vector component-wise division | pre-existing rows | 277.9 | 141.7 | 1.96× faster |
| less equal | 3 elements | 275.6 | 140.4 | 1.96× faster |
| right shift | 3 elements | 266.1 | 135.5 | 1.96× faster |
| arctan2 | 3 elements | 287.1 | 146.1 | 1.97× faster |
| not equal | 3 elements | 274.8 | 139.8 | 1.97× faster |
| equal | 3 elements | 276.0 | 140.4 | 1.97× faster |
| greater | 3 elements | 276.6 | 140.7 | 1.97× faster |
| log1p | 3 elements | 293.0 | 149.0 | 1.97× faster |
| bitwise xor | 3 elements | 273.2 | 138.6 | 1.97× faster |
| operator.divmod | 3 elements | 595.9 | 302.1 | 1.97× faster |
| isscalar | 3 elements | 431.5 | 218.5 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,110.0 | 9,170.0 | 1.97× faster |
| full | 1,024 elements | 711.0 | 360.0 | 1.97× faster |
| arctan | 3 elements | 292.5 | 148.0 | 1.98× faster |
| bincount | 3 elements | 285.0 | 144.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,700.0 | 17,010.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,550.0 | 2,800.0 | 1.98× faster |
| Array method: copy | 1,024 elements | 362.8 | 182.6 | 1.99× faster |
| greater equal | 3 elements | 278.4 | 139.5 | 2.00× faster |
| exp | 3 elements | 283.5 | 142.0 | 2.00× faster |
| arcsin | 3 elements | 296.5 | 148.5 | 2.00× faster |
| integer subtract | 1,024 elements, int64 | 501.0 | 250.9 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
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
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| bitwise or | 3 elements | 271.8 | 135.8 | 2.00× faster |
| expm1 | 3 elements | 290.0 | 144.5 | 2.01× faster |
| integer add | 3 elements, int64 | 268.2 | 133.4 | 2.01× faster |
| integer multiply | 3 elements, int64 | 266.9 | 132.5 | 2.01× faster |
| integer divmod | 3 elements, int64 | 578.0 | 285.5 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,490.0 | 1,720.0 | 2.03× faster |
| nanmax | 1,024 elements, finite/NaN | 1,884.0 | 928.0 | 2.03× faster |
| nanmin | 1,024 elements, finite/NaN | 1,883.0 | 927.5 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| integer subtract | 3 elements, int64 | 268.0 | 131.8 | 2.03× faster |
| integer pow | 1,024 elements, int64 | 1,322.4 | 650.3 | 2.03× faster |
| integer power | 1,024 elements, int64 | 1,322.9 | 650.4 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 285.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,700.0 | 2,800.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| argmin | 1,024 elements | 1,228.5 | 601.5 | 2.04× faster |
| where | 1,024 elements | 1,150.7 | 563.1 | 2.04× faster |
| log | 3 elements | 278.5 | 136.0 | 2.05× faster |
| log10 | 3 elements | 293.5 | 143.0 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 190.0 | 2.05× faster |
| signbit | 3 elements | 278.5 | 135.5 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,515.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 7,800.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 7,700.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 5,000.0 | 2.08× faster |
| Array method: astype | 3 elements | 230.8 | 110.8 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| squeeze | 1 × 16 × 64 | 254.5 | 122.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 3,940.0 | 2.09× faster |
| log2 | 3 elements | 289.0 | 138.5 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,650.0 | 7,500.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 7,500.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,650.0 | 7,500.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 7,650.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 7,600.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,620.0 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,338.7 | 635.7 | 2.11× faster |
| isnan | 3 elements | 283.5 | 134.5 | 2.11× faster |
| repeat | 1,024 elements | 1,737.5 | 822.0 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 610.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 7,400.0 | 2.11× faster |
| Array method: flatten | 1,024 elements | 391.0 | 184.7 | 2.12× faster |
| isinf | 3 elements | 280.5 | 132.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,900.0 | 2.12× faster |
| atleast 2d | 3 elements | 405.5 | 191.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| ceil | 3 elements | 244.8 | 115.2 | 2.12× faster |
| linspace: dtype=float64 | 512 samples | 3,550.0 | 1,670.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 3,288.6 | 1,545.5 | 2.13× faster |
| isfinite | 3 elements | 285.5 | 134.0 | 2.13× faster |
| floor | 3 elements | 246.1 | 115.3 | 2.13× faster |
| concatenate | 1,024 elements | 985.0 | 460.5 | 2.14× faster |
| logical and | 3 elements | 276.6 | 129.3 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,970.0 | 1,385.0 | 2.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,540.0 | 1,180.0 | 2.15× faster |
| operator.floordiv | 3 elements | 281.5 | 130.6 | 2.16× faster |
| hypot | 3 elements | 273.1 | 126.6 | 2.16× faster |
| full like | 1,024 elements | 866.5 | 401.0 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 510.9 | 236.1 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| atleast 2d | 1,024 elements | 414.0 | 191.0 | 2.17× faster |
| round.decimals | 3 elements | 1,552.5 | 715.5 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 801.1 | 368.7 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 514.4 | 236.6 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 540.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 799.9 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,060.0 | 940.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 4,210.0 | 2.21× faster |
| shape | 3 elements | 173.0 | 78.0 | 2.22× faster |
| Output reuse: add | 512 × 3, float64 | 655.0 | 295.0 | 2.22× faster |
| shape | 1,024 elements | 173.5 | 78.0 | 2.22× faster |
| around.decimals | 3 elements | 1,609.0 | 722.0 | 2.23× faster |
| maximum | 3 elements | 270.5 | 121.3 | 2.23× faster |
| normalize | 1,024 elements | 2,013.6 | 901.3 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| result type | 1,024 elements | 152.0 | 68.0 | 2.24× faster |
| result type | 3 elements | 151.8 | 67.9 | 2.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| Output reuse: round | 8 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| minimum | 3 elements | 272.0 | 121.2 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| operator.left shift | 3 elements | 282.4 | 125.5 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 399.9 | 2.25× faster |
| operator.xor | 3 elements | 281.4 | 125.0 | 2.25× faster |
| arange | 3 elements | 303.3 | 134.6 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| operator.right shift | 3 elements | 283.0 | 124.8 | 2.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,430.0 | 1,070.0 | 2.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 286.9 | 125.8 | 2.28× faster |
| arccos | 3 elements | 251.0 | 110.0 | 2.28× faster |
| copy | 3 elements | 350.5 | 153.5 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 285.3 | 124.9 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| linalg.norm | 1,024 elements | 1,268.6 | 552.6 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 287.6 | 125.2 | 2.30× faster |
| positive | 3 elements | 246.5 | 107.2 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 287.7 | 125.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 289.7 | 125.8 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 287.7 | 124.9 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| integer positive | 3 elements, int64 | 243.5 | 105.6 | 2.31× faster |
| integer operator.multiply | 1,024 elements, int64 | 814.4 | 353.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 287.1 | 124.4 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 995.0 | 430.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 246.3 | 106.4 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.8 | 124.6 | 2.32× faster |
| bitwise invert | 3 elements | 243.9 | 105.2 | 2.32× faster |
| sin | 3 elements | 250.6 | 107.8 | 2.32× faster |
| bitwise not | 3 elements | 244.7 | 105.1 | 2.33× faster |
| cos | 3 elements | 246.0 | 105.6 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 293.2 | 125.7 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| invert | 3 elements | 245.7 | 105.2 | 2.34× faster |
| copy | 1,024 elements | 546.5 | 233.5 | 2.34× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.5 | 129.5 | 2.34× faster |
| tan | 3 elements | 254.3 | 108.4 | 2.35× faster |
| count nonzero | 3 elements | 232.5 | 99.0 | 2.35× faster |
| transpose | 1 × 3 | 289.0 | 123.0 | 2.35× faster |
| logical not | 3 elements | 247.1 | 105.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,650.0 | 699.9 | 2.36× faster |
| transpose | 16 × 64 | 289.0 | 122.5 | 2.36× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Arguments: interp period | 512 elements | 11,155.0 | 4,715.0 | 2.37× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 446.7 | 188.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| ones like | 1,024 elements | 1,057.0 | 444.5 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 289.0 | 121.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,600.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 245.0 | 102.7 | 2.39× faster |
| integer minimum | 3 elements, int64 | 265.4 | 111.2 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,340.0 | 560.0 | 2.39× faster |
| sign | 3 elements | 249.1 | 103.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| integer maximum | 3 elements, int64 | 265.1 | 110.3 | 2.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,350.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 6,550.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,300.0 | 2.41× faster |
| integer operator.subtract | 3 elements, int64 | 283.4 | 117.2 | 2.42× faster |
| integer operator.multiply | 3 elements, int64 | 283.1 | 116.9 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 457.1 | 188.7 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 284.1 | 117.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 780.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,500.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| integer absolute | 3 elements, int64 | 250.8 | 102.8 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 415.0 | 170.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,250.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 7,000.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.negative | 1,024 elements, int64 | 457.4 | 185.9 | 2.46× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| unravel index | 3 elements | 531.0 | 215.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 134.0 | 2.47× faster |
| Array method: all | 1,024 elements | 1,193.2 | 482.0 | 2.48× faster |
| abs | 3 elements | 247.3 | 99.8 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 247.4 | 99.8 | 2.48× faster |
| absolute | 3 elements | 247.6 | 99.8 | 2.48× faster |
| array equal | 1,024 elements | 1,389.0 | 557.5 | 2.49× faster |
| sqrt | 3 elements | 239.0 | 95.9 | 2.49× faster |
| indices | 32 × 32 | 2,486.5 | 997.5 | 2.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 247.9 | 99.1 | 2.50× faster |
| linspace: retstep=True | 512 samples | 3,340.0 | 1,330.0 | 2.51× faster |
| array equiv | 1,024 elements | 1,570.0 | 625.0 | 2.51× faster |
| negative | 3 elements | 247.5 | 98.4 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 270.0 | 2.52× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| take | 1,024 elements | 2,464.0 | 968.0 | 2.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,700.0 | 2.56× faster |
| nonzero | 3 elements | 405.5 | 158.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,540.0 | 2,935.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| fliplr | 3 elements | 276.5 | 107.5 | 2.57× faster |
| column stack | 1,024 elements | 2,342.5 | 908.0 | 2.58× faster |
| fliplr | 1,024 elements | 281.5 | 108.0 | 2.61× faster |
| integer operator.positive | 1,024 elements, int64 | 471.0 | 180.5 | 2.61× faster |
| bool | scalar 3 | 201.0 | 77.0 | 2.61× faster |
| linspace: dtype=bool | 512 samples | 4,000.0 | 1,530.0 | 2.61× faster |
| bool | scalar 1,024 | 200.0 | 76.5 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 259.2 | 98.9 | 2.62× faster |
| frombuffer.offset | 3 elements | 349.5 | 133.0 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 259.7 | 98.8 | 2.63× faster |
| isclose | 1,024 elements | 11,328.0 | 4,308.0 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,610.0 | 610.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,428.0 | 7,349.3 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 425.0 | 160.0 | 2.66× faster |
| linspace: dtype=int64 | 512 samples | 4,330.0 | 1,630.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 258.6 | 96.7 | 2.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,155.0 | 4,530.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,917.0 | 7,422.2 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 4,250.0 | 1,580.0 | 2.69× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.invert | 3 elements, int64 | 260.0 | 96.4 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 266.8 | 98.7 | 2.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| reshape | 1,024 elements | 462.5 | 170.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,350.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,550.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,400.0 | 2.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 655.0 | 240.0 | 2.73× faster |
| Output reuse: var | 512 × 3, float64 | 13,500.0 | 4,935.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,500.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,750.0 | 2.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,250.0 | 4,100.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 261.6 | 94.3 | 2.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| Array method: min | 3 elements | 415.2 | 149.6 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,670.0 | 600.0 | 2.78× faster |
| diag | 32 elements | 1,001.5 | 358.5 | 2.79× faster |
| Array method: max | 3 elements | 421.0 | 150.2 | 2.80× faster |
| integer true divide | 1,024 elements, int64 | 1,766.2 | 629.7 | 2.80× faster |
| integer divide | 1,024 elements, int64 | 1,769.1 | 630.7 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,590.0 | 560.0 | 2.84× faster |
| Arguments: var correction | 512 × 3, float64 | 13,580.0 | 4,780.0 | 2.84× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,800.0 | 2.84× faster |
| Output reuse: argmax | 8 × 3, float64 | 655.0 | 230.0 | 2.85× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,590.0 | 4,770.0 | 2.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,695.0 | 4,795.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| matmul | 1,024 elements | 925.5 | 323.8 | 2.86× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,700.0 | 4,790.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,450.0 | 2,600.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| divmod | 3 elements | 625.1 | 217.7 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| array equiv | 3 elements | 1,128.0 | 392.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| Array method: prod | 3 elements | 469.5 | 163.0 | 2.88× faster |
| outer | 1,024 elements | 7,133.5 | 2,462.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,050.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,310.0 | 450.0 | 2.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,783.3 | 612.3 | 2.91× faster |
| squared distance | 1,024 elements | 1,439.3 | 493.7 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Array method: any | 3 elements | 784.5 | 267.5 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 350.0 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,450.0 | 3,888.5 | 2.94× faster |
| unravel index | 1,024 elements | 2,040.0 | 691.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,050.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,300.0 | 440.0 | 2.95× faster |
| Output reuse: std | 512 × 3, float64 | 14,095.0 | 4,770.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 267.5 | 90.5 | 2.96× faster |
| Arguments: searchsorted right | 8 elements | 680.0 | 230.0 | 2.96× faster |
| allclose | 1,024 elements | 12,500.0 | 4,221.5 | 2.96× faster |
| sort | 3 elements, non-monotonic | 612.5 | 206.0 | 2.97× faster |
| Array method: sum | 1,024 elements | 619.2 | 208.1 | 2.98× faster |
| 3D vector negation | pre-existing rows | 267.8 | 89.5 | 2.99× faster |
| array equal | 3 elements | 963.5 | 322.0 | 2.99× faster |
| 2D vector negation | pre-existing rows | 265.6 | 88.6 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 2,050.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,020.0 | 1,340.0 | 3.00× faster |
| int64 | scalar 3 | 229.5 | 76.5 | 3.00× faster |
| int64 | scalar 1,024 | 229.5 | 76.5 | 3.00× faster |
| diag | 3 elements | 786.0 | 261.0 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 250.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| intp | scalar 3 | 229.0 | 75.0 | 3.05× faster |
| intp | scalar 1,024 | 229.0 | 75.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 457.5 | 149.8 | 3.05× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 265.0 | 3.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,250.0 | 3.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,110.0 | 1,340.0 | 3.07× faster |
| linspace: endpoint=False | 512 samples | 3,100.0 | 1,010.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Arguments: std correction | 512 × 3, float64 | 14,205.0 | 4,620.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 578.8 | 188.1 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 760.0 | 3.08× faster |
| reshape | 3 elements | 480.5 | 156.0 | 3.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 580.8 | 188.2 | 3.09× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,245.0 | 4,615.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,290.0 | 4,620.0 | 3.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 990.0 | 320.0 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,415.0 | 780.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 581.4 | 186.9 | 3.11× faster |
| vstack | 1,024 elements | 1,988.5 | 639.0 | 3.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 583.7 | 187.0 | 3.12× faster |
| column stack | 3 elements | 1,320.5 | 422.5 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| vstack | 3 elements | 1,392.0 | 442.0 | 3.15× faster |
| eye | 32 × 32 | 1,082.0 | 343.5 | 3.15× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 588.0 | 186.5 | 3.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 950.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 300.0 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,480.0 | 3.18× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 1,170.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 600.2 | 188.6 | 3.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 609.8 | 190.8 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,600.0 | 500.0 | 3.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 608.1 | 189.6 | 3.21× faster |
| Array method: astype | 1,024 elements | 686.4 | 214.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 745.0 | 3.21× faster |
| 2D vector addition | indexed row, tuple as left operand | 593.3 | 184.8 | 3.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 610.0 | 3.22× faster |
| eye | 2 × 2 | 782.5 | 242.0 | 3.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 611.4 | 188.6 | 3.24× faster |
| random.rand | 3 elements | 446.0 | 137.5 | 3.24× faster |
| diff | 1,024 elements | 1,613.0 | 497.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 606.3 | 186.7 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,360.0 | 3.25× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,740.0 | 535.0 | 3.25× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 614.0 | 188.5 | 3.26× faster |
| determinant | 32 × 32 | 6,405.1 | 1,961.1 | 3.27× faster |
| matmul | 3 elements | 512.1 | 156.6 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 600.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 582.8 | 177.4 | 3.29× faster |
| linalg.det | 32 × 32 | 6,422.1 | 1,946.7 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 593.8 | 179.3 | 3.31× faster |
| operator.matmul | 1,024 elements | 954.5 | 287.5 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 400.4 | 120.3 | 3.33× faster |
| trace | 32 × 32 | 779.0 | 234.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 602.3 | 180.2 | 3.34× faster |
| Arguments: unique equal nan | 512 elements | 7,980.0 | 2,380.0 | 3.35× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 607.0 | 181.0 | 3.35× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 570.0 | 3.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,460.0 | 730.0 | 3.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 480.0 | 3.38× faster |
| 2D vector addition | existing row, tuple as right operand | 462.9 | 136.8 | 3.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 848.0 | 249.5 | 3.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 466.3 | 137.1 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as right operand | 473.3 | 138.5 | 3.42× faster |
| cumprod | 1,024 elements | 4,350.9 | 1,272.7 | 3.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 690.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 470.1 | 137.3 | 3.42× faster |
| 2D vector addition | existing row, tuple as left operand | 465.2 | 135.7 | 3.43× faster |
| broadcast arrays | 3 elements | 850.5 | 248.0 | 3.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 474.0 | 136.6 | 3.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,230.0 | 3.47× faster |
| trace | 1 × 3 | 765.0 | 220.0 | 3.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 699.9 | 200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,330.0 | 380.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| 3D vector addition | existing row, tuple as right operand | 484.3 | 138.2 | 3.50× faster |
| stack | 1,024 elements | 1,884.7 | 537.8 | 3.50× faster |
| 3D vector addition | existing row, tuple as left operand | 481.2 | 137.2 | 3.51× faster |
| rollaxis | 1 × 3 | 525.0 | 149.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,360.0 | 1,520.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 470.0 | 3.53× faster |
| diff | 3 elements | 1,375.0 | 387.5 | 3.55× faster |
| inner | 1,024 elements | 990.0 | 279.0 | 3.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 492.7 | 138.8 | 3.55× faster |
| 3D vector subtraction | existing row, tuple as right operand | 501.2 | 140.6 | 3.56× faster |
| empty like | 1,024 elements | 435.0 | 122.0 | 3.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,030.0 | 1,130.0 | 3.57× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 474.0 | 132.9 | 3.57× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 493.3 | 138.2 | 3.57× faster |
| 3D vector subtraction | existing row, tuple as left operand | 496.5 | 138.9 | 3.57× faster |
| rollaxis | 16 × 64 | 536.0 | 149.0 | 3.60× faster |
| positive | 1,024 elements | 677.9 | 188.4 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,170.0 | 1,990.0 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 465.9 | 129.2 | 3.61× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.0 | 1,070.0 | 3.61× faster |
| integer divide | 3 elements, int64 | 582.5 | 161.0 | 3.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 160.0 | 3.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,480.0 | 960.0 | 3.62× faster |
| integer true divide | 3 elements, int64 | 582.6 | 160.7 | 3.63× faster |
| dot | 1,024 elements | 872.4 | 240.1 | 3.63× faster |
| moveaxis | 1 × 3 | 1,742.0 | 477.5 | 3.65× faster |
| all | 1,024 elements | 1,602.9 | 437.3 | 3.67× faster |
| distance | 1,024 elements | 1,892.2 | 515.4 | 3.67× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 491.7 | 133.9 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| moveaxis | 16 × 64 | 1,754.0 | 475.5 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 502.0 | 135.9 | 3.69× faster |
| nonzero | 1,024 elements | 3,000.5 | 811.0 | 3.70× faster |
| ravel multi index | 3 elements | 668.0 | 180.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| identity | 32 × 32 | 1,399.5 | 375.0 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 305.0 | 3.74× faster |
| take | 3 elements | 660.5 | 176.5 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| rad2deg | 1,024 elements | 1,238.5 | 329.9 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| cross | 1,024 × 3 | 16,903.5 | 4,465.9 | 3.79× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 497.2 | 131.1 | 3.79× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 670.0 | 3.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,410.0 | 370.0 | 3.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,900.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,655.0 | 1,465.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 1,220.0 | 3.88× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,250.0 | 2,900.0 | 3.88× faster |
| interp.unordered | 1,024 elements | 41,518.5 | 10,702.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| flatnonzero | 3 elements | 820.0 | 211.0 | 3.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,520.0 | 1,670.0 | 3.90× faster |
| squared length | 1,024 elements | 898.5 | 230.1 | 3.90× faster |
| degrees | 1,024 elements | 1,246.4 | 319.0 | 3.91× faster |
| flatnonzero | 1,024 elements | 3,399.0 | 867.0 | 3.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,885.0 | 480.0 | 3.93× faster |
| vecdot | 3 elements | 484.0 | 123.0 | 3.93× faster |
| where | 3 elements | 522.4 | 132.4 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 220.0 | 3.95× faster |
| nansum | 1,024 elements, finite/NaN | 4,573.5 | 1,155.0 | 3.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 205.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| Array protocol: repr | 1,024 int64 elements | 16,004.0 | 3,996.4 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,590.0 | 395.0 | 4.03× faster |
| unique: return index | 512 elements | 13,415.0 | 3,320.0 | 4.04× faster |
| meshgrid | two 32-element vectors | 7,236.5 | 1,788.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,425.0 | 1,340.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| identity | 2 × 2 | 1,100.0 | 270.0 | 4.07× faster |
| integer operator.true divide | 3 elements, int64 | 588.7 | 143.9 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,490.0 | 1,340.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 650.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,415.0 | 340.0 | 4.16× faster |
| full like | 3 elements | 699.5 | 168.0 | 4.16× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 740.0 | 4.18× faster |
| stack | 3 elements | 1,423.2 | 340.2 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,760.0 | 1,130.0 | 4.21× faster |
| interp.unordered | 3 elements | 684.0 | 162.0 | 4.22× faster |
| broadcast shapes | 1,024 elements | 865.0 | 204.5 | 4.23× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,185.0 | 280.0 | 4.23× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 210.0 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 210.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,309.5 | 1,010.5 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 520.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 450.0 | 4.29× faster |
| broadcast shapes | 3 elements | 873.5 | 203.5 | 4.29× faster |
| searchsorted | 3 elements | 633.5 | 147.0 | 4.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,285.0 | 530.0 | 4.31× faster |
| std | 1,024 elements | 6,228.0 | 1,432.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| full | 3 elements | 546.0 | 125.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| operator.matmul | 3 elements | 521.0 | 117.5 | 4.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| ix  | 1,024 elements | 1,526.4 | 343.7 | 4.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 420.0 | 4.45× faster |
| interp | 3 elements | 682.0 | 152.5 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,175.0 | 6,960.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 420.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| broadcast to | 3 elements | 1,510.5 | 335.5 | 4.50× faster |
| hstack | 1,024 elements | 1,465.7 | 325.3 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 500.0 | 4.52× faster |
| broadcast to | 1,024 elements | 1,511.5 | 333.5 | 4.53× faster |
| Array method: sum | 3 elements | 409.6 | 90.3 | 4.54× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 630.0 | 4.54× faster |
| Array method: all | 3 elements | 686.9 | 151.1 | 4.55× faster |
| repeat | 3 elements | 642.5 | 141.0 | 4.56× faster |
| expand dims | 3 elements | 1,073.5 | 235.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Array method: mean | 1,024 elements | 1,677.5 | 366.5 | 4.58× faster |
| expand dims | 1,024 elements | 1,081.0 | 235.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,545.0 | 6,825.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,850.0 | 400.0 | 4.62× faster |
| ix  | 3 elements | 1,532.9 | 330.1 | 4.64× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,530.0 | 760.0 | 4.64× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,280.0 | 490.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,550.0 | 760.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,920.0 | 5,970.0 | 4.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,707.0 | 778.0 | 4.76× faster |
| argmin | 3 elements | 704.5 | 147.5 | 4.78× faster |
| Array method: any | 1,024 elements | 1,293.0 | 270.5 | 4.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,770.0 | 370.0 | 4.78× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,420.0 | 710.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,565.0 | 5,900.0 | 4.84× faster |
| argmax | 3 elements | 706.0 | 145.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,990.0 | 2,040.0 | 4.90× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,000.0 | 2,040.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 550.0 | 4.91× faster |
| fabs | 1,024 elements | 1,570.0 | 319.5 | 4.91× faster |
| array split | 1,024 elements | 4,007.5 | 814.5 | 4.92× faster |
| Array protocol: contains | 1,024 int64 elements | 1,283.8 | 259.6 | 4.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,070.0 | 610.0 | 5.03× faster |
| split | 1,024 elements | 4,444.0 | 880.5 | 5.05× faster |
| array split | 3 elements | 3,428.5 | 675.5 | 5.08× faster |
| split | 3 elements | 3,837.0 | 751.5 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 450.0 | 5.11× faster |
| inner | 3 elements | 557.0 | 108.5 | 5.13× faster |
| sum | 1,024 elements | 1,128.1 | 219.6 | 5.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,825.0 | 5,210.0 | 5.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,765.0 | 5,195.0 | 5.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| argsort | 3 elements, non-monotonic | 810.5 | 157.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 460.0 | 5.20× faster |
| around | 3 elements | 702.0 | 135.0 | 5.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 995.0 | 190.0 | 5.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,595.0 | 1,065.0 | 5.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,135.0 | 5,160.0 | 5.26× faster |
| array | 1,024 elements | 21,014.0 | 3,982.8 | 5.28× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,250.0 | 5,155.0 | 5.29× faster |
| meshgrid | two 3-element vectors | 6,573.0 | 1,241.5 | 5.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,395.0 | 450.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,975.0 | 4,680.0 | 5.34× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,190.0 | 4,680.0 | 5.38× faster |
| zeros like | 1,024 elements | 929.1 | 171.9 | 5.40× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,020.0 | 555.0 | 5.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,560.0 | 4,630.0 | 5.52× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,770.0 | 4,640.0 | 5.55× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 300.0 | 5.57× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 140.0 | 5.64× faster |
| radians | 1,024 elements | 1,238.7 | 219.5 | 5.64× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,243.9 | 219.4 | 5.67× faster |
| argwhere | 1,024 elements | 4,060.0 | 712.8 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 140.0 | 5.71× faster |
| Array method: mean | 3 elements | 1,439.5 | 248.0 | 5.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 580.0 | 5.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 150.0 | 6.00× faster |
| 2D vector cross product | pre-existing rows | 424.8 | 70.4 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 445.0 | 6.07× faster |
| round | 3 elements | 648.3 | 106.8 | 6.07× faster |
| dot | 3 elements | 439.4 | 71.9 | 6.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 160.0 | 6.13× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,450.0 | 3,480.0 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 3D vector dot product | pre-existing rows | 442.8 | 71.1 | 6.23× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 130.0 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,560.0 | 250.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D vector dot product | pre-existing rows | 442.9 | 70.7 | 6.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 140.0 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 21,100.0 | 3,320.0 | 6.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: sum | 8 × 3, float64 | 1,220.0 | 190.0 | 6.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| ones like | 3 elements | 846.0 | 129.5 | 6.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.0 | 280.0 | 6.54× faster |
| Output reuse: prod | 8 × 3, float64 | 1,180.0 | 180.0 | 6.56× faster |
| diagflat | 32 elements | 2,718.0 | 412.0 | 6.60× faster |
| prod | 3 elements | 936.0 | 141.0 | 6.64× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 405.0 | 6.69× faster |
| random.uniform | 3 elements | 1,198.5 | 179.0 | 6.70× faster |
| cumsum | 3 elements | 914.0 | 136.0 | 6.72× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| Arguments: interp period | 8 elements | 6,205.0 | 920.0 | 6.74× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 405.0 | 6.75× faster |
| ones | 3 elements | 601.4 | 88.6 | 6.79× faster |
| outer | 3 elements | 1,216.0 | 179.0 | 6.79× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,668.0 | 1,994.0 | 6.85× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 160.0 | 6.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,010.0 | 145.0 | 6.97× faster |
| unique: return index | 8 elements | 2,970.0 | 420.0 | 7.07× faster |
| any | 3 elements | 1,229.5 | 173.5 | 7.09× faster |
| mean | 1,024 elements | 1,939.5 | 273.5 | 7.09× faster |
| interp.periodic | 3 elements | 6,119.0 | 859.5 | 7.12× faster |
| tile | 1,024 elements | 2,237.0 | 314.0 | 7.12× faster |
| hstack | 3 elements | 1,022.1 | 141.7 | 7.21× faster |
| isneginf | 3 elements | 928.0 | 127.5 | 7.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 1,700.0 | 7.32× faster |
| Output reuse: any | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,715.0 | 25,260.0 | 7.39× faster |
| clip | 3 elements | 1,249.7 | 168.8 | 7.40× faster |
| linspace: dtype=int64 | 8 samples | 3,440.0 | 460.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,860.0 | 1,710.0 | 7.52× faster |
| zeros like | 3 elements | 738.3 | 98.1 | 7.53× faster |
| 3D vector squared length | pre-existing rows | 470.3 | 62.2 | 7.56× faster |
| Output reuse: all | 8 × 3, float64 | 1,260.0 | 165.0 | 7.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,570.0 | 1,645.0 | 7.64× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,140.0 | 280.0 | 7.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,630.0 | 1,650.0 | 7.65× faster |
| 2D vector squared length | pre-existing rows | 466.2 | 60.8 | 7.67× faster |
| diagflat | 3 elements | 2,419.0 | 313.5 | 7.72× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,085.0 | 140.0 | 7.75× faster |
| ptp | 3 elements | 1,493.0 | 191.0 | 7.82× faster |
| squared length | 3 elements | 499.6 | 63.3 | 7.89× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,750.0 | 1,600.0 | 7.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| cumprod | 3 elements | 840.8 | 105.1 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 140.0 | 8.07× faster |
| linspace: dtype=float64 | 8 samples | 3,040.0 | 370.0 | 8.22× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,245.0 | 150.0 | 8.30× faster |
| amin | 3 elements | 900.7 | 108.3 | 8.32× faster |
| amax | 3 elements | 908.0 | 108.6 | 8.36× faster |
| indices | 2 × 2 | 1,680.0 | 199.0 | 8.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 160.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| isposinf | 3 elements | 1,102.5 | 127.0 | 8.68× faster |
| linspace: dtype=bool | 8 samples | 3,230.0 | 360.0 | 8.97× faster |
| sum | 3 elements | 927.8 | 102.6 | 9.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 195.0 | 9.23× faster |
| Output reuse: any | 512 × 3, float64 | 4,360.0 | 470.0 | 9.28× faster |
| linspace: endpoint=False | 8 samples | 2,630.0 | 280.0 | 9.39× faster |
| linspace: retstep=True | 8 samples | 2,835.0 | 300.0 | 9.45× faster |
| roll | 1,024 elements | 4,057.5 | 429.0 | 9.46× faster |
| linspace | 1,024 elements | 3,415.7 | 354.4 | 9.64× faster |
| any | 1,024 elements | 1,687.0 | 174.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.1 | 700.0 | 9.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,360.0 | 860.0 | 9.72× faster |
| 3D vector squared distance | pre-existing rows | 732.0 | 75.3 | 9.72× faster |
| squared distance | 3 elements | 742.2 | 75.3 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: all | 512 × 3, float64 | 4,640.0 | 470.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,157.0 | 114.3 | 10.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 180.0 | 10.22× faster |
| distance | 3 elements | 1,169.4 | 114.1 | 10.25× faster |
| 2D vector distance | pre-existing rows | 1,169.4 | 112.5 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 699.9 | 10.43× faster |
| nansum | 3 elements, finite/NaN | 2,412.5 | 231.0 | 10.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,410.0 | 230.0 | 10.48× faster |
| all | 3 elements | 1,117.5 | 106.6 | 10.48× faster |
| 2D vector squared distance | pre-existing rows | 754.5 | 71.8 | 10.51× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,420.0 | 230.0 | 10.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| random.randint | 3 elements | 2,489.5 | 233.0 | 10.68× faster |
| linalg.norm | 3 elements | 845.3 | 78.6 | 10.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 250.0 | 10.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| determinant | 3 × 3 | 1,480.8 | 137.0 | 10.81× faster |
| 3D vector length (norm) | pre-existing rows | 853.3 | 78.4 | 10.88× faster |
| mean | 3 elements | 1,712.5 | 157.0 | 10.91× faster |
| linalg.det | 3 × 3 | 1,514.0 | 136.7 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 842.8 | 75.8 | 11.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| tile | 3 elements | 1,765.0 | 144.0 | 12.26× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 190.0 | 12.37× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 450.0 | 12.89× faster |
| Output reuse: var | 8 × 3, float64 | 5,570.0 | 430.0 | 12.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,700.0 | 130.0 | 13.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| unique: return counts | 8 elements | 5,100.0 | 385.0 | 13.25× faster |
| argwhere | 3 elements | 1,421.5 | 106.4 | 13.36× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,725.0 | 630.0 | 13.85× faster |
| roll | 3 elements | 3,723.5 | 268.0 | 13.89× faster |
| Output reuse: std | 8 × 3, float64 | 5,900.0 | 420.0 | 14.05× faster |
| nanmax | 3 elements, finite/NaN | 1,736.0 | 123.5 | 14.06× faster |
| normalize | 3 elements | 1,315.5 | 93.2 | 14.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,600.0 | 530.0 | 14.34× faster |
| nanmin | 3 elements, finite/NaN | 1,756.5 | 121.5 | 14.46× faster |
| 3D vector normalization | pre-existing rows | 1,349.5 | 93.0 | 14.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 190.0 | 14.63× faster |
| 2D vector normalization | pre-existing rows | 1,339.3 | 91.4 | 14.65× faster |
| unique: axis=0, return counts | 512 × 2 | 136,685.0 | 9,315.0 | 14.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,080.0 | 140.0 | 14.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,570.0 | 170.0 | 15.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| linspace | 3 elements | 2,675.1 | 173.9 | 15.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: unique equal nan | 8 elements | 4,955.0 | 310.0 | 15.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,500.0 | 400.0 | 16.25× faster |
| unique: axis=0, return index | 512 × 2 | 145,860.0 | 8,860.0 | 16.46× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,820.0 | 9,310.0 | 16.52× faster |
| Array protocol: contains | 3 int64 elements | 1,003.9 | 59.8 | 16.79× faster |
| Arguments: unique options | 8 elements | 8,735.0 | 520.0 | 16.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,850.0 | 340.0 | 17.21× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 320.0 | 17.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 350.0 | 18.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,665.0 | 300.0 | 18.88× faster |
| Arguments: std correction | 8 × 3, float64 | 5,985.0 | 305.0 | 19.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,975.0 | 300.0 | 19.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,085.0 | 305.0 | 19.95× faster |
| unique | 3 elements | 4,000.0 | 195.2 | 20.49× faster |
| std | 3 elements | 5,339.5 | 206.5 | 25.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,765.0 | 655.0 | 27.12× faster |
| isclose | 3 elements | 9,217.0 | 271.5 | 33.95× faster |
| unique: axis=0, return index | 8 × 2 | 14,555.0 | 410.0 | 35.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,085.0 | 560.0 | 35.87× faster |
| unique: axis=0, return counts | 8 × 2 | 16,520.0 | 410.0 | 40.29× faster |
| allclose | 3 elements | 9,699.5 | 179.5 | 54.04× faster |
| 3D vector cross product | pre-existing rows | 10,114.0 | 101.5 | 99.65× faster |
| cross | 3 elements | 10,181.0 | 101.7 | 100.11× faster |
| Array protocol: repr | 3 int64 elements | 11,366.5 | 86.3 | 131.71× faster |
| coplanar | 4 points | 12,731.5 | 67.0 | 190.02× faster |
| coplanar | 1,024 points | 832,989.5 | 988.5 | 842.68× faster |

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
