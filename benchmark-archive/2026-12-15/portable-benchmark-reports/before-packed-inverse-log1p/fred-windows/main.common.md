# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 13:31 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1840/1997**
Median nvarray vs NumPy: **2.18× faster** · Average nvarray vs NumPy: **3.72× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| maximum **NumPy wins** | 1,024 elements | 505.4 | 1,938.2 | 3.83× slower |
| minimum **NumPy wins** | 1,024 elements | 509.8 | 1,935.9 | 3.80× slower |
| argmin **NumPy wins** | 1,024 elements | 1,213.0 | 4,033.0 | 3.32× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 455.0 | 1,510.0 | 3.32× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 1,490.0 | 3.31× slower |
| argmax **NumPy wins** | 1,024 elements | 1,196.5 | 3,433.0 | 2.87× slower |
| Array method: max **NumPy wins** | 1,024 elements | 505.7 | 1,404.2 | 2.78× slower |
| Array method: min **NumPy wins** | 1,024 elements | 519.4 | 1,388.6 | 2.67× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,600.0 | 2.60× slower |
| fmax **NumPy wins** | 1,024 elements | 542.5 | 1,371.0 | 2.53× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,600.0 | 2.48× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,190.0 | 2.41× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,180.0 | 2.40× slower |
| fmin.different **NumPy wins** | 1,024 elements | 520.0 | 1,217.0 | 2.34× slower |
| trunc **NumPy wins** | 1,024 elements | 460.0 | 1,072.0 | 2.33× slower |
| rint **NumPy wins** | 1,024 elements | 453.5 | 1,045.5 | 2.31× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 430.0 | 980.0 | 2.28× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 970.0 | 2.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,750.0 | 2.13× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 855.0 | 1,760.0 | 2.06× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,660.0 | 2.02× slower |
| right shift **NumPy wins** | 1,024 elements | 524.4 | 1,057.1 | 2.02× slower |
| fmin **NumPy wins** | 1,024 elements | 545.0 | 1,079.5 | 1.98× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 543.0 | 1,047.1 | 1.93× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 660.0 | 1,260.0 | 1.91× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 820.0 | 1,530.0 | 1.87× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 820.0 | 1,510.0 | 1.84× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,805.0 | 1.80× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,520.0 | 1.75× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,638.0 | 16,629.5 | 1.73× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 400.0 | 690.0 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 670.0 | 1,140.0 | 1.70× slower |
| ptp **NumPy wins** | 1,024 elements | 1,650.5 | 2,772.0 | 1.68× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,833.0 | 6,427.0 | 1.68× slower |
| isinf **NumPy wins** | 1,024 elements | 434.5 | 692.5 | 1.59× slower |
| isfinite **NumPy wins** | 1,024 elements | 437.0 | 694.5 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,585.0 | 4,070.0 | 1.57× slower |
| isnan **NumPy wins** | 1,024 elements | 443.0 | 694.0 | 1.57× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,510.0 | 1.56× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,255.0 | 1.49× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,447.8 | 2,136.1 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 737.0 | 1,075.0 | 1.46× slower |
| left shift **NumPy wins** | 1,024 elements | 507.7 | 735.1 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 924.0 | 1,322.6 | 1.43× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 660.0 | 1.40× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,654.0 | 6,480.0 | 1.39× slower |
| amax **NumPy wins** | 1,024 elements | 984.9 | 1,370.2 | 1.39× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 521.6 | 724.3 | 1.39× slower |
| amin **NumPy wins** | 1,024 elements | 992.9 | 1,348.7 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 1,070.0 | 1.35× slower |
| divmod **NumPy wins** | 1,024 elements | 7,881.9 | 10,673.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,529.5 | 10,124.0 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,014.1 | 1,354.7 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,615.5 | 2,134.8 | 1.32× slower |
| divide **NumPy wins** | 1,024 elements | 493.4 | 650.0 | 1.32× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,107.0 | 10,665.0 | 1.32× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,408.9 | 1,845.5 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,404.4 | 1,839.2 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 498.1 | 648.5 | 1.30× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 11,900.0 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,800.0 | 1.28× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,431.8 | 1,823.2 | 1.27× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,700.0 | 1.27× slower |
| sign **NumPy wins** | 1,024 elements | 957.7 | 1,214.7 | 1.27× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 12,500.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,300.0 | 17,800.0 | 1.24× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,407.2 | 1,735.1 | 1.23× slower |
| round **NumPy wins** | 1,024 elements | 817.6 | 1,003.0 | 1.23× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,905.4 | 2,307.5 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,421.1 | 1,719.8 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,921.1 | 2,324.4 | 1.21× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 670.0 | 810.0 | 1.21× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,390.0 | 16,180.0 | 1.21× slower |
| logical not **NumPy wins** | 1,024 elements | 675.5 | 815.8 | 1.21× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,700.0 | 1.21× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,200.0 | 2,650.0 | 1.20× slower |
| signbit **NumPy wins** | 1,024 elements | 414.0 | 498.5 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 17,700.0 | 1.20× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 675.0 | 810.0 | 1.20× slower |
| around **NumPy wins** | 1,024 elements | 872.0 | 1,038.0 | 1.19× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 690.0 | 810.0 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,200.0 | 17,600.0 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,450.0 | 1.15× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,509.5 | 13,194.5 | 1.15× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 799.9 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,795.0 | 14,485.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,280.0 | 2,560.0 | 1.12× slower |
| sqrt **NumPy wins** | 1,024 elements | 629.7 | 704.0 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 3,400.0 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,510.0 | 13,930.0 | 1.11× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 478.2 | 527.2 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,400.0 | 1.10× slower |
| bitwise and **NumPy wins** | 1,024 elements | 481.2 | 525.9 | 1.09× slower |
| bitwise or **NumPy wins** | 1,024 elements | 483.1 | 525.8 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,900.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 14,900.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| operator.xor **NumPy wins** | 1,024 elements | 487.6 | 515.3 | 1.06× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 429.3 | 453.2 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,000.0 | 14,700.0 | 1.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 428.5 | 449.4 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 493.3 | 514.6 | 1.04× slower |
| invert **NumPy wins** | 1,024 elements | 428.9 | 446.4 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,050.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,800.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 432.2 | 449.0 | 1.04× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 495.8 | 514.4 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,830.0 | 7,040.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,800.0 | 1.03× slower |
| logical or **NumPy wins** | 1,024 elements | 1,011.8 | 1,038.1 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 445.3 | 456.8 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,700.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,820.0 | 9,990.0 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,800.0 | 14,000.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,700.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,825.9 | 6,911.7 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,835.4 | 6,909.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.9 | 1.01× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 449.6 | 453.8 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 450.4 | 453.5 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 452.1 | 453.9 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 4,719.0 | 4,726.5 | 1.00× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 453.2 | 453.7 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,200.0 | same speed |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 11,100.0 | same speed |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 499.9 | 1.00× faster |
| arcsinh | 1,024 elements | 6,725.5 | 6,723.0 | 1.00× faster |
| integer operator.invert | 1,024 elements, int64 | 443.4 | 442.9 | 1.00× faster |
| integer operator.negative | 1,024 elements, int64 | 443.8 | 443.1 | 1.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 14,600.0 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 10,090.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.9 | 51.6 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,150.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 7,080.0 | 1.01× faster |
| round.decimals | 1,024 elements | 2,139.0 | 2,117.0 | 1.01× faster |
| around.decimals | 1,024 elements | 2,117.5 | 2,095.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,200.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.7 | 194.5 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,100.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 6,920.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,665.5 | 8,479.8 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 9,000.0 | 1.02× faster |
| Array method: tolist | 3 elements | 100.6 | 98.4 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,800.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 6,030.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,800.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 5,060.0 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 4,390.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 11,030.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 5,330.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 4,360.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,800.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.4 | 78.7 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 4,030.0 | 1.03× faster |
| sinh | 1,024 elements | 4,946.0 | 4,775.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 4,410.0 | 1.04× faster |
| integer operator.equal | 1,024 elements, int64 | 455.9 | 439.5 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 475.5 | 458.2 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 4,220.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 1,560.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 206.0 | 198.3 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,750.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 4,360.0 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 431.7 | 413.4 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,800.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,230.5 | 4,036.5 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,090.0 | 1.05× faster |
| log1p | 1,024 elements | 4,871.0 | 4,645.0 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.8 | 438.2 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,050.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,000.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,450.0 | 10,900.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 4,900.0 | 1.05× faster |
| integer abs | 1,024 elements, int64 | 435.3 | 413.2 | 1.05× faster |
| integer operator.greater equal | 1,024 elements, int64 | 462.6 | 438.4 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 467.7 | 442.2 | 1.06× faster |
| arctan | 1,024 elements | 3,598.0 | 3,400.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,800.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| tan | 1,024 elements | 3,714.5 | 3,487.1 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 467.5 | 438.6 | 1.07× faster |
| sin out | 512 elements | 2,730.0 | 2,560.0 | 1.07× faster |
| log2 | 1,024 elements | 3,137.5 | 2,941.5 | 1.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,305.0 | 2,160.0 | 1.07× faster |
| log | 1,024 elements | 3,155.0 | 2,955.0 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,700.0 | 1.08× faster |
| cos | 1,024 elements | 2,845.4 | 2,623.0 | 1.08× faster |
| expm1 | 1,024 elements | 3,028.5 | 2,771.0 | 1.09× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,157.5 | 12,923.5 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,650.0 | 1.10× faster |
| integer operator.absolute | 1,024 elements, int64 | 446.2 | 405.0 | 1.10× faster |
| exp | 1,024 elements | 2,318.5 | 2,099.5 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,700.0 | 1.11× faster |
| arccos | 1,024 elements | 4,448.1 | 4,007.2 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| integer operator.not equal | 1,024 elements, int64 | 490.0 | 440.3 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,739.5 | 45,458.5 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,321.0 | 49,773.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 135.5 | 1.14× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,550.0 | 3,100.0 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 173.0 | 150.5 | 1.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.0 | 2,230.0 | 1.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,450.0 | 1.16× faster |
| Array method: transpose | 3 elements | 173.5 | 149.5 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,300.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,951.0 | 10,268.0 | 1.16× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 1,150.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 4,400.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,285.0 | 2,740.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,115.0 | 2,590.0 | 1.20× faster |
| hypot | 1,024 elements | 3,037.6 | 2,516.3 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 330.0 | 1.21× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,200.0 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,950.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,900.0 | 1.24× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 4,100.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.6 | 110.3 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,185.0 | 20,170.0 | 1.25× faster |
| count nonzero | 1,024 elements | 583.0 | 466.5 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 280.0 | 1.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,565.0 | 1,250.0 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 710.0 | 1.25× faster |
| Array method: ravel | 3 elements | 98.8 | 78.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 98.8 | 78.8 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,285.0 | 20,150.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,692.0 | 1,336.5 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 280.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,900.0 | 20,110.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,940.0 | 20,090.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 4,530.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,440.5 | 39,726.5 | 1.29× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 270.0 | 1.30× faster |
| fromiter | 1,024 elements | 13,611.0 | 10,465.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,880.0 | 4,520.0 | 1.30× faster |
| power | 3 elements | 271.4 | 208.5 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,040.0 | 5,405.0 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,782.0 | 35,871.5 | 1.30× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 230.0 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 245.0 | 1.31× faster |
| subtract | 3 elements | 248.9 | 190.3 | 1.31× faster |
| clip | 1,024 elements | 1,941.1 | 1,481.8 | 1.31× faster |
| pow | 3 elements | 274.3 | 208.9 | 1.31× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 250.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,615.0 | 20,160.0 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 740.0 | 1.32× faster |
| add | 3 elements | 250.3 | 188.9 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,805.0 | 20,150.0 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| zeros | 1,024 elements | 229.5 | 172.3 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| bincount | 1,024 elements | 1,550.5 | 1,159.5 | 1.34× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,930.0 | 20,120.0 | 1.34× faster |
| multiply | 3 elements | 252.6 | 188.7 | 1.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,380.0 | 1,030.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,356.0 | 1,011.6 | 1.34× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 9,100.0 | 1.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 8,950.0 | 1.34× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.0 | 20,110.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| nvarray | 3 elements | 119.5 | 88.1 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| mod | 3 elements | 274.3 | 200.6 | 1.37× faster |
| remainder | 3 elements | 274.4 | 200.6 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 9,700.0 | 1.37× faster |
| frombuffer.writable | 3 elements | 162.0 | 118.0 | 1.37× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| zeros | 3 elements | 120.1 | 86.9 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 9,400.0 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 9,200.0 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 9,700.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 513.4 | 368.6 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 9,400.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 515.7 | 369.8 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,645.0 | 11,170.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 8,900.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 9,300.0 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 165.0 | 117.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| empty | 3 elements | 120.6 | 85.3 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,075.0 | 760.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 9,400.0 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 690.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| Array method: reshape | 3 elements | 137.9 | 96.9 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| frombuffer | 3 elements | 165.0 | 115.5 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,445.0 | 3,110.0 | 1.43× faster |
| nvarray | 1,024 elements | 230.3 | 160.8 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,700.0 | 10,880.0 | 1.44× faster |
| frombuffer | 1,024 elements | 167.0 | 115.5 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 420.0 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,895.0 | 10,940.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| isneginf | 1,024 elements | 1,339.0 | 919.5 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 650.0 | 1.46× faster |
| mod | 1,024 elements | 7,483.2 | 5,107.7 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 300.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| floor divide | 3 elements | 279.0 | 189.3 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| remainder | 1,024 elements | 7,544.4 | 5,092.9 | 1.48× faster |
| divide | 3 elements | 243.0 | 163.4 | 1.49× faster |
| true divide | 3 elements | 242.9 | 163.2 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 750.0 | 500.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| random.seed | seed value | 1,432.0 | 952.5 | 1.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 670.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 1,510.0 | 1.51× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.8 | 173.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,550.0 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 262.7 | 173.2 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,985.0 | 2,625.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,197.6 | 1,445.9 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,600.0 | 1.52× faster |
| ceil | 1,024 elements | 427.0 | 279.9 | 1.53× faster |
| interp | 1,024 elements | 4,804.0 | 3,148.5 | 1.53× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.0 | 170.3 | 1.53× faster |
| 3D vector addition | pre-existing rows | 262.7 | 171.9 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,400.0 | 8,100.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| floor | 1,024 elements | 425.7 | 277.6 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,400.0 | 1.54× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| empty | 1,024 elements | 141.8 | 92.1 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 8,600.0 | 1.54× faster |
| 2D vector addition | pre-existing rows | 262.5 | 170.0 | 1.54× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 263.5 | 170.1 | 1.55× faster |
| multiply | 1,024 elements | 495.6 | 319.9 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,300.0 | 1.55× faster |
| fromiter | 3 elements | 382.5 | 246.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| trunc | 3 elements | 264.5 | 170.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 7,900.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 295.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,300.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 6,100.0 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,413.5 | 16,132.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| less | 1,024 elements | 595.0 | 375.5 | 1.58× faster |
| equal | 1,024 elements | 602.9 | 380.3 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,300.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| square | 3 elements | 263.0 | 165.5 | 1.59× faster |
| greater equal | 1,024 elements | 597.0 | 375.6 | 1.59× faster |
| absolute | 1,024 elements | 421.8 | 265.2 | 1.59× faster |
| not equal | 1,024 elements | 598.8 | 376.2 | 1.59× faster |
| greater | 1,024 elements | 597.7 | 375.5 | 1.59× faster |
| less equal | 1,024 elements | 600.6 | 377.2 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,150.0 | 1.59× faster |
| ndim | 1,024 elements | 151.5 | 95.0 | 1.59× faster |
| ndim | 3 elements | 152.5 | 95.5 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,110.0 | 1,320.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,400.0 | 1.61× faster |
| abs | 1,024 elements | 427.4 | 265.3 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| copysign | 3 elements | 279.0 | 172.5 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 6,400.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| array | 3 elements | 223.9 | 137.7 | 1.63× faster |
| squeeze | 1 × 3 | 246.5 | 151.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 3,400.0 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.3 | 147.8 | 1.63× faster |
| vecdot | 1,024 elements | 889.0 | 544.5 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,858.3 | 2,356.0 | 1.64× faster |
| negative | 1,024 elements | 430.4 | 262.8 | 1.64× faster |
| empty like | 3 elements | 204.0 | 124.5 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 6,100.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,350.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| concatenate | 3 elements | 449.5 | 273.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| var | 3 elements | 4,616.0 | 2,800.5 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 6,300.0 | 1.65× faster |
| var | 1,024 elements | 5,516.0 | 3,337.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,950.0 | 6,000.0 | 1.66× faster |
| add | 1,024 elements | 492.1 | 296.7 | 1.66× faster |
| subtract | 1,024 elements | 491.0 | 295.6 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,800.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 810.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| prod | 1,024 elements | 2,190.0 | 1,309.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,150.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,800.0 | 1.68× faster |
| fabs | 3 elements | 268.5 | 160.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,948.5 | 1,154.5 | 1.69× faster |
| arange | 1,024 elements | 449.3 | 265.6 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,500.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer floor divide | 3 elements, int64 | 248.9 | 147.0 | 1.69× faster |
| diagonal | 1 × 3 | 461.0 | 272.0 | 1.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,485.0 | 7,360.0 | 1.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,740.0 | 1,025.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| fmin | 3 elements | 293.0 | 172.0 | 1.70× faster |
| radians | 3 elements | 228.8 | 134.1 | 1.71× faster |
| fmax | 3 elements | 293.5 | 171.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| sqrt out | 8 elements | 240.0 | 140.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,500.0 | 1.71× faster |
| diagonal | 32 × 32 | 468.0 | 272.5 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| Array method: copy | 3 elements | 168.0 | 97.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 180.0 | 1.72× faster |
| atleast 1d | 1,024 elements | 227.5 | 132.0 | 1.72× faster |
| Arguments: searchsorted right | 512 elements | 655.0 | 380.0 | 1.72× faster |
| ones | 1,024 elements | 721.9 | 418.1 | 1.73× faster |
| atleast 1d | 3 elements | 228.0 | 132.0 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 740.0 | 1.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| flip | 3 elements | 344.0 | 198.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Array method: flatten | 3 elements | 168.6 | 97.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,670.0 | 17,050.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| rad2deg | 3 elements | 227.2 | 130.4 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 520.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| degrees | 3 elements | 228.1 | 130.2 | 1.75× faster |
| deg2rad | 3 elements | 225.3 | 128.5 | 1.75× faster |
| flip | 1,024 elements | 350.0 | 199.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| rint | 3 elements | 254.5 | 144.5 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| sinh | 3 elements | 267.0 | 151.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,750.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 17,060.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| arcsin | 3 elements | 269.5 | 151.5 | 1.78× faster |
| arcsinh | 3 elements | 282.0 | 158.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| fmin.different | 3 elements | 262.0 | 146.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| integer not equal | 3 elements, int64 | 252.3 | 140.9 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,725.0 | 8,780.0 | 1.79× faster |
| integer power | 3 elements, int64 | 247.6 | 137.7 | 1.80× faster |
| integer less | 3 elements, int64 | 253.1 | 140.7 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 499.9 | 1.80× faster |
| size | 3 elements | 181.0 | 100.5 | 1.80× faster |
| integer pow | 3 elements, int64 | 248.8 | 137.9 | 1.80× faster |
| size | 1,024 elements | 180.5 | 100.0 | 1.80× faster |
| logical or | 3 elements | 256.5 | 142.0 | 1.81× faster |
| Output reuse: take | 8 × 3, float64 | 1,050.0 | 580.0 | 1.81× faster |
| integer greater | 3 elements, int64 | 253.6 | 140.0 | 1.81× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 425.0 | 1.81× faster |
| integer equal | 3 elements, int64 | 251.8 | 138.6 | 1.82× faster |
| right shift | 3 elements | 247.2 | 135.8 | 1.82× faster |
| arctan | 3 elements | 274.0 | 150.5 | 1.82× faster |
| integer less equal | 3 elements, int64 | 253.5 | 139.2 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 253.4 | 138.9 | 1.82× faster |
| isposinf | 1,024 elements | 1,682.0 | 920.0 | 1.83× faster |
| left shift | 3 elements | 246.7 | 134.8 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,300.0 | 1.83× faster |
| logical xor | 3 elements | 254.4 | 138.9 | 1.83× faster |
| full | 1,024 elements | 665.0 | 363.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| log1p | 3 elements | 273.5 | 149.0 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,345.0 | 4,540.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 3D vector component-wise division | pre-existing rows | 261.3 | 142.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| operator.divmod | 3 elements | 560.7 | 304.2 | 1.84× faster |
| Array method: copy | 1,024 elements | 334.8 | 181.6 | 1.84× faster |
| bitwise xor | 3 elements | 247.8 | 134.4 | 1.84× faster |
| Array method: astype | 3 elements | 204.5 | 110.5 | 1.85× faster |
| square | 1,024 elements | 459.5 | 247.5 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| not equal | 3 elements | 259.8 | 139.8 | 1.86× faster |
| 2D vector component-wise division | pre-existing rows | 259.6 | 139.6 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 5,100.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,185.0 | 3,855.0 | 1.86× faster |
| Array method: flatten | 1,024 elements | 339.5 | 182.0 | 1.87× faster |
| less equal | 3 elements | 259.0 | 138.8 | 1.87× faster |
| less | 3 elements | 259.4 | 139.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 5,250.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| integer remainder | 3 elements, int64 | 251.9 | 134.9 | 1.87× faster |
| integer mod | 3 elements, int64 | 252.1 | 134.9 | 1.87× faster |
| exp | 3 elements | 263.5 | 141.0 | 1.87× faster |
| concatenate | 1,024 elements | 858.5 | 459.0 | 1.87× faster |
| bitwise and | 3 elements | 251.6 | 134.4 | 1.87× faster |
| log2 | 3 elements | 260.5 | 139.0 | 1.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| bitwise or | 3 elements | 252.5 | 134.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,200.0 | 4,900.0 | 1.88× faster |
| equal | 3 elements | 260.1 | 138.5 | 1.88× faster |
| greater | 3 elements | 260.1 | 138.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,540.0 | 820.0 | 1.88× faster |
| integer subtract | 3 elements, int64 | 250.7 | 133.2 | 1.88× faster |
| integer multiply | 3 elements, int64 | 251.7 | 133.4 | 1.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 135.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,850.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| arctan2 | 3 elements | 267.9 | 141.3 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| integer add | 3 elements, int64 | 252.9 | 133.3 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| integer add | 1,024 elements, int64 | 484.1 | 254.1 | 1.91× faster |
| log10 | 3 elements | 272.5 | 143.0 | 1.91× faster |
| greater equal | 3 elements | 265.2 | 139.1 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,766.5 | 926.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| signbit | 3 elements | 258.0 | 135.0 | 1.91× faster |
| log | 3 elements | 262.0 | 137.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,550.0 | 2,900.0 | 1.91× faster |
| unique | 1,024 elements | 12,363.0 | 6,452.0 | 1.92× faster |
| expm1 | 3 elements | 280.0 | 146.0 | 1.92× faster |
| isfinite | 3 elements | 260.0 | 135.5 | 1.92× faster |
| bincount | 3 elements | 272.5 | 142.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 486.3 | 252.2 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 160.0 | 1.94× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,690.0 | 1.94× faster |
| isscalar | 3 elements | 448.5 | 231.0 | 1.94× faster |
| ceil | 3 elements | 233.0 | 119.9 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,802.0 | 926.5 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,290.0 | 17,060.0 | 1.95× faster |
| where | 1,024 elements | 1,091.7 | 558.8 | 1.95× faster |
| isnan | 3 elements | 264.0 | 135.0 | 1.96× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,690.0 | 1,885.0 | 1.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,300.0 | 1.96× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 825.0 | 420.0 | 1.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.0 | 9,170.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,635.0 | 17,015.0 | 1.98× faster |
| isinf | 3 elements | 263.0 | 133.0 | 1.98× faster |
| isscalar | 1,024 elements | 446.0 | 225.0 | 1.98× faster |
| arange | 3 elements | 266.2 | 133.2 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,301.5 | 649.4 | 2.00× faster |
| hypot | 3 elements | 251.7 | 125.2 | 2.01× faster |
| floor | 3 elements | 233.9 | 116.3 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,306.3 | 648.9 | 2.01× faster |
| logical and | 3 elements | 257.0 | 127.4 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 1,180.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 620.0 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 7,650.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,147.0 | 1,548.1 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| integer divmod | 3 elements, int64 | 582.2 | 286.3 | 2.03× faster |
| full like | 1,024 elements | 816.5 | 401.5 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 118.0 | 2.03× faster |
| operator.floordiv | 3 elements | 261.7 | 128.4 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| array split | 1,024 elements | 3,865.5 | 1,896.0 | 2.04× faster |
| copy | 3 elements | 315.0 | 154.5 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,700.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,600.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 7,500.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 7,500.0 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,170.0 | 1,550.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 7,400.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,510.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 940.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 7,600.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 7,200.0 | 2.07× faster |
| atleast 2d | 1,024 elements | 397.0 | 191.5 | 2.07× faster |
| atleast 2d | 3 elements | 396.0 | 191.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,319.9 | 634.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.0 | 236.2 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,225.0 | 3,940.0 | 2.09× faster |
| ones like | 1,024 elements | 935.5 | 448.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,700.0 | 2.09× faster |
| repeat | 1,024 elements | 1,718.5 | 822.5 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 496.2 | 237.3 | 2.09× faster |
| normalize | 1,024 elements | 1,890.0 | 903.1 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,600.0 | 2.09× faster |
| operator.left shift | 3 elements | 262.7 | 125.2 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 777.1 | 370.3 | 2.10× faster |
| operator.right shift | 3 elements | 261.4 | 124.4 | 2.10× faster |
| round.decimals | 3 elements | 1,438.0 | 681.5 | 2.11× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 1,060.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| result type | 1,024 elements | 143.7 | 67.6 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,550.0 | 2.13× faster |
| shape | 1,024 elements | 165.0 | 77.5 | 2.13× faster |
| result type | 3 elements | 144.0 | 67.6 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| operator.xor | 3 elements | 262.4 | 122.8 | 2.14× faster |
| arccos | 3 elements | 235.4 | 110.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 262.2 | 122.3 | 2.14× faster |
| copy | 1,024 elements | 520.0 | 242.5 | 2.14× faster |
| around.decimals | 3 elements | 1,425.5 | 663.0 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.5 | 123.4 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.3 | 123.1 | 2.16× faster |
| integer operator.remainder | 3 elements, int64 | 263.3 | 122.1 | 2.16× faster |
| unravel index | 3 elements | 498.5 | 230.5 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 265.9 | 122.9 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 268.8 | 124.1 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 269.6 | 124.0 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 267.4 | 122.9 | 2.18× faster |
| split | 1,024 elements | 4,273.5 | 1,964.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,206.9 | 552.9 | 2.18× faster |
| tan | 3 elements | 237.2 | 108.6 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 530.0 | 2.19× faster |
| integer positive | 3 elements, int64 | 229.0 | 104.6 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 270.1 | 123.1 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 4,220.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 229.2 | 104.3 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| maximum | 3 elements | 258.6 | 117.4 | 2.20× faster |
| invert | 3 elements | 230.5 | 104.5 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| minimum | 3 elements | 261.3 | 118.2 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| bitwise invert | 3 elements | 231.9 | 104.7 | 2.21× faster |
| positive | 3 elements | 231.5 | 104.5 | 2.22× faster |
| array split | 3 elements | 3,305.0 | 1,488.5 | 2.22× faster |
| integer operator.greater | 3 elements, int64 | 272.9 | 122.8 | 2.22× faster |
| bitwise not | 3 elements | 231.5 | 104.1 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 440.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 230.3 | 103.3 | 2.23× faster |
| cos | 3 elements | 233.9 | 104.8 | 2.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 789.8 | 353.5 | 2.23× faster |
| integer absolute | 3 elements, int64 | 231.2 | 103.1 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 263.6 | 117.5 | 2.24× faster |
| logical not | 3 elements | 232.4 | 103.5 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 263.2 | 117.2 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer operator.add | 3 elements, int64 | 265.8 | 117.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer maximum | 3 elements, int64 | 248.2 | 109.0 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 428.9 | 187.9 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 699.9 | 2.29× faster |
| sign | 3 elements | 236.9 | 103.5 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 248.7 | 108.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,870.0 | 4,720.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 1,320.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 800.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| bool | scalar 3 | 178.5 | 77.0 | 2.32× faster |
| sin | 3 elements | 251.6 | 108.3 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 6,600.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 234.6 | 100.6 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.0 | 129.0 | 2.33× faster |
| absolute | 3 elements | 237.2 | 101.6 | 2.33× faster |
| transpose | 1 × 3 | 279.0 | 119.5 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 236.9 | 101.4 | 2.34× faster |
| abs | 3 elements | 237.1 | 101.4 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 1,600.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 6,500.0 | 2.35× faster |
| Array method: all | 1,024 elements | 1,132.4 | 482.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 560.0 | 2.36× faster |
| count nonzero | 3 elements | 217.5 | 92.0 | 2.36× faster |
| split | 3 elements | 3,752.0 | 1,585.0 | 2.37× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| nonzero | 3 elements | 377.5 | 158.5 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 6,200.0 | 2.39× faster |
| bool | scalar 1,024 | 184.0 | 77.0 | 2.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.0 | 165.0 | 2.39× faster |
| transpose | 16 × 64 | 286.5 | 119.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 250.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 250.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| sqrt | 3 elements | 225.0 | 93.7 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 6,100.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,680.0 | 2.41× faster |
| array equal | 1,024 elements | 1,333.5 | 553.0 | 2.41× faster |
| array equiv | 1,024 elements | 1,488.5 | 617.0 | 2.41× faster |
| outer | 1,024 elements | 7,401.5 | 3,058.5 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 439.7 | 181.3 | 2.43× faster |
| indices | 32 × 32 | 2,423.5 | 998.5 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,540.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 350.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| column stack | 1,024 elements | 2,218.0 | 911.5 | 2.43× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 6,990.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 240.4 | 97.8 | 2.46× faster |
| isclose | 1,024 elements | 10,604.5 | 4,305.0 | 2.46× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| negative | 3 elements | 236.2 | 95.1 | 2.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 242.9 | 97.4 | 2.49× faster |
| Array method: max | 3 elements | 377.4 | 151.3 | 2.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 620.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Array method: min | 3 elements | 380.0 | 151.7 | 2.50× faster |
| fliplr | 1,024 elements | 264.5 | 105.5 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 243.8 | 97.1 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 244.4 | 97.3 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,370.0 | 2,930.0 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 243.5 | 96.7 | 2.52× faster |
| linspace: dtype=int64 | 512 samples | 4,110.0 | 1,630.0 | 2.52× faster |
| fliplr | 3 elements | 267.0 | 105.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 150.0 | 2.53× faster |
| take | 1,024 elements | 2,450.5 | 964.5 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| frombuffer.offset | 3 elements | 335.5 | 131.0 | 2.56× faster |
| divmod | 3 elements | 577.3 | 225.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 600.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 600.0 | 2.58× faster |
| frombuffer.offset | 1,024 elements | 338.0 | 130.5 | 2.59× faster |
| integer operator.absolute | 3 elements, int64 | 245.9 | 94.9 | 2.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,740.0 | 4,530.0 | 2.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 620.0 | 2.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,510.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,353.0 | 7,348.5 | 2.63× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,850.0 | 2,600.0 | 2.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,647.0 | 7,430.4 | 2.64× faster |
| Array method: prod | 3 elements | 434.0 | 164.0 | 2.65× faster |
| int64 | scalar 1,024 | 198.0 | 74.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| intp | scalar 3 | 199.0 | 74.5 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 700.0 | 2.69× faster |
| reshape | 1,024 elements | 461.5 | 171.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| empty like | 1,024 elements | 329.5 | 122.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,704.1 | 630.7 | 2.70× faster |
| integer divide | 1,024 elements, int64 | 1,707.8 | 632.0 | 2.70× faster |
| array equiv | 3 elements | 1,049.0 | 388.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 655.0 | 240.0 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 555.0 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.7 | 186.7 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.3 | 184.3 | 2.75× faster |
| int64 | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| diag | 32 elements | 978.0 | 354.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 249.5 | 90.3 | 2.76× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.4 | 185.8 | 2.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.6 | 185.6 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| intp | scalar 1,024 | 206.5 | 74.5 | 2.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.4 | 184.1 | 2.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 4,775.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 3,800.0 | 2.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.4 | 187.8 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 1,020.0 | 2.80× faster |
| matmul | 1,024 elements | 916.7 | 326.9 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| array equal | 3 elements | 886.5 | 316.0 | 2.81× faster |
| 2D vector negation | pre-existing rows | 251.4 | 89.4 | 2.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,723.1 | 611.0 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.1 | 179.4 | 2.82× faster |
| unravel index | 1,024 elements | 1,956.5 | 693.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| allclose | 1,024 elements | 11,934.0 | 4,221.5 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.6 | 187.8 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.6 | 183.6 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.5 | 187.4 | 2.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 427.8 | 150.5 | 2.84× faster |
| Array method: sum | 1,024 elements | 595.5 | 209.3 | 2.85× faster |
| squared distance | 1,024 elements | 1,367.1 | 480.3 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 999.9 | 350.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,225.0 | 4,620.0 | 2.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.1 | 185.5 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.6 | 185.9 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.4 | 175.0 | 2.87× faster |
| sort | 3 elements, non-monotonic | 600.5 | 209.0 | 2.87× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 536.2 | 185.8 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: less | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| random.rand | 3 elements | 404.5 | 139.5 | 2.90× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 255.0 | 2.90× faster |
| Array method: any | 3 elements | 733.5 | 252.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 263.5 | 90.5 | 2.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 760.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| vstack | 1,024 elements | 1,832.0 | 625.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.0 | 180.2 | 2.94× faster |
| eye | 32 × 32 | 1,019.5 | 346.5 | 2.94× faster |
| Array method: astype | 1,024 elements | 631.6 | 214.4 | 2.95× faster |
| reshape | 3 elements | 455.5 | 154.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| diag | 3 elements | 758.5 | 257.0 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,050.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 785.0 | 2.96× faster |
| column stack | 3 elements | 1,259.5 | 426.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,510.0 | 1,520.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,300.0 | 4,470.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,415.0 | 4,505.0 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,430.0 | 4,490.0 | 2.99× faster |
| eye | 2 × 2 | 728.5 | 243.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 540.0 | 3.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.7 | 137.4 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,550.0 | 3.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 540.9 | 178.2 | 3.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,250.0 | 1,400.0 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 413.0 | 135.9 | 3.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 610.0 | 3.04× faster |
| 2D vector addition | existing row, tuple as left operand | 419.0 | 137.5 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| matmul | 3 elements | 476.0 | 156.0 | 3.05× faster |
| diff | 1,024 elements | 1,571.0 | 512.5 | 3.07× faster |
| trace | 32 × 32 | 702.0 | 229.0 | 3.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,250.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,745.0 | 4,480.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| operator.matmul | 1,024 elements | 895.0 | 291.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 300.0 | 3.10× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 490.0 | 3.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.8 | 136.1 | 3.11× faster |
| 2D vector addition | existing row, tuple as right operand | 421.5 | 135.6 | 3.11× faster |
| vstack | 3 elements | 1,326.0 | 425.5 | 3.12× faster |
| Arguments: index tuple | 8 × 3, float64 | 935.0 | 300.0 | 3.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 740.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 414.8 | 132.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,220.0 | 1,340.0 | 3.15× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.5 | 135.8 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: take clip | 512 × 3, float64 | 3,705.0 | 1,170.0 | 3.17× faster |
| trace | 1 × 3 | 691.0 | 218.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 205.0 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 439.9 | 137.7 | 3.19× faster |
| 3D vector addition | existing row, tuple as left operand | 441.5 | 138.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 499.9 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.1 | 138.3 | 3.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 390.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.6 | 138.8 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.7 | 138.3 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,935.0 | 4,310.0 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,975.0 | 4,320.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,985.0 | 4,320.0 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,370.0 | 3.24× faster |
| 3D vector addition | existing row, tuple as right operand | 443.0 | 136.5 | 3.25× faster |
| Arguments: unique equal nan | 512 elements | 7,760.0 | 2,390.0 | 3.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 680.0 | 3.25× faster |
| integer true divide | 3 elements, int64 | 527.0 | 161.5 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 388.7 | 119.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| linalg.det | 32 × 32 | 6,312.0 | 1,917.7 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.6 | 126.2 | 3.29× faster |
| diff | 3 elements | 1,292.0 | 389.0 | 3.32× faster |
| determinant | 32 × 32 | 6,407.1 | 1,928.6 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 440.1 | 132.4 | 3.32× faster |
| integer divide | 3 elements, int64 | 536.5 | 161.4 | 3.32× faster |
| broadcast arrays | 1,024 elements | 829.0 | 249.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 570.0 | 3.33× faster |
| in-place bitwise or | 3 elements | 500.0 | 150.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 899.9 | 3.33× faster |
| broadcast arrays | 3 elements | 831.5 | 249.0 | 3.34× faster |
| sin | 1,024 elements | 12,991.0 | 3,889.2 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,800.0 | 3.36× faster |
| ravel multi index | 3 elements | 606.5 | 180.0 | 3.37× faster |
| flatnonzero | 3 elements | 740.5 | 219.5 | 3.37× faster |
| cumprod | 1,024 elements | 4,296.4 | 1,273.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,050.0 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 520.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| stack | 1,024 elements | 1,841.7 | 538.8 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,580.0 | 460.0 | 3.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,605.0 | 1,340.0 | 3.44× faster |
| positive | 1,024 elements | 646.1 | 188.0 | 3.44× faster |
| dot | 1,024 elements | 828.1 | 240.6 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.0 | 128.2 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| rollaxis | 1 × 3 | 510.5 | 147.5 | 3.46× faster |
| distance | 1,024 elements | 1,791.9 | 516.1 | 3.47× faster |
| inner | 1,024 elements | 955.0 | 275.0 | 3.47× faster |
| vecdot | 3 elements | 446.0 | 128.0 | 3.48× faster |
| nonzero | 1,024 elements | 2,968.0 | 851.5 | 3.49× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,080.0 | 2,025.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 6,959.5 | 1,990.5 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,315.0 | 1,520.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| identity | 32 × 32 | 1,332.5 | 379.5 | 3.51× faster |
| rollaxis | 16 × 64 | 519.0 | 147.5 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| integer operator.matmul | 3 elements, int64 | 474.0 | 134.6 | 3.52× faster |
| take | 3 elements | 621.0 | 176.0 | 3.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| moveaxis | 1 × 3 | 1,682.0 | 473.0 | 3.56× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.0 | 670.0 | 3.57× faster |
| all | 1,024 elements | 1,564.3 | 437.8 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,075.0 | 3.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,180.0 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 250.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 999.9 | 3.60× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 950.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| moveaxis | 16 × 64 | 1,715.0 | 473.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,600.0 | 3.66× faster |
| cross | 1,024 × 3 | 16,337.0 | 4,462.4 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| flatnonzero | 1,024 elements | 3,346.5 | 912.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| squared length | 1,024 elements | 858.3 | 230.6 | 3.72× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| full like | 3 elements | 627.5 | 165.0 | 3.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,360.0 | 1,670.0 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.0 | 1,455.0 | 3.81× faster |
| where | 3 elements | 488.3 | 127.9 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 1,220.0 | 3.82× faster |
| Arguments: full like shape | 8 × 3, float64 | 805.0 | 210.0 | 3.83× faster |
| identity | 2 × 2 | 1,040.5 | 270.5 | 3.85× faster |
| full | 3 elements | 493.0 | 128.0 | 3.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 350.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| integer operator.true divide | 3 elements, int64 | 548.3 | 142.0 | 3.86× faster |
| operator.matmul | 3 elements | 462.5 | 119.5 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| nansum | 1,024 elements, finite/NaN | 4,440.5 | 1,145.5 | 3.88× faster |
| degrees | 1,024 elements | 1,215.9 | 313.6 | 3.88× faster |
| rad2deg | 1,024 elements | 1,215.7 | 313.1 | 3.88× faster |
| Array protocol: repr | 1,024 int64 elements | 15,818.0 | 4,061.1 | 3.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,795.0 | 460.0 | 3.90× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,750.0 | 2,750.0 | 3.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 550.0 | 3.92× faster |
| stack | 3 elements | 1,342.4 | 341.2 | 3.93× faster |
| interp.unordered | 3 elements | 643.5 | 163.5 | 3.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 195.0 | 3.95× faster |
| broadcast shapes | 1,024 elements | 813.0 | 205.5 | 3.96× faster |
| unique: return index | 512 elements | 13,020.0 | 3,290.0 | 3.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 480.0 | 3.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 640.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 730.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| broadcast shapes | 3 elements | 823.5 | 205.0 | 4.02× faster |
| interp.unordered | 1,024 elements | 42,450.5 | 10,560.5 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 380.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,330.0 | 4.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 435.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,420.0 | 1,330.0 | 4.08× faster |
| searchsorted | 3 elements | 595.5 | 146.0 | 4.08× faster |
| broadcast to | 3 elements | 1,468.0 | 358.5 | 4.09× faster |
| cumsum | 1,024 elements | 4,260.5 | 1,039.5 | 4.10× faster |
| broadcast to | 1,024 elements | 1,480.5 | 359.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| Array method: sum | 3 elements | 374.6 | 90.0 | 4.16× faster |
| repeat | 3 elements | 589.5 | 141.5 | 4.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,140.0 | 4.17× faster |
| Array method: mean | 1,024 elements | 1,559.5 | 373.5 | 4.18× faster |
| std | 1,024 elements | 5,890.0 | 1,406.0 | 4.19× faster |
| interp | 3 elements | 641.5 | 153.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 500.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,725.0 | 640.0 | 4.26× faster |
| Array method: all | 3 elements | 640.9 | 150.5 | 4.26× faster |
| ix  | 1,024 elements | 1,453.2 | 341.0 | 4.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 150.0 | 4.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 380.0 | 4.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 500.0 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,143.9 | 259.8 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 3 elements | 1,458.0 | 329.2 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 315.2 | 70.9 | 4.45× faster |
| expand dims | 1,024 elements | 1,023.5 | 229.5 | 4.46× faster |
| hstack | 1,024 elements | 1,468.6 | 329.1 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,185.0 | 6,950.0 | 4.49× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,370.0 | 750.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,375.0 | 750.0 | 4.50× faster |
| expand dims | 3 elements | 1,034.0 | 229.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,940.0 | 6,900.0 | 4.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 315.0 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.0 | 6,000.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| around | 3 elements | 650.5 | 138.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,672.0 | 776.5 | 4.73× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 610.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| argmin | 3 elements | 674.0 | 141.5 | 4.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.0 | 700.0 | 4.80× faster |
| Array method: any | 1,024 elements | 1,229.5 | 255.5 | 4.81× faster |
| argmax | 3 elements | 678.0 | 140.5 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,650.0 | 5,930.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| inner | 3 elements | 518.0 | 107.0 | 4.84× faster |
| fabs | 1,024 elements | 1,560.0 | 322.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,900.0 | 2,040.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,040.0 | 4.86× faster |
| meshgrid | two 3-element vectors | 6,287.5 | 1,283.5 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 180.0 | 4.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 450.0 | 4.96× faster |
| argsort | 3 elements, non-monotonic | 785.5 | 158.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum | 1,024 elements | 1,100.0 | 219.0 | 5.02× faster |
| zeros like | 1,024 elements | 868.1 | 172.1 | 5.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 450.0 | 5.04× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.0 | 180.0 | 5.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 565.0 | 5.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 895.0 | 170.0 | 5.26× faster |
| Array method: mean | 3 elements | 1,323.0 | 250.0 | 5.29× faster |
| array | 1,024 elements | 20,972.0 | 3,949.4 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,035.0 | 5,200.0 | 5.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,020.0 | 5,195.0 | 5.39× faster |
| 3D vector dot product | pre-existing rows | 391.7 | 72.1 | 5.43× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 305.0 | 5.44× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 150.0 | 5.47× faster |
| dot | 3 elements | 393.4 | 71.9 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,415.0 | 5,150.0 | 5.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,500.0 | 5,160.0 | 5.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| round | 3 elements | 600.7 | 107.9 | 5.57× faster |
| argwhere | 1,024 elements | 3,991.0 | 712.8 | 5.60× faster |
| 2D vector dot product | pre-existing rows | 396.5 | 70.7 | 5.61× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 590.0 | 5.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,145.0 | 4,645.0 | 5.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,385.0 | 4,665.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| radians | 1,024 elements | 1,209.3 | 213.4 | 5.67× faster |
| deg2rad | 1,024 elements | 1,214.2 | 213.5 | 5.69× faster |
| ones like | 3 elements | 751.0 | 132.0 | 5.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,880.0 | 4,640.0 | 5.79× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,620.0 | 450.0 | 5.82× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,045.0 | 4,630.0 | 5.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,465.0 | 250.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| ones | 3 elements | 529.6 | 89.8 | 5.90× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 200.0 | 5.90× faster |
| unique: return index | 8 elements | 2,735.0 | 460.0 | 5.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.0 | 190.0 | 6.03× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 915.0 | 6.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,065.0 | 3,470.0 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 140.0 | 6.07× faster |
| Arguments: interp period | 8 elements | 5,840.0 | 960.0 | 6.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| diagflat | 32 elements | 2,548.0 | 407.5 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,670.0 | 3,300.0 | 6.26× faster |
| random.uniform | 3 elements | 1,106.0 | 176.5 | 6.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 410.0 | 6.27× faster |
| outer | 3 elements | 1,170.5 | 185.0 | 6.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| cumsum | 3 elements | 877.5 | 136.0 | 6.45× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,595.0 | 400.0 | 6.49× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| mean | 1,024 elements | 1,823.5 | 273.5 | 6.67× faster |
| hstack | 3 elements | 966.0 | 144.2 | 6.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| isneginf | 3 elements | 871.0 | 129.5 | 6.73× faster |
| tile | 1,024 elements | 2,180.5 | 322.5 | 6.76× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 470.0 | 6.83× faster |
| squared length | 3 elements | 431.4 | 62.2 | 6.94× faster |
| prod | 3 elements | 927.5 | 133.5 | 6.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 3D vector squared length | pre-existing rows | 436.3 | 62.3 | 7.00× faster |
| clip | 3 elements | 1,173.8 | 166.3 | 7.06× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| interp.periodic | 3 elements | 5,589.0 | 789.0 | 7.08× faster |
| diagflat | 3 elements | 2,192.5 | 308.5 | 7.11× faster |
| zeros like | 3 elements | 688.0 | 96.7 | 7.11× faster |
| 2D vector squared length | pre-existing rows | 432.9 | 60.6 | 7.14× faster |
| any | 3 elements | 1,225.5 | 169.5 | 7.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,165.0 | 160.0 | 7.28× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,125.0 | 25,340.0 | 7.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,680.0 | 1,710.0 | 7.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,650.0 | 7.51× faster |
| ptp | 3 elements | 1,424.5 | 189.5 | 7.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,475.0 | 1,650.0 | 7.56× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| cumprod | 3 elements | 790.9 | 104.2 | 7.59× faster |
| linspace: dtype=float64 | 8 samples | 2,820.0 | 370.0 | 7.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 125.0 | 7.84× faster |
| amax | 3 elements | 845.3 | 107.8 | 7.84× faster |
| amin | 3 elements | 849.0 | 107.9 | 7.87× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,265.0 | 160.0 | 7.91× faster |
| indices | 2 × 2 | 1,565.5 | 196.0 | 7.99× faster |
| isposinf | 3 elements | 1,062.5 | 131.0 | 8.11× faster |
| linspace: dtype=bool | 8 samples | 3,015.0 | 370.0 | 8.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,230.0 | 150.0 | 8.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| sum | 3 elements | 874.7 | 101.3 | 8.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 673.8 | 76.0 | 8.87× faster |
| squared distance | 3 elements | 674.0 | 76.0 | 8.87× faster |
| roll | 1,024 elements | 3,862.5 | 434.0 | 8.90× faster |
| linspace | 1,024 elements | 3,152.5 | 353.0 | 8.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,072.5 | 115.4 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 674.5 | 72.0 | 9.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,965.0 | 850.0 | 9.37× faster |
| distance | 3 elements | 1,086.9 | 115.1 | 9.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 235.0 | 9.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| random.randint | 3 elements | 2,230.5 | 232.0 | 9.61× faster |
| nansum | 3 elements, finite/NaN | 2,270.0 | 235.5 | 9.64× faster |
| 2D vector distance | pre-existing rows | 1,099.9 | 113.5 | 9.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,230.0 | 230.0 | 9.70× faster |
| linalg.norm | 3 elements | 775.5 | 79.8 | 9.72× faster |
| any | 1,024 elements | 1,646.5 | 169.0 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 470.0 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 785.5 | 80.2 | 9.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| all | 3 elements | 1,061.6 | 106.2 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 794.5 | 78.2 | 10.16× faster |
| determinant | 3 × 3 | 1,396.2 | 136.9 | 10.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 250.0 | 10.20× faster |
| mean | 3 elements | 1,593.0 | 156.0 | 10.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| linalg.det | 3 × 3 | 1,420.5 | 137.1 | 10.36× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 500.0 | 11.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,255.0 | 195.0 | 11.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 600.0 | 11.58× faster |
| unique: return counts | 8 elements | 4,765.0 | 410.0 | 11.62× faster |
| tile | 3 elements | 1,692.0 | 144.5 | 11.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 425.0 | 12.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 500.0 | 12.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,230.0 | 655.0 | 12.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| normalize | 3 elements | 1,197.7 | 92.7 | 12.92× faster |
| argwhere | 3 elements | 1,363.1 | 105.3 | 12.94× faster |
| roll | 3 elements | 3,499.0 | 269.5 | 12.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| 3D vector normalization | pre-existing rows | 1,242.5 | 94.8 | 13.11× faster |
| nanmax | 3 elements, finite/NaN | 1,637.5 | 124.5 | 13.15× faster |
| nanmin | 3 elements, finite/NaN | 1,619.0 | 123.0 | 13.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,650.0 | 500.0 | 13.30× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 410.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,915.0 | 140.0 | 13.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| 2D vector normalization | pre-existing rows | 1,244.5 | 90.6 | 13.74× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,345.0 | 530.0 | 13.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| linspace | 3 elements | 2,435.2 | 173.8 | 14.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| Array protocol: contains | 3 int64 elements | 883.8 | 59.9 | 14.75× faster |
| unique: axis=0, return counts | 512 × 2 | 136,835.0 | 9,230.0 | 14.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,660.0 | 305.0 | 15.28× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: unique options | 8 elements | 8,395.0 | 530.0 | 15.84× faster |
| unique: axis=0, return index | 512 × 2 | 146,165.0 | 8,925.0 | 16.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,890.0 | 9,235.0 | 16.56× faster |
| Arguments: var correction | 8 × 3, float64 | 5,325.0 | 320.0 | 16.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 325.0 | 16.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 300.0 | 17.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,660.0 | 300.0 | 18.87× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 295.0 | 18.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 290.0 | 19.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 300.0 | 20.83× faster |
| std | 3 elements | 4,927.0 | 208.0 | 23.69× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,285.0 | 660.0 | 26.19× faster |
| isclose | 3 elements | 7,920.5 | 269.5 | 29.39× faster |
| unique | 3 elements | 6,500.0 | 194.1 | 33.49× faster |
| unique: axis=0, return counts | 8 × 2 | 15,920.0 | 470.0 | 33.87× faster |
| unique: axis=0, return index | 8 × 2 | 13,995.0 | 410.0 | 34.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,895.0 | 550.0 | 36.17× faster |
| allclose | 3 elements | 9,088.0 | 181.0 | 50.21× faster |
| 3D vector cross product | pre-existing rows | 9,685.0 | 99.2 | 97.63× faster |
| cross | 3 elements | 9,799.5 | 98.9 | 99.08× faster |
| Array protocol: repr | 3 int64 elements | 11,364.0 | 87.8 | 129.43× faster |
| coplanar | 4 points | 12,282.0 | 66.0 | 186.09× faster |
| coplanar | 1,024 points | 747,428.0 | 987.0 | 757.27× faster |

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
