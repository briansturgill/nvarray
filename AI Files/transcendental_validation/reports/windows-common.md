# nvarray common-path full benchmark (arm64, windows)

**2026-12-12 21:17 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1856/1997**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.92× faster**

This build disables handwritten ARM NEON kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| minimum **NumPy wins** | 1,024 elements | 505.4 | 1,942.5 | 3.84× slower |
| maximum **NumPy wins** | 1,024 elements | 498.7 | 1,845.6 | 3.70× slower |
| argmin **NumPy wins** | 1,024 elements | 1,213.5 | 4,037.0 | 3.33× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 490.0 | 1,590.0 | 3.24× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 490.0 | 1,570.0 | 3.20× slower |
| argmax **NumPy wins** | 1,024 elements | 1,211.0 | 3,438.5 | 2.84× slower |
| Array method: min **NumPy wins** | 1,024 elements | 514.7 | 1,374.7 | 2.67× slower |
| fmax **NumPy wins** | 1,024 elements | 537.5 | 1,381.0 | 2.57× slower |
| Array method: max **NumPy wins** | 1,024 elements | 553.0 | 1,396.8 | 2.53× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 970.0 | 2,390.0 | 2.46× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 990.0 | 2,390.0 | 2.41× slower |
| fmin.different **NumPy wins** | 1,024 elements | 508.0 | 1,219.5 | 2.40× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,350.0 | 2.35× slower |
| rint **NumPy wins** | 1,024 elements | 447.5 | 1,049.0 | 2.34× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 450.0 | 1,025.0 | 2.28× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 460.0 | 1,030.0 | 2.24× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 465.0 | 1,030.0 | 2.22× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| fmin **NumPy wins** | 1,024 elements | 530.5 | 1,080.5 | 2.04× slower |
| right shift **NumPy wins** | 1,024 elements | 540.9 | 1,097.7 | 2.03× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 880.0 | 1,760.0 | 2.00× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 885.0 | 1,740.0 | 1.97× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,150.0 | 2,200.0 | 1.91× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 577.2 | 1,083.5 | 1.88× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,330.0 | 1.87× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,660.0 | 1.84× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,060.0 | 1,930.0 | 1.82× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,520.0 | 1.75× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 420.0 | 730.0 | 1.74× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,230.0 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 890.0 | 1,530.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,575.5 | 16,426.5 | 1.72× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 890.0 | 1,510.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,831.0 | 6,432.0 | 1.68× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 4,500.0 | 1.67× slower |
| ptp **NumPy wins** | 1,024 elements | 1,707.0 | 2,722.5 | 1.59× slower |
| isnan **NumPy wins** | 1,024 elements | 436.0 | 693.0 | 1.59× slower |
| isinf **NumPy wins** | 1,024 elements | 437.0 | 693.0 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,600.0 | 4,080.0 | 1.57× slower |
| isfinite **NumPy wins** | 1,024 elements | 440.5 | 691.0 | 1.57× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 870.0 | 1,320.0 | 1.52× slower |
| copysign **NumPy wins** | 1,024 elements | 720.0 | 1,087.5 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,483.1 | 2,229.4 | 1.50× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 460.0 | 690.0 | 1.50× slower |
| trunc **NumPy wins** | 1,024 elements | 714.5 | 1,070.5 | 1.50× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.0 | 4,500.0 | 1.48× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,040.0 | 1,500.0 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 928.7 | 1,337.1 | 1.44× slower |
| left shift **NumPy wins** | 1,024 elements | 514.1 | 737.0 | 1.43× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 2,000.0 | 1.43× slower |
| logical and **NumPy wins** | 1,024 elements | 1,032.9 | 1,430.1 | 1.38× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,626.2 | 2,248.7 | 1.38× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,690.5 | 6,482.0 | 1.38× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,416.9 | 1,938.5 | 1.37× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 558.3 | 763.3 | 1.37× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 780.0 | 1,060.0 | 1.36× slower |
| divmod **NumPy wins** | 1,024 elements | 7,884.7 | 10,656.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,526.7 | 10,171.0 | 1.35× slower |
| amin **NumPy wins** | 1,024 elements | 1,011.3 | 1,327.2 | 1.31× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,333.5 | 10,923.5 | 1.31× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,400.0 | 1.31× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,415.9 | 1,841.0 | 1.30× slower |
| divide **NumPy wins** | 1,024 elements | 500.8 | 650.7 | 1.30× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 17,800.0 | 1.29× slower |
| amax **NumPy wins** | 1,024 elements | 1,063.8 | 1,362.4 | 1.28× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 730.0 | 930.0 | 1.27× slower |
| sign **NumPy wins** | 1,024 elements | 1,005.7 | 1,279.4 | 1.27× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,300.0 | 1.27× slower |
| true divide **NumPy wins** | 1,024 elements | 522.6 | 662.7 | 1.27× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 710.0 | 895.0 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,400.0 | 1.26× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,946.6 | 2,437.8 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,600.0 | 1.25× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,471.8 | 1,813.7 | 1.23× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,485.8 | 1,830.2 | 1.23× slower |
| signbit **NumPy wins** | 1,024 elements | 410.5 | 502.0 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,600.0 | 1.22× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,505.6 | 1,825.5 | 1.21× slower |
| logical not **NumPy wins** | 1,024 elements | 673.9 | 816.8 | 1.21× slower |
| round **NumPy wins** | 1,024 elements | 873.6 | 1,057.9 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,983.2 | 2,375.3 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,800.0 | 17,700.0 | 1.20× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 720.0 | 860.0 | 1.19× slower |
| sqrt **NumPy wins** | 1,024 elements | 624.5 | 740.9 | 1.19× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 1,600.0 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 891.5 | 1,037.5 | 1.16× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,388.0 | 13,173.0 | 1.16× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,815.0 | 14,490.0 | 1.13× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 14,125.0 | 15,960.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 800.0 | 900.0 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,205.0 | 14,715.0 | 1.11× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,800.0 | 2,000.0 | 1.11× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,330.0 | 2,580.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,300.0 | 1.10× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,400.0 | 1.10× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,410.0 | 2,625.0 | 1.09× slower |
| bitwise or **NumPy wins** | 1,024 elements | 486.8 | 529.5 | 1.09× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 10,690.0 | 11,625.0 | 1.09× slower |
| invert **NumPy wins** | 1,024 elements | 432.7 | 469.7 | 1.09× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,400.0 | 1.08× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 447.8 | 478.9 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 14,700.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 78.5 | 83.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 83.5 | 1.06× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 451.6 | 479.8 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 14,800.0 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,700.0 | 10,200.0 | 1.05× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 504.5 | 527.9 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,200.0 | 2,300.0 | 1.05× slower |
| bitwise and **NumPy wins** | 1,024 elements | 505.6 | 527.7 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 53.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 81.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.5 | 81.5 | 1.04× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 499.2 | 516.2 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 465.0 | 479.6 | 1.03× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 434.5 | 447.5 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,200.0 | 9,450.0 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 9,900.0 | 1.02× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 451.2 | 459.1 | 1.02× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 508.5 | 516.2 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,700.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,200.0 | 15,400.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.0 | 15,500.0 | 1.01× slower |
| operator.xor **NumPy wins** | 1,024 elements | 526.2 | 530.9 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 453.2 | 453.3 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,400.0 | 15,400.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| bitwise not | 1,024 elements | 449.7 | 449.3 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 200.6 | 199.7 | 1.00× faster |
| integer less | 1,024 elements, int64 | 458.3 | 455.1 | 1.01× faster |
| integer operator.less | 1,024 elements, int64 | 468.0 | 464.4 | 1.01× faster |
| integer operator.invert | 1,024 elements, int64 | 469.7 | 463.1 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.6 | 50.7 | 1.02× faster |
| around.decimals | 1,024 elements | 2,178.0 | 2,133.5 | 1.02× faster |
| integer operator.negative | 1,024 elements, int64 | 452.4 | 441.7 | 1.02× faster |
| logical or | 1,024 elements | 1,082.6 | 1,045.2 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 474.3 | 456.6 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,400.0 | 10,000.0 | 1.04× faster |
| sqrt out | 512 elements | 480.0 | 460.0 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 466.9 | 445.2 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,108.0 | 53,244.5 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 465.9 | 440.6 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 5,100.0 | 1.06× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,670.0 | 1,570.0 | 1.06× faster |
| integer operator.equal | 1,024 elements, int64 | 471.0 | 441.4 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 8,700.0 | 1.07× faster |
| integer abs | 1,024 elements, int64 | 443.1 | 411.6 | 1.08× faster |
| integer operator.not equal | 1,024 elements, int64 | 500.1 | 464.5 | 1.08× faster |
| round.decimals | 1,024 elements | 2,325.0 | 2,158.5 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 5,100.0 | 1.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,690.0 | 12,652.5 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 8,300.0 | 1.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 477.6 | 439.8 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 4,200.0 | 1.09× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 9,200.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 214.5 | 195.9 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 3,900.0 | 1.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,600.0 | 8,700.0 | 1.10× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 4,120.0 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist | 3 elements | 106.9 | 95.9 | 1.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| integer absolute | 1,024 elements, int64 | 463.3 | 410.0 | 1.13× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,300.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 7,200.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 85.8 | 75.1 | 1.14× faster |
| power | 1,024 elements | 6,860.2 | 5,977.0 | 1.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,500.0 | 2,170.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 4,600.0 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,800.0 | 5,900.0 | 1.15× faster |
| integer operator.absolute | 1,024 elements, int64 | 492.3 | 425.4 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 53,303.5 | 45,976.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 4,600.0 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 3,560.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 159.5 | 136.0 | 1.17× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 4,600.0 | 1.17× faster |
| pow | 1,024 elements | 7,213.7 | 6,130.5 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 4,500.0 | 1.18× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,550.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.0 | 105.0 | 1.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,805.0 | 2,350.0 | 1.19× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,450.0 | 1,210.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,120.0 | 2,600.0 | 1.20× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 7,100.0 | 5,900.0 | 1.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 2,400.0 | 1.21× faster |
| Array method: tolist | 1,024 elements | 12,319.0 | 10,179.0 | 1.21× faster |
| hypot | 1,024 elements | 3,067.3 | 2,534.2 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| integer minimum | 1,024 elements, int64 | 517.7 | 425.7 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 522.2 | 428.9 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,750.0 | 1.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,300.0 | 1.23× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.0 | 20,175.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,210.0 | 20,140.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 390.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| count nonzero | 1,024 elements | 625.0 | 493.0 | 1.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 8,900.0 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,775.0 | 3,750.0 | 1.27× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 3,550.0 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 720.0 | 1.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,495.0 | 2,730.0 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,709.0 | 1,334.5 | 1.28× faster |
| cos | 1,024 elements | 2,916.1 | 2,272.6 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,200.0 | 21,180.0 | 1.28× faster |
| Array method: ravel | 3 elements | 98.3 | 76.3 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,300.0 | 21,160.0 | 1.29× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,700.0 | 1,310.0 | 1.30× faster |
| Array method: transpose | 1,024 elements | 191.5 | 147.5 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 500.0 | 1.30× faster |
| fromiter | 1,024 elements | 13,712.0 | 10,497.0 | 1.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,800.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 99.1 | 75.7 | 1.31× faster |
| exp | 1,024 elements | 2,309.5 | 1,761.5 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,753.0 | 39,323.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 2,200.0 | 1.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,630.0 | 20,170.0 | 1.32× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 8,700.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 4,000.0 | 1.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 1,025.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,330.0 | 4,760.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 600.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,365.0 | 4,770.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,905.0 | 20,150.0 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,800.0 | 1.34× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,968.0 | 35,064.5 | 1.34× faster |
| Array method: reshape | 1,024 elements | 146.7 | 109.5 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,990.0 | 20,130.0 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 795.0 | 1.35× faster |
| Array method: transpose | 3 elements | 199.5 | 148.0 | 1.35× faster |
| bincount | 1,024 elements | 1,563.0 | 1,159.5 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.0 | 20,120.0 | 1.35× faster |
| clip | 1,024 elements | 2,008.9 | 1,485.3 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| add | 3 elements | 266.2 | 196.2 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,270.0 | 1.37× faster |
| Output reuse: stack | 512 × 3, float64 | 4,530.0 | 3,290.0 | 1.38× faster |
| log | 1,024 elements | 3,154.5 | 2,286.5 | 1.38× faster |
| float64 | scalar 1,024 | 110.0 | 79.5 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,300.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,605.0 | 11,990.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 8,700.0 | 1.39× faster |
| Arguments: fromiter count | 512 Python integers | 7,500.0 | 5,390.0 | 1.39× faster |
| float64 | scalar 3 | 110.0 | 79.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 9,900.0 | 1.39× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 8,700.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 9,300.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 200.0 | 1.40× faster |
| frombuffer.writable | 3 elements | 166.0 | 118.5 | 1.40× faster |
| log2 | 1,024 elements | 3,126.5 | 2,220.5 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| tan | 1,024 elements | 3,751.7 | 2,660.2 | 1.41× faster |
| power | 3 elements | 301.8 | 213.9 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 168.0 | 119.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 9,550.0 | 1.41× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 9,800.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 10,000.0 | 1.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,900.0 | 1.42× faster |
| multiply | 3 elements | 282.1 | 198.4 | 1.42× faster |
| sin | 1,024 elements | 4,407.2 | 3,094.5 | 1.42× faster |
| pow | 3 elements | 289.6 | 203.3 | 1.42× faster |
| iterable | 3 elements | 110.5 | 77.5 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| isneginf | 1,024 elements | 1,321.5 | 924.5 | 1.43× faster |
| subtract | 3 elements | 271.1 | 189.6 | 1.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,449.5 | 1,013.3 | 1.43× faster |
| frombuffer | 3 elements | 167.5 | 117.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,025.0 | 11,190.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| frombuffer | 1,024 elements | 168.0 | 117.0 | 1.44× faster |
| iterable | 1,024 elements | 112.5 | 78.0 | 1.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 10,880.0 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 5,800.0 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 620.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| mod | 3 elements | 289.1 | 198.4 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,700.0 | 5,950.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,085.0 | 740.0 | 1.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,600.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| remainder | 1,024 elements | 7,546.6 | 5,126.3 | 1.47× faster |
| mod | 1,024 elements | 7,554.1 | 5,124.2 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 9,200.0 | 1.48× faster |
| floor divide | 3 elements | 291.0 | 196.8 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| zeros | 1,024 elements | 246.3 | 166.2 | 1.48× faster |
| remainder | 3 elements | 297.3 | 200.6 | 1.48× faster |
| Output reuse: exp | 512 × 3, float64 | 3,410.0 | 2,300.0 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 9,000.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 8,900.0 | 1.49× faster |
| random.seed | seed value | 1,428.5 | 953.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,050.0 | 8,700.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 420.0 | 1.50× faster |
| nvarray | 3 elements | 135.3 | 89.8 | 1.51× faster |
| expm1 | 1,024 elements | 2,996.0 | 1,979.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,650.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 2,300.0 | 1.52× faster |
| divide | 3 elements | 263.9 | 173.3 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| interp | 1,024 elements | 4,816.5 | 3,156.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 360.0 | 1.53× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,980.0 | 7,840.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,600.0 | 1.53× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 320.0 | 1.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 950.0 | 620.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,460.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| floor | 1,024 elements | 428.0 | 278.8 | 1.54× faster |
| Array method: reshape | 3 elements | 148.1 | 96.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,750.0 | 1.54× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.5 | 183.4 | 1.55× faster |
| equal | 1,024 elements | 608.6 | 393.0 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| true divide | 3 elements | 267.7 | 172.4 | 1.55× faster |
| less | 1,024 elements | 605.1 | 389.1 | 1.56× faster |
| nvarray | 1,024 elements | 259.1 | 166.6 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,150.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,350.0 | 1,510.0 | 1.56× faster |
| ceil | 1,024 elements | 430.6 | 276.5 | 1.56× faster |
| concatenate | 3 elements | 439.0 | 280.5 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 8,800.0 | 1.57× faster |
| arctan | 1,024 elements | 3,598.0 | 2,292.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,750.0 | 8,100.0 | 1.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 284.6 | 180.7 | 1.57× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,610.0 | 2,920.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,850.0 | 8,100.0 | 1.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,730.0 | 1,090.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,281.5 | 1,433.4 | 1.59× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.0 | 640.0 | 1.59× faster |
| zeros | 3 elements | 135.2 | 84.8 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,900.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| interp.periodic | 1,024 elements | 25,860.0 | 16,147.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,300.0 | 1.60× faster |
| greater | 1,024 elements | 636.1 | 395.5 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| less equal | 1,024 elements | 605.9 | 376.4 | 1.61× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 155.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| ndim | 3 elements | 158.0 | 97.5 | 1.62× faster |
| 3D vector subtraction | pre-existing rows | 282.0 | 174.0 | 1.62× faster |
| not equal | 1,024 elements | 613.8 | 377.9 | 1.62× faster |
| 2D vector subtraction | pre-existing rows | 282.1 | 173.5 | 1.63× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 4,350.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| absolute | 1,024 elements | 433.9 | 265.8 | 1.63× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 490.0 | 300.0 | 1.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 3D vector addition | pre-existing rows | 282.8 | 172.4 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,905.0 | 1,160.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| subtract | 1,024 elements | 504.5 | 306.6 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,950.0 | 2,400.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| square | 3 elements | 269.5 | 163.5 | 1.65× faster |
| prod | 1,024 elements | 2,155.5 | 1,307.0 | 1.65× faster |
| ndim | 1,024 elements | 160.0 | 97.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| fromiter | 3 elements | 402.0 | 243.5 | 1.65× faster |
| empty | 3 elements | 135.3 | 81.8 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,450.0 | 1.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 640.0 | 1.66× faster |
| negative | 1,024 elements | 438.1 | 264.1 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,480.0 | 3,300.0 | 1.66× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,897.1 | 2,341.6 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,290.0 | 1.67× faster |
| abs | 1,024 elements | 440.3 | 263.2 | 1.67× faster |
| 2D vector addition | pre-existing rows | 284.1 | 169.6 | 1.68× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,505.0 | 3,880.0 | 1.68× faster |
| vecdot | 1,024 elements | 915.0 | 545.5 | 1.68× faster |
| multiply | 1,024 elements | 499.8 | 297.9 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 2,200.0 | 1.68× faster |
| array | 3 elements | 235.6 | 139.7 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| copysign | 3 elements | 292.0 | 173.0 | 1.69× faster |
| add | 1,024 elements | 502.8 | 297.8 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 2,250.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,700.0 | 8,100.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 7,500.0 | 1.69× faster |
| fmax | 3 elements | 302.5 | 178.5 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 5,900.0 | 1.69× faster |
| greater equal | 1,024 elements | 641.6 | 378.1 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 7,700.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 13,200.0 | 7,750.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,100.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 265.2 | 155.2 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 6,200.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| arange | 1,024 elements | 483.0 | 281.6 | 1.72× faster |
| sin out | 512 elements | 2,730.0 | 1,590.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 11,000.0 | 6,400.0 | 1.72× faster |
| var | 1,024 elements | 5,726.5 | 3,329.5 | 1.72× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 395.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| squeeze | 1 × 3 | 267.5 | 155.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,700.0 | 3,300.0 | 1.73× faster |
| flip | 1,024 elements | 352.0 | 203.5 | 1.73× faster |
| fabs | 3 elements | 271.0 | 156.5 | 1.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 266.9 | 154.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 450.0 | 1.73× faster |
| Array method: flatten | 3 elements | 174.3 | 100.4 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| trunc | 3 elements | 294.5 | 167.5 | 1.76× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,040.0 | 590.0 | 1.76× faster |
| empty | 1,024 elements | 165.4 | 93.8 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,750.0 | 1.77× faster |
| where(condition): 1d | 8 elements | 310.0 | 175.0 | 1.77× faster |
| fmin | 3 elements | 304.0 | 171.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| flip | 3 elements | 361.5 | 202.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 6,700.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,959.2 | 1,088.5 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,550.0 | 7,500.0 | 1.81× faster |
| atleast 1d | 3 elements | 238.5 | 132.0 | 1.81× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| atleast 1d | 1,024 elements | 238.0 | 131.5 | 1.81× faster |
| exp | 3 elements | 264.5 | 146.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,700.0 | 7,000.0 | 1.81× faster |
| unique: return counts | 512 elements | 7,365.0 | 4,055.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,300.0 | 1.82× faster |
| isposinf | 1,024 elements | 1,679.0 | 923.0 | 1.82× faster |
| log1p | 1,024 elements | 5,101.0 | 2,802.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 510.0 | 1.82× faster |
| arcsin | 1,024 elements | 4,230.5 | 2,310.5 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| diagonal | 32 × 32 | 491.5 | 268.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,560.0 | 850.0 | 1.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,350.0 | 1.84× faster |
| Array method: copy | 3 elements | 174.1 | 94.7 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,400.0 | 6,200.0 | 1.84× faster |
| integer pow | 3 elements, int64 | 268.7 | 145.9 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,700.0 | 1.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,600.0 | 1.84× faster |
| empty like | 3 elements | 225.0 | 122.0 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| square | 1,024 elements | 459.0 | 248.0 | 1.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 7,400.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,750.0 | 1.85× faster |
| rint | 3 elements | 267.0 | 144.0 | 1.85× faster |
| integer less | 3 elements, int64 | 273.5 | 147.3 | 1.86× faster |
| 3D vector component-wise division | pre-existing rows | 280.2 | 150.9 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| sqrt out | 8 elements | 260.0 | 140.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| arctan2 | 1,024 elements | 8,681.9 | 4,655.3 | 1.86× faster |
| size | 3 elements | 186.5 | 100.0 | 1.86× faster |
| size | 1,024 elements | 186.5 | 100.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| log | 3 elements | 270.0 | 144.5 | 1.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 17,360.0 | 9,280.0 | 1.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,895.0 | 17,040.0 | 1.87× faster |
| var | 3 elements | 5,203.0 | 2,776.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| rad2deg | 3 elements | 244.4 | 130.3 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,250.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| fmin.different | 3 elements | 274.5 | 146.0 | 1.88× faster |
| Array method: copy | 1,024 elements | 342.5 | 181.9 | 1.88× faster |
| integer add | 3 elements, int64 | 264.4 | 140.4 | 1.88× faster |
| integer not equal | 3 elements, int64 | 264.9 | 140.6 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 340.0 | 180.0 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| logical xor | 3 elements | 267.3 | 141.5 | 1.89× faster |
| expm1 | 3 elements | 279.0 | 147.5 | 1.89× faster |
| ones | 1,024 elements | 787.2 | 415.9 | 1.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: isinf | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| arctan | 3 elements | 278.0 | 146.5 | 1.90× faster |
| diagonal | 1 × 3 | 508.5 | 267.5 | 1.90× faster |
| Array method: flatten | 1,024 elements | 364.8 | 191.6 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| integer power | 3 elements, int64 | 277.4 | 145.6 | 1.91× faster |
| integer add | 1,024 elements, int64 | 509.4 | 267.3 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 4,390.0 | 1.91× faster |
| integer greater equal | 3 elements, int64 | 267.5 | 140.3 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 508.4 | 265.9 | 1.91× faster |
| integer greater | 3 elements, int64 | 267.6 | 139.9 | 1.91× faster |
| operator.divmod | 3 elements | 617.5 | 322.8 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| sinh | 3 elements | 282.0 | 147.0 | 1.92× faster |
| right shift | 3 elements | 272.8 | 142.2 | 1.92× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,420.0 | 740.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,300.0 | 6,400.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer subtract | 3 elements, int64 | 264.2 | 137.3 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,580.0 | 820.0 | 1.93× faster |
| full | 1,024 elements | 701.5 | 364.0 | 1.93× faster |
| greater | 3 elements | 285.4 | 148.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| sin out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| log2 | 3 elements | 279.5 | 144.5 | 1.93× faster |
| integer less equal | 3 elements, int64 | 270.4 | 139.7 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| equal | 3 elements | 272.1 | 140.3 | 1.94× faster |
| less | 3 elements | 273.1 | 140.7 | 1.94× faster |
| deg2rad | 3 elements | 247.7 | 127.6 | 1.94× faster |
| unique | 1,024 elements | 12,507.5 | 6,436.4 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| isscalar | 3 elements | 442.0 | 227.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,255.0 | 17,060.0 | 1.95× faster |
| isscalar | 1,024 elements | 445.5 | 228.5 | 1.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,550.0 | 1,820.0 | 1.95× faster |
| degrees | 3 elements | 242.1 | 124.1 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: less | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: less equal | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Array method: astype | 3 elements | 212.7 | 108.7 | 1.96× faster |
| log1p | 3 elements | 283.0 | 144.5 | 1.96× faster |
| left shift | 3 elements | 265.4 | 135.4 | 1.96× faster |
| bincount | 3 elements | 278.0 | 141.5 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| logical or | 3 elements | 290.4 | 147.6 | 1.97× faster |
| radians | 3 elements | 240.7 | 122.1 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 1,800.0 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,100.0 | 9,170.0 | 1.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 7,950.0 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 830.0 | 420.0 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 279.3 | 141.3 | 1.98× faster |
| less equal | 3 elements | 279.7 | 141.5 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,615.0 | 17,000.0 | 1.98× faster |
| integer equal | 3 elements, int64 | 277.4 | 140.1 | 1.98× faster |
| greater equal | 3 elements | 289.5 | 146.1 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,100.0 | 1.98× faster |
| nanmax | 1,024 elements, finite/NaN | 1,841.5 | 927.0 | 1.99× faster |
| Output reuse: greater | 512 × 3, float64 | 835.0 | 420.0 | 1.99× faster |
| integer remainder | 3 elements, int64 | 273.4 | 137.5 | 1.99× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,700.0 | 1.99× faster |
| integer mod | 3 elements, int64 | 268.8 | 134.6 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 130.0 | 2.00× faster |
| arcsinh | 3 elements | 290.5 | 145.0 | 2.00× faster |
| floor | 3 elements | 249.4 | 124.4 | 2.00× faster |
| log10 | 1,024 elements | 4,725.0 | 2,355.5 | 2.01× faster |
| not equal | 3 elements | 283.1 | 140.6 | 2.01× faster |
| log10 | 3 elements | 293.0 | 145.5 | 2.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 34,330.0 | 17,030.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,312.4 | 650.9 | 2.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,100.0 | 2.02× faster |
| where | 1,024 elements | 1,143.7 | 566.8 | 2.02× faster |
| bitwise xor | 3 elements | 275.7 | 136.5 | 2.02× faster |
| arcsin | 3 elements | 294.0 | 145.5 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,314.9 | 649.9 | 2.02× faster |
| nanmin | 1,024 elements, finite/NaN | 1,876.0 | 927.0 | 2.02× faster |
| Output reuse: not equal | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,050.0 | 2,000.0 | 2.02× faster |
| ceil | 3 elements | 244.1 | 120.5 | 2.03× faster |
| bitwise and | 3 elements | 274.8 | 135.6 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| integer multiply | 3 elements, int64 | 266.0 | 130.8 | 2.03× faster |
| integer divmod | 3 elements, int64 | 597.4 | 293.3 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,650.0 | 2.04× faster |
| Arguments: astype dtype | 8 × 3, float64 | 265.0 | 130.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,950.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 7,500.0 | 2.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,400.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,520.0 | 2.06× faster |
| empty like | 1,024 elements | 249.0 | 121.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 350.0 | 170.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,700.0 | 8,100.0 | 2.06× faster |
| bitwise or | 3 elements | 282.3 | 136.8 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,200.0 | 7,850.0 | 2.06× faster |
| linspace: dtype=float64 | 512 samples | 3,500.0 | 1,695.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,650.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| normalize | 1,024 elements | 1,978.7 | 955.0 | 2.07× faster |
| signbit | 3 elements | 272.5 | 131.5 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 528.3 | 254.4 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 7,600.0 | 2.08× faster |
| isinf | 3 elements | 274.5 | 132.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,323.3 | 635.7 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,700.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 7,450.0 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 813.7 | 388.3 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| repeat | 1,024 elements | 1,728.5 | 821.5 | 2.10× faster |
| atleast 2d | 1,024 elements | 403.5 | 191.5 | 2.11× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| isnan | 3 elements | 278.5 | 132.0 | 2.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,400.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,650.0 | 2.11× faster |
| arange | 3 elements | 287.1 | 135.6 | 2.12× faster |
| logical and | 3 elements | 288.4 | 136.2 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| sinh | 1,024 elements | 4,932.5 | 2,329.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 4,650.0 | 2.12× faster |
| array split | 1,024 elements | 4,078.0 | 1,923.5 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,630.0 | 1,240.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,650.0 | 2.12× faster |
| round.decimals | 3 elements | 1,566.0 | 738.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 960.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 3,539.4 | 1,662.0 | 2.13× faster |
| hypot | 3 elements | 283.2 | 132.9 | 2.13× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,450.0 | 2.14× faster |
| around.decimals | 3 elements | 1,546.5 | 722.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 256.5 | 119.5 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 2,700.0 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 284.3 | 132.2 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 3,170.0 | 2.16× faster |
| isfinite | 3 elements | 281.0 | 130.0 | 2.16× faster |
| full like | 1,024 elements | 874.5 | 404.5 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 516.1 | 238.4 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,430.0 | 660.0 | 2.17× faster |
| atleast 2d | 3 elements | 415.0 | 191.5 | 2.17× faster |
| operator.floordiv | 3 elements | 302.3 | 139.4 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,020.0 | 1,390.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,150.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,220.0 | 560.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.multiply | 1,024 elements, int64 | 800.7 | 366.1 | 2.19× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,630.0 | 3,940.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 4,225.0 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 288.1 | 130.7 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| operator.left shift | 3 elements | 290.7 | 131.3 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,480.0 | 1,120.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 315.0 | 2.22× faster |
| shape | 1,024 elements | 178.0 | 80.0 | 2.23× faster |
| shape | 3 elements | 177.5 | 79.5 | 2.23× faster |
| split | 1,024 elements | 4,567.0 | 2,043.0 | 2.24× faster |
| copy | 1,024 elements | 528.5 | 236.0 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 284.2 | 126.8 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 296.7 | 132.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| minimum | 3 elements | 284.4 | 126.3 | 2.25× faster |
| linalg.norm | 1,024 elements | 1,250.8 | 554.6 | 2.26× faster |
| Output reuse: multiply | 512 × 3, float64 | 700.0 | 310.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| arctan2 | 3 elements | 291.1 | 128.1 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| ones like | 1,024 elements | 1,013.5 | 444.5 | 2.28× faster |
| bitwise not | 3 elements | 244.6 | 107.2 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| result type | 1,024 elements | 152.6 | 66.5 | 2.29× faster |
| concatenate | 1,024 elements | 1,073.0 | 467.5 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 287.6 | 125.2 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: subtract | 512 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 452.4 | 196.3 | 2.30× faster |
| result type | 3 elements | 153.6 | 66.6 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 288.8 | 125.2 | 2.31× faster |
| copy | 3 elements | 351.0 | 152.0 | 2.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 485.0 | 210.0 | 2.31× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 283.5 | 122.6 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| maximum | 3 elements | 290.4 | 125.5 | 2.31× faster |
| integer maximum | 3 elements, int64 | 263.7 | 113.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 17,500.0 | 7,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| operator.xor | 3 elements | 299.6 | 128.2 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 290.7 | 124.3 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 655.0 | 280.0 | 2.34× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 620.0 | 265.0 | 2.34× faster |
| Arguments: index range | 512 × 3, float64 | 17,905.0 | 7,630.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 253.0 | 107.5 | 2.35× faster |
| operator.right shift | 3 elements | 293.2 | 124.4 | 2.36× faster |
| Arguments: interp period | 512 elements | 11,140.0 | 4,720.0 | 2.36× faster |
| arccos | 3 elements | 253.4 | 107.3 | 2.36× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 306.0 | 129.5 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| tan | 3 elements | 256.8 | 108.5 | 2.37× faster |
| array split | 3 elements | 3,596.0 | 1,518.0 | 2.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 6,200.0 | 2.37× faster |
| sin | 3 elements | 258.6 | 108.9 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 295.6 | 124.2 | 2.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| invert | 3 elements | 256.3 | 107.5 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,300.0 | 2.40× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,550.0 | 3,150.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,300.0 | 6,800.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,300.0 | 6,800.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| isclose | 1,024 elements | 10,904.0 | 4,535.0 | 2.40× faster |
| cos | 3 elements | 255.6 | 106.3 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 283.5 | 117.7 | 2.41× faster |
| array equal | 1,024 elements | 1,351.5 | 561.0 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| transpose | 1 × 3 | 291.0 | 120.5 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 300.0 | 124.2 | 2.42× faster |
| split | 3 elements | 3,946.0 | 1,633.5 | 2.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,430.0 | 590.0 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 300.6 | 124.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 1,330.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 264.0 | 108.7 | 2.43× faster |
| bitwise invert | 3 elements | 248.7 | 102.3 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| integer positive | 3 elements, int64 | 248.0 | 102.0 | 2.43× faster |
| Array method: all | 1,024 elements | 1,184.5 | 486.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,930.0 | 790.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,150.0 | 6,200.0 | 2.44× faster |
| array equiv | 1,024 elements | 1,547.0 | 632.5 | 2.45× faster |
| transpose | 16 × 64 | 295.0 | 120.5 | 2.45× faster |
| positive | 3 elements | 250.3 | 102.2 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,200.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| count nonzero | 3 elements | 247.0 | 100.5 | 2.46× faster |
| integer negative | 3 elements, int64 | 259.4 | 105.5 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 249.9 | 101.6 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,300.0 | 6,600.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| arcsinh | 1,024 elements | 6,720.0 | 2,720.0 | 2.47× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 460.0 | 2.48× faster |
| negative | 3 elements | 247.9 | 100.0 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 485.2 | 195.1 | 2.49× faster |
| integer abs | 3 elements, int64 | 253.6 | 101.7 | 2.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| logical not | 3 elements | 258.1 | 103.2 | 2.50× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 690.0 | 275.0 | 2.51× faster |
| integer operator.multiply | 3 elements, int64 | 294.9 | 117.5 | 2.51× faster |
| bool | scalar 3 | 193.5 | 77.0 | 2.51× faster |
| unravel index | 3 elements | 535.5 | 213.0 | 2.51× faster |
| bool | scalar 1,024 | 192.5 | 76.5 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 338.5 | 133.5 | 2.54× faster |
| sign | 3 elements | 261.7 | 103.2 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,450.0 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,930.0 | 1,540.0 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 450.0 | 2.56× faster |
| take | 1,024 elements | 2,462.5 | 960.0 | 2.57× faster |
| sqrt | 3 elements | 252.2 | 98.2 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,350.0 | 4,020.0 | 2.57× faster |
| frombuffer.offset | 3 elements | 340.5 | 132.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 258.4 | 99.7 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,600.0 | 6,400.0 | 2.59× faster |
| arccos | 1,024 elements | 4,544.4 | 1,750.2 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| absolute | 3 elements | 252.1 | 96.9 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 260.1 | 99.8 | 2.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,670.0 | 640.0 | 2.61× faster |
| Array method: max | 3 elements | 412.7 | 157.5 | 2.62× faster |
| column stack | 1,024 elements | 2,443.0 | 931.5 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Array protocol: iter | 1,024 int64 elements | 20,494.0 | 7,739.2 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,525.0 | 2,830.0 | 2.66× faster |
| fliplr | 3 elements | 278.5 | 104.5 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,895.0 | 710.0 | 2.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,349.0 | 7,617.4 | 2.67× faster |
| nonzero | 3 elements | 412.0 | 154.0 | 2.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,145.0 | 4,520.0 | 2.69× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| divmod | 3 elements | 637.6 | 236.2 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| abs | 3 elements | 264.1 | 97.7 | 2.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| integer true divide | 1,024 elements, int64 | 1,721.3 | 631.2 | 2.73× faster |
| fliplr | 1,024 elements | 282.5 | 103.5 | 2.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 600.0 | 2.73× faster |
| linspace: dtype=int64 | 512 samples | 4,560.0 | 1,665.0 | 2.74× faster |
| integer divide | 1,024 elements, int64 | 1,822.4 | 665.0 | 2.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| reshape | 1,024 elements | 461.5 | 167.5 | 2.76× faster |
| integer operator.negative | 3 elements, int64 | 275.1 | 99.6 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: min | 3 elements | 410.5 | 148.0 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 263.3 | 94.7 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 267.2 | 96.0 | 2.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,445.0 | 4,795.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| array equiv | 3 elements | 1,119.0 | 396.0 | 2.83× faster |
| unravel index | 1,024 elements | 1,966.5 | 695.5 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 3,900.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| indices | 32 × 32 | 2,847.0 | 1,003.5 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,545.0 | 1,600.0 | 2.84× faster |
| squared distance | 1,024 elements | 1,393.8 | 489.8 | 2.85× faster |
| Array method: sum | 1,024 elements | 618.1 | 216.9 | 2.85× faster |
| Array method: astype | 1,024 elements | 647.1 | 226.6 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| diag | 32 elements | 1,013.5 | 354.5 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,100.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector negation | pre-existing rows | 265.7 | 92.6 | 2.87× faster |
| matmul | 1,024 elements | 984.8 | 343.2 | 2.87× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,900.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,700.0 | 590.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| Output reuse: var | 512 × 3, float64 | 13,385.0 | 4,635.0 | 2.89× faster |
| allclose | 1,024 elements | 12,858.5 | 4,452.0 | 2.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,772.4 | 612.9 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| intp | scalar 1,024 | 217.0 | 75.0 | 2.89× faster |
| Array method: prod | 3 elements | 475.5 | 163.5 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| outer | 1,024 elements | 7,187.0 | 2,462.5 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| integer operator.absolute | 3 elements, int64 | 292.9 | 100.2 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: index range | 8 × 3, float64 | 1,305.0 | 445.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| int64 | scalar 3 | 220.5 | 75.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| eye | 32 × 32 | 1,032.0 | 350.0 | 2.95× faster |
| 2D vector negation | pre-existing rows | 262.8 | 89.1 | 2.95× faster |
| Array method: any | 3 elements | 769.5 | 260.0 | 2.96× faster |
| intp | scalar 3 | 220.5 | 74.5 | 2.96× faster |
| column stack | 3 elements | 1,325.5 | 447.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 267.0 | 90.0 | 2.97× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 1,020.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,310.0 | 440.0 | 2.98× faster |
| int64 | scalar 1,024 | 222.5 | 74.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 283.0 | 94.2 | 3.00× faster |
| sort | 3 elements, non-monotonic | 602.5 | 200.5 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,525.0 | 4,500.0 | 3.01× faster |
| array equal | 3 elements | 975.5 | 323.5 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 582.3 | 193.1 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,200.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,650.0 | 2,200.0 | 3.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 554.7 | 183.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,305.0 | 1,420.0 | 3.03× faster |
| diag | 3 elements | 782.5 | 258.0 | 3.03× faster |
| Arguments: var correction | 512 × 3, float64 | 14,355.0 | 4,730.0 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| random.rand | 3 elements | 424.0 | 139.5 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| reshape | 3 elements | 464.0 | 152.5 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 590.2 | 193.1 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 590.9 | 191.6 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 770.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 482.6 | 156.1 | 3.09× faster |
| matmul | 3 elements | 504.0 | 162.9 | 3.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 585.7 | 189.3 | 3.09× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,580.0 | 510.0 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 592.3 | 190.8 | 3.10× faster |
| eye | 2 × 2 | 762.5 | 245.5 | 3.11× faster |
| Output reuse: equal | 8 × 3, float64 | 435.0 | 140.0 | 3.11× faster |
| Output reuse: greater equal | 8 × 3, float64 | 435.0 | 140.0 | 3.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,430.0 | 1,425.0 | 3.11× faster |
| Output reuse: std | 512 × 3, float64 | 13,935.0 | 4,480.0 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 780.0 | 3.12× faster |
| 2D vector addition | indexed row, tuple as right operand | 562.9 | 180.5 | 3.12× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,065.0 | 340.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 592.5 | 189.0 | 3.13× faster |
| Arguments: searchsorted right | 8 elements | 690.0 | 220.0 | 3.14× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 255.0 | 3.14× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 140.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,100.0 | 4,470.0 | 3.15× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 571.8 | 181.2 | 3.16× faster |
| 3D vector addition | indexed row, tuple as right operand | 576.5 | 182.4 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,485.0 | 3.16× faster |
| linalg.det | 32 × 32 | 6,471.4 | 2,043.9 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,350.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 1,165.0 | 3.20× faster |
| vstack | 1,024 elements | 2,020.5 | 631.0 | 3.20× faster |
| diff | 1,024 elements | 1,587.0 | 495.5 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,085.0 | 650.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,055.0 | 640.0 | 3.21× faster |
| operator.matmul | 1,024 elements | 928.0 | 289.0 | 3.21× faster |
| vstack | 3 elements | 1,412.5 | 439.5 | 3.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 586.1 | 182.2 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,100.0 | 4,350.0 | 3.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 740.0 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,865.0 | 4,560.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| determinant | 32 × 32 | 6,391.1 | 1,939.2 | 3.30× faster |
| Arguments: unique equal nan | 512 elements | 7,870.0 | 2,380.0 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 610.0 | 3.31× faster |
| trace | 32 × 32 | 757.0 | 228.5 | 3.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 584.9 | 175.9 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,526.1 | 1,357.8 | 3.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 740.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 530.0 | 3.34× faster |
| nonzero | 1,024 elements | 3,021.0 | 904.0 | 3.34× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,310.0 | 390.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| stack | 1,024 elements | 1,846.5 | 548.2 | 3.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,125.0 | 2,110.0 | 3.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 690.0 | 3.38× faster |
| diff | 3 elements | 1,315.5 | 388.5 | 3.39× faster |
| inner | 1,024 elements | 964.0 | 284.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 855.5 | 252.0 | 3.39× faster |
| broadcast arrays | 3 elements | 854.5 | 251.5 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,870.0 | 550.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,765.0 | 4,320.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 3D vector addition | indexed row, tuple as left operand | 620.0 | 181.1 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 613.9 | 179.3 | 3.42× faster |
| Array protocol: iter | 3 int64 elements | 412.9 | 120.5 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 588.5 | 171.7 | 3.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,625.0 | 1,340.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,100.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 2,000.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 480.0 | 3.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 505.2 | 145.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,340.0 | 1,530.0 | 3.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| trace | 1 × 3 | 753.0 | 214.5 | 3.51× faster |
| integer divide | 3 elements, int64 | 603.8 | 171.4 | 3.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 489.3 | 138.4 | 3.54× faster |
| 2D vector addition | existing row, tuple as right operand | 477.0 | 134.9 | 3.54× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,735.0 | 490.0 | 3.54× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 478.4 | 135.1 | 3.54× faster |
| Output reuse: take | 512 × 3, float64 | 3,480.0 | 980.0 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 619.2 | 174.1 | 3.56× faster |
| dot | 1,024 elements | 883.3 | 248.3 | 3.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 5,900.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,990.0 | 1,120.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,850.0 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,855.0 | 1,080.0 | 3.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| cross | 1,024 × 3 | 18,066.0 | 5,043.1 | 3.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 487.0 | 135.8 | 3.59× faster |
| 2D vector addition | existing row, tuple as left operand | 484.8 | 135.1 | 3.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 489.5 | 136.2 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,150.0 | 3.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,300.0 | 5,900.0 | 3.61× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 494.7 | 137.0 | 3.61× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 471.0 | 130.4 | 3.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 499.2 | 138.0 | 3.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,180.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,100.0 | 3.62× faster |
| ravel multi index | 3 elements | 660.5 | 182.5 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,000.0 | 3.62× faster |
| 3D vector addition | existing row, tuple as left operand | 499.4 | 136.8 | 3.65× faster |
| rollaxis | 1 × 3 | 540.5 | 148.0 | 3.65× faster |
| positive | 1,024 elements | 683.7 | 187.1 | 3.65× faster |
| all | 1,024 elements | 1,603.8 | 438.3 | 3.66× faster |
| moveaxis | 16 × 64 | 1,792.5 | 489.5 | 3.66× faster |
| moveaxis | 1 × 3 | 1,791.5 | 489.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| rollaxis | 16 × 64 | 541.0 | 147.5 | 3.67× faster |
| 3D vector subtraction | existing row, tuple as left operand | 503.8 | 137.1 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,000.0 | 3.67× faster |
| 3D vector addition | existing row, tuple as right operand | 528.0 | 142.9 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 503.3 | 136.1 | 3.70× faster |
| flatnonzero | 1,024 elements | 3,536.0 | 953.5 | 3.71× faster |
| integer true divide | 3 elements, int64 | 597.9 | 160.6 | 3.72× faster |
| identity | 32 × 32 | 1,427.0 | 383.0 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 492.7 | 131.9 | 3.74× faster |
| take | 3 elements | 637.0 | 170.5 | 3.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,510.0 | 670.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| distance | 1,024 elements | 1,956.7 | 520.6 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,650.0 | 2,800.0 | 3.80× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,750.0 | 460.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| squared length | 1,024 elements | 878.2 | 229.9 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 482.0 | 126.1 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 300.0 | 3.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 490.0 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 495.2 | 129.0 | 3.84× faster |
| rad2deg | 1,024 elements | 1,221.7 | 317.6 | 3.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,450.0 | 1,670.0 | 3.86× faster |
| degrees | 1,024 elements | 1,221.0 | 315.3 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| nansum | 1,024 elements, finite/NaN | 4,452.5 | 1,147.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,625.0 | 1,445.0 | 3.89× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,220.0 | 3.89× faster |
| interp.unordered | 1,024 elements | 42,285.5 | 10,845.5 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,600.0 | 3.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,750.0 | 3.93× faster |
| meshgrid | two 32-element vectors | 7,269.5 | 1,847.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| vecdot | 3 elements | 493.5 | 125.0 | 3.95× faster |
| identity | 2 × 2 | 1,101.5 | 277.5 | 3.97× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 150.0 | 4.00× faster |
| unique: return index | 512 elements | 13,200.0 | 3,280.0 | 4.02× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| Arguments: ones like shape | 8 × 3, float64 | 895.0 | 220.0 | 4.07× faster |
| broadcast shapes | 3 elements | 835.0 | 205.0 | 4.07× faster |
| full like | 3 elements | 687.5 | 168.0 | 4.09× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 740.0 | 4.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 460.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 450.0 | 4.11× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 410.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 845.0 | 205.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| interp.unordered | 3 elements | 673.0 | 163.0 | 4.13× faster |
| operator.matmul | 3 elements | 498.0 | 120.5 | 4.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 645.0 | 4.14× faster |
| Array protocol: repr | 1,024 int64 elements | 16,612.5 | 4,010.9 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 870.0 | 210.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 210.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| stack | 3 elements | 1,413.8 | 341.2 | 4.14× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 380.0 | 4.16× faster |
| searchsorted | 3 elements | 615.0 | 147.5 | 4.17× faster |
| integer operator.true divide | 3 elements, int64 | 596.8 | 142.9 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,170.0 | 280.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| flatnonzero | 3 elements | 944.5 | 225.5 | 4.19× faster |
| where | 3 elements | 568.8 | 135.1 | 4.21× faster |
| full | 3 elements | 530.5 | 126.0 | 4.21× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,765.0 | 1,130.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,264.0 | 1,009.5 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,285.0 | 540.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,955.0 | 460.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,735.0 | 1,330.0 | 4.31× faster |
| std | 1,024 elements | 6,098.5 | 1,413.0 | 4.32× faster |
| broadcast to | 3 elements | 1,546.0 | 357.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,530.0 | 810.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,750.0 | 400.0 | 4.38× faster |
| ix  | 1,024 elements | 1,517.0 | 346.2 | 4.38× faster |
| broadcast to | 1,024 elements | 1,578.0 | 359.5 | 4.39× faster |
| interp | 3 elements | 676.0 | 154.0 | 4.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| ix  | 3 elements | 1,515.9 | 343.1 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,950.0 | 440.0 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 500.0 | 4.44× faster |
| repeat | 3 elements | 619.0 | 139.0 | 4.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,330.0 | 520.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,155.0 | 6,905.0 | 4.51× faster |
| Array method: mean | 1,024 elements | 1,654.0 | 365.5 | 4.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,870.0 | 630.0 | 4.56× faster |
| expand dims | 3 elements | 1,057.5 | 232.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| expand dims | 1,024 elements | 1,085.5 | 236.5 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,100.0 | 7,170.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| inner | 3 elements | 528.0 | 112.5 | 4.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,350.0 | 500.0 | 4.70× faster |
| Array method: all | 3 elements | 713.1 | 151.5 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,310.0 | 490.0 | 4.71× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,745.0 | 790.0 | 4.74× faster |
| ravel multi index | 1,024 elements | 3,702.5 | 779.5 | 4.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| argmax | 3 elements | 690.0 | 145.0 | 4.76× faster |
| Array method: sum | 3 elements | 439.7 | 92.4 | 4.76× faster |
| fabs | 1,024 elements | 1,546.0 | 321.5 | 4.81× faster |
| Array method: any | 1,024 elements | 1,256.5 | 261.0 | 4.81× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,420.0 | 710.0 | 4.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,263.5 | 261.0 | 4.84× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 45,800.0 | 9,400.0 | 4.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,515.0 | 310.0 | 4.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,975.0 | 2,040.0 | 4.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,980.0 | 2,040.0 | 4.89× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,725.0 | 5,870.0 | 4.89× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 605.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 300.0 | 5.00× faster |
| hstack | 1,024 elements | 1,609.7 | 321.8 | 5.00× faster |
| array | 1,024 elements | 21,039.0 | 4,181.6 | 5.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 470.0 | 5.03× faster |
| argmin | 3 elements | 713.5 | 141.5 | 5.04× faster |
| 2D vector cross product | pre-existing rows | 352.3 | 69.5 | 5.07× faster |
| sum | 1,024 elements | 1,130.5 | 221.9 | 5.09× faster |
| around | 3 elements | 688.5 | 135.0 | 5.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,755.0 | 5,210.0 | 5.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,780.0 | 5,200.0 | 5.15× faster |
| argsort | 3 elements, non-monotonic | 789.0 | 153.0 | 5.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,000.0 | 5,150.0 | 5.24× faster |
| meshgrid | two 3-element vectors | 6,812.5 | 1,296.0 | 5.26× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 180.0 | 5.28× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,355.0 | 5,180.0 | 5.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 560.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,030.0 | 4,680.0 | 5.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.0 | 630.0 | 5.35× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,010.0 | 4,670.0 | 5.36× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,370.0 | 440.0 | 5.39× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| zeros like | 1,024 elements | 972.2 | 179.8 | 5.41× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 155.0 | 5.42× faster |
| Output reuse: radians | 512 × 3, float64 | 1,745.0 | 320.0 | 5.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,510.0 | 4,630.0 | 5.51× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 650.0 | 5.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| dot | 3 elements | 418.2 | 73.8 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 140.0 | 5.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| deg2rad | 1,024 elements | 1,216.4 | 210.5 | 5.78× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 140.0 | 5.79× faster |
| radians | 1,024 elements | 1,215.5 | 209.7 | 5.80× faster |
| 3D vector dot product | pre-existing rows | 418.1 | 71.7 | 5.83× faster |
| round | 3 elements | 652.7 | 111.8 | 5.84× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,095.0 | 4,630.0 | 5.85× faster |
| 2D vector dot product | pre-existing rows | 421.4 | 71.5 | 5.89× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 34,875.0 | 5,900.0 | 5.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 8,340.0 | 1,410.0 | 5.91× faster |
| argwhere | 1,024 elements | 4,223.4 | 712.5 | 5.93× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 165.0 | 5.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 150.0 | 6.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,815.0 | 460.0 | 6.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: prod | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,445.0 | 3,600.0 | 6.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,185.0 | 190.0 | 6.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 290.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,850.0 | 920.0 | 6.36× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 45,700.0 | 7,150.0 | 6.39× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 140.0 | 6.43× faster |
| diagflat | 32 elements | 2,687.5 | 408.5 | 6.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 430.0 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,580.0 | 240.0 | 6.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Array method: mean | 3 elements | 1,674.0 | 253.0 | 6.62× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 410.0 | 6.63× faster |
| Arguments: interp period | 8 elements | 6,510.0 | 980.0 | 6.64× faster |
| cumsum | 3 elements | 897.0 | 135.0 | 6.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,170.0 | 175.0 | 6.69× faster |
| Arguments: unique options | 512 elements | 22,035.0 | 3,290.0 | 6.70× faster |
| prod | 3 elements | 912.5 | 134.5 | 6.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| ones like | 3 elements | 875.0 | 128.0 | 6.84× faster |
| unique: return index | 8 elements | 2,880.0 | 420.0 | 6.86× faster |
| mean | 1,024 elements | 1,900.0 | 275.5 | 6.90× faster |
| 3D vector squared length | pre-existing rows | 444.3 | 63.8 | 6.96× faster |
| outer | 3 elements | 1,276.5 | 179.0 | 7.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 48,500.0 | 6,800.0 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 3,425.0 | 480.0 | 7.14× faster |
| tile | 1,024 elements | 2,264.5 | 313.5 | 7.22× faster |
| any | 3 elements | 1,188.0 | 164.0 | 7.24× faster |
| isneginf | 3 elements | 904.0 | 124.5 | 7.26× faster |
| clip | 3 elements | 1,262.1 | 173.8 | 7.26× faster |
| Output reuse: all | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| Output reuse: any | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| squared length | 3 elements | 451.9 | 61.0 | 7.41× faster |
| interp.periodic | 3 elements | 5,956.0 | 803.5 | 7.41× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 190.0 | 7.42× faster |
| 2D vector squared length | pre-existing rows | 445.8 | 60.0 | 7.43× faster |
| ones | 3 elements | 645.1 | 86.4 | 7.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,555.0 | 1,810.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| ptp | 3 elements | 1,445.5 | 192.5 | 7.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.0 | 1,650.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 250.0 | 7.60× faster |
| diagflat | 3 elements | 2,387.5 | 311.5 | 7.66× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,150.0 | 150.0 | 7.67× faster |
| zeros like | 3 elements | 745.2 | 96.6 | 7.71× faster |
| hstack | 3 elements | 1,081.5 | 139.6 | 7.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,785.0 | 1,640.0 | 7.80× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 198,080.0 | 25,255.0 | 7.84× faster |
| random.uniform | 3 elements | 1,411.5 | 178.0 | 7.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 130.0 | 8.08× faster |
| amin | 3 elements | 874.1 | 108.1 | 8.09× faster |
| cumprod | 3 elements | 843.1 | 103.8 | 8.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 140.0 | 8.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 140.0 | 8.14× faster |
| amax | 3 elements | 880.0 | 107.7 | 8.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,220.0 | 270.0 | 8.22× faster |
| indices | 2 × 2 | 1,668.5 | 202.5 | 8.24× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,430.0 | 170.0 | 8.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 200.0 | 8.50× faster |
| linspace: dtype=float64 | 8 samples | 3,200.0 | 370.0 | 8.65× faster |
| linspace: dtype=bool | 8 samples | 3,210.0 | 370.0 | 8.68× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,335.0 | 150.0 | 8.90× faster |
| sum | 3 elements | 922.0 | 101.6 | 9.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| roll | 1,024 elements | 4,024.0 | 438.0 | 9.19× faster |
| squared distance | 3 elements | 720.0 | 78.2 | 9.21× faster |
| isposinf | 3 elements | 1,146.5 | 124.5 | 9.21× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 280.0 | 9.21× faster |
| linspace: retstep=True | 8 samples | 2,770.0 | 300.0 | 9.23× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 3D vector squared distance | pre-existing rows | 711.4 | 74.5 | 9.55× faster |
| linspace | 1,024 elements | 3,400.6 | 354.4 | 9.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,175.0 | 850.0 | 9.62× faster |
| distance | 3 elements | 1,205.9 | 124.2 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| 3D vector distance | pre-existing rows | 1,131.6 | 115.4 | 9.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,630.0 | 470.0 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 700.0 | 9.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,510.0 | 250.0 | 10.04× faster |
| 3D vector length (norm) | pre-existing rows | 822.9 | 81.9 | 10.05× faster |
| any | 1,024 elements | 1,650.5 | 164.0 | 10.06× faster |
| 2D vector squared distance | pre-existing rows | 722.3 | 71.3 | 10.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| nansum | 3 elements, finite/NaN | 2,384.0 | 234.0 | 10.19× faster |
| 2D vector length (norm) | pre-existing rows | 820.3 | 80.5 | 10.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| linalg.norm | 3 elements | 857.1 | 82.2 | 10.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,505.0 | 240.0 | 10.44× faster |
| mean | 3 elements | 1,688.0 | 159.0 | 10.62× faster |
| 2D vector distance | pre-existing rows | 1,203.9 | 113.3 | 10.63× faster |
| all | 3 elements | 1,137.5 | 106.3 | 10.70× faster |
| random.randint | 3 elements | 2,519.0 | 234.0 | 10.76× faster |
| determinant | 3 × 3 | 1,492.9 | 138.6 | 10.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 180.0 | 10.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 250.0 | 10.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,650.0 | 700.0 | 10.93× faster |
| linalg.det | 3 × 3 | 1,552.8 | 141.7 | 10.96× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 200.0 | 11.65× faster |
| tile | 3 elements | 1,746.0 | 142.0 | 12.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 600.0 | 12.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,765.0 | 140.0 | 12.61× faster |
| argwhere | 3 elements | 1,413.9 | 110.7 | 12.77× faster |
| unique: return counts | 8 elements | 5,000.0 | 390.0 | 12.82× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,720.0 | 210.0 | 12.95× faster |
| Output reuse: var | 8 × 3, float64 | 5,490.0 | 420.0 | 13.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| nanmax | 3 elements, finite/NaN | 1,711.5 | 124.5 | 13.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 450.0 | 13.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| roll | 3 elements | 3,708.5 | 267.0 | 13.89× faster |
| normalize | 3 elements | 1,285.3 | 91.7 | 14.02× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,350.0 | 450.0 | 14.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,105.0 | 640.0 | 14.23× faster |
| Output reuse: std | 8 × 3, float64 | 5,835.0 | 410.0 | 14.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| nanmin | 3 elements, finite/NaN | 1,717.0 | 120.0 | 14.31× faster |
| 3D vector normalization | pre-existing rows | 1,309.7 | 91.2 | 14.36× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,155.0 | 150.0 | 14.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 500.0 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 500.0 | 14.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 500.0 | 14.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,530.0 | 515.0 | 14.62× faster |
| unique: axis=0, return counts | 512 × 2 | 137,445.0 | 9,310.0 | 14.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,550.0 | 170.0 | 15.00× faster |
| linspace | 3 elements | 2,691.5 | 174.2 | 15.45× faster |
| 2D vector normalization | pre-existing rows | 1,382.9 | 88.9 | 15.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: unique options | 8 elements | 9,110.0 | 570.0 | 15.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| unique: axis=0, return index | 512 × 2 | 154,025.0 | 9,420.0 | 16.35× faster |
| Arguments: unique equal nan | 8 elements | 5,090.0 | 310.0 | 16.42× faster |
| Array protocol: contains | 3 int64 elements | 988.0 | 59.9 | 16.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,015.0 | 9,235.0 | 16.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 400.0 | 16.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 350.0 | 17.43× faster |
| Arguments: var ddof | 8 × 3, float64 | 6,070.0 | 340.0 | 17.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 350.0 | 17.86× faster |
| Arguments: var correction | 8 × 3, float64 | 5,630.0 | 310.0 | 18.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,560.0 | 300.0 | 18.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,915.0 | 300.0 | 19.72× faster |
| Arguments: std correction | 8 × 3, float64 | 5,950.0 | 300.0 | 19.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,375.0 | 320.0 | 19.92× faster |
| unique | 3 elements | 3,900.0 | 191.6 | 20.35× faster |
| std | 3 elements | 5,526.0 | 205.5 | 26.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,845.0 | 680.0 | 27.71× faster |
| unique: axis=0, return index | 8 × 2 | 15,160.0 | 470.0 | 32.26× faster |
| isclose | 3 elements | 8,752.5 | 266.5 | 32.84× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,165.0 | 550.0 | 36.66× faster |
| unique: axis=0, return counts | 8 × 2 | 17,350.0 | 430.0 | 40.35× faster |
| allclose | 3 elements | 9,984.0 | 191.5 | 52.14× faster |
| cross | 3 elements | 10,687.0 | 97.9 | 109.16× faster |
| 3D vector cross product | pre-existing rows | 10,665.0 | 96.2 | 110.86× faster |
| Array protocol: repr | 3 int64 elements | 11,870.5 | 90.1 | 131.75× faster |
| coplanar | 4 points | 12,996.0 | 67.5 | 192.53× faster |
| coplanar | 1,024 points | 808,912.5 | 988.5 | 818.32× faster |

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
