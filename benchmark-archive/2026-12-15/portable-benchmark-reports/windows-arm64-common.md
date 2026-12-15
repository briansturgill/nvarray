# nvarray common-path full benchmark (arm64, windows)

Measured on December 15, 2026 on Fred Windows ARM64 with MSVC and Zig 0.17.1. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:42 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1849/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.79× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| minimum **NumPy wins** | 1,024 elements | 499.1 | 2,071.9 | 4.15× slower |
| maximum **NumPy wins** | 1,024 elements | 506.7 | 1,939.0 | 3.83× slower |
| argmin **NumPy wins** | 1,024 elements | 1,191.0 | 4,032.0 | 3.39× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,510.0 | 3.28× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,490.0 | 3.24× slower |
| argmax **NumPy wins** | 1,024 elements | 1,199.5 | 3,431.0 | 2.86× slower |
| Array method: max **NumPy wins** | 1,024 elements | 517.4 | 1,400.7 | 2.71× slower |
| Array method: min **NumPy wins** | 1,024 elements | 518.0 | 1,370.7 | 2.65× slower |
| fmax **NumPy wins** | 1,024 elements | 527.0 | 1,370.0 | 2.60× slower |
| fmin.different **NumPy wins** | 1,024 elements | 504.5 | 1,216.5 | 2.41× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 905.0 | 2,180.0 | 2.41× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,400.0 | 2.40× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,160.0 | 2.37× slower |
| trunc **NumPy wins** | 1,024 elements | 454.5 | 1,072.5 | 2.36× slower |
| rint **NumPy wins** | 1,024 elements | 448.0 | 1,043.0 | 2.33× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 430.0 | 980.0 | 2.28× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 440.0 | 980.0 | 2.23× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,050.0 | 2,300.0 | 2.19× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,740.0 | 2.15× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,660.0 | 2.05× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,760.0 | 2.05× slower |
| fmin **NumPy wins** | 1,024 elements | 535.0 | 1,076.5 | 2.01× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| right shift **NumPy wins** | 1,024 elements | 532.0 | 1,056.9 | 1.99× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 815.0 | 1,530.0 | 1.88× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 556.8 | 1,045.0 | 1.88× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 810.0 | 1,510.0 | 1.86× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 690.0 | 1,270.0 | 1.84× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,005.0 | 1,830.0 | 1.82× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,590.0 | 4,520.0 | 1.75× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,465.0 | 16,358.0 | 1.73× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 400.0 | 690.0 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| ptp **NumPy wins** | 1,024 elements | 1,593.0 | 2,729.5 | 1.71× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,250.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,811.5 | 6,428.0 | 1.69× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,000.0 | 1.67× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 690.0 | 1,150.0 | 1.67× slower |
| isnan **NumPy wins** | 1,024 elements | 431.0 | 698.5 | 1.62× slower |
| isfinite **NumPy wins** | 1,024 elements | 433.5 | 690.0 | 1.59× slower |
| isinf **NumPy wins** | 1,024 elements | 436.0 | 693.5 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,570.0 | 4,070.0 | 1.58× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 960.0 | 1,500.0 | 1.56× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,441.5 | 2,147.2 | 1.49× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 845.0 | 1,255.0 | 1.49× slower |
| copysign **NumPy wins** | 1,024 elements | 733.0 | 1,071.0 | 1.46× slower |
| left shift **NumPy wins** | 1,024 elements | 514.3 | 734.7 | 1.43× slower |
| logical xor **NumPy wins** | 1,024 elements | 929.7 | 1,323.9 | 1.42× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,700.0 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,608.5 | 6,480.5 | 1.41× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 3,500.0 | 1.40× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 655.0 | 1.39× slower |
| amax **NumPy wins** | 1,024 elements | 988.1 | 1,351.1 | 1.37× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 780.0 | 1,060.0 | 1.36× slower |
| divmod **NumPy wins** | 1,024 elements | 7,846.1 | 10,655.0 | 1.36× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 533.2 | 723.4 | 1.36× slower |
| amin **NumPy wins** | 1,024 elements | 983.0 | 1,326.8 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,501.1 | 10,077.5 | 1.34× slower |
| logical and **NumPy wins** | 1,024 elements | 1,013.8 | 1,355.3 | 1.34× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,633.6 | 2,150.9 | 1.32× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,405.1 | 1,840.5 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 493.1 | 645.6 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,406.9 | 1,840.4 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,400.0 | 1.31× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,186.5 | 10,660.0 | 1.30× slower |
| divide **NumPy wins** | 1,024 elements | 496.7 | 646.5 | 1.30× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 18,200.0 | 1.30× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,422.4 | 1,823.5 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,450.0 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,250.0 | 18,200.0 | 1.28× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,975.5 | 15,275.0 | 1.28× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,400.0 | 1.27× slower |
| sign **NumPy wins** | 1,024 elements | 957.6 | 1,213.2 | 1.27× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,408.4 | 1,735.6 | 1.23× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,200.0 | 2,660.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,900.0 | 18,000.0 | 1.21× slower |
| signbit **NumPy wins** | 1,024 elements | 412.0 | 497.0 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,426.1 | 1,719.2 | 1.21× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,914.3 | 2,306.3 | 1.20× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 690.0 | 830.0 | 1.20× slower |
| round **NumPy wins** | 1,024 elements | 834.6 | 1,001.2 | 1.20× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,937.0 | 2,319.4 | 1.20× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,410.0 | 16,030.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,100.0 | 18,000.0 | 1.19× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 680.0 | 810.0 | 1.19× slower |
| logical not **NumPy wins** | 1,024 elements | 690.3 | 816.1 | 1.18× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 690.0 | 815.0 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 600.0 | 700.0 | 1.17× slower |
| around **NumPy wins** | 1,024 elements | 891.0 | 1,036.5 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,450.0 | 1.15× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 111.0 | 126.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,780.0 | 14,485.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,400.0 | 1.13× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,270.0 | 2,570.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 628.9 | 704.3 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,450.0 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,500.0 | 13,900.0 | 1.11× slower |
| bitwise and **NumPy wins** | 1,024 elements | 478.5 | 525.1 | 1.10× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 480.3 | 525.6 | 1.09× slower |
| bitwise or **NumPy wins** | 1,024 elements | 482.2 | 525.2 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 76.5 | 82.0 | 1.07× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 13,761.0 | 14,696.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 9,700.0 | 1.05× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 428.6 | 449.3 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| invert **NumPy wins** | 1,024 elements | 430.9 | 448.8 | 1.04× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 495.6 | 515.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 431.9 | 448.8 | 1.04× slower |
| operator.xor **NumPy wins** | 1,024 elements | 496.1 | 514.9 | 1.04× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 496.6 | 515.0 | 1.04× slower |
| bitwise not **NumPy wins** | 1,024 elements | 433.4 | 448.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 447.0 | 457.6 | 1.02× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 445.4 | 455.8 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,015.3 | 1,036.8 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,600.0 | 14,900.0 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 444.2 | 453.2 | 1.02× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 433.8 | 441.7 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 14,600.0 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 449.4 | 454.6 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 9,300.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 453.3 | 456.7 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,600.0 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.5 | 1.01× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 799.9 | 800.0 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 5,200.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| around.decimals | 1,024 elements | 2,150.0 | 2,149.5 | 1.00× faster |
| round.decimals | 1,024 elements | 2,153.0 | 2,149.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.8 | 51.6 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 197.2 | 195.3 | 1.01× faster |
| integer operator.invert | 1,024 elements, int64 | 445.9 | 441.6 | 1.01× faster |
| Array method: tolist | 3 elements | 100.3 | 98.8 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,100.0 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 4,470.0 | 1.02× faster |
| integer operator.less | 1,024 elements, int64 | 467.1 | 449.1 | 1.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,500.0 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 474.7 | 453.1 | 1.05× faster |
| integer absolute | 1,024 elements, int64 | 430.7 | 410.6 | 1.05× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 1,560.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.2 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 3,750.0 | 1.05× faster |
| integer operator.equal | 1,024 elements, int64 | 461.2 | 435.7 | 1.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 2,170.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 9,150.0 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 467.2 | 439.2 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 207.1 | 194.1 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| integer abs | 1,024 elements, int64 | 439.6 | 410.5 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,800.0 | 1.08× faster |
| integer operator.greater | 1,024 elements, int64 | 476.0 | 439.1 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,700.0 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 475.6 | 437.7 | 1.09× faster |
| integer operator.absolute | 1,024 elements, int64 | 443.5 | 404.6 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,600.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 4,600.0 | 1.11× faster |
| integer operator.not equal | 1,024 elements, int64 | 487.1 | 438.7 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,919.5 | 45,759.5 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,159.0 | 50,088.0 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,400.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 2,230.0 | 1.14× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 700.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 136.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,400.0 | 1.15× faster |
| count nonzero | 1,024 elements | 578.0 | 502.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,564.0 | 10,017.3 | 1.15× faster |
| Array method: transpose | 3 elements | 179.0 | 154.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 179.0 | 154.0 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 3,650.0 | 1.16× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,950.0 | 4,250.0 | 1.16× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 1,150.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| pow | 1,024 elements | 6,826.9 | 5,795.7 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,550.0 | 2,150.0 | 1.19× faster |
| power | 1,024 elements | 6,860.5 | 5,781.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,050.0 | 3,400.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,135.0 | 2,620.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 3,470.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,310.0 | 2,740.0 | 1.21× faster |
| hypot | 1,024 elements | 3,039.4 | 2,515.3 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 4,200.0 | 1.21× faster |
| exp | 1,024 elements | 2,304.0 | 1,887.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 375.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,875.0 | 4,770.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,880.0 | 4,770.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 2,100.0 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.2 | 110.2 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 1,240.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,190.0 | 20,140.0 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 3,630.0 | 1.25× faster |
| Array method: ravel | 3 elements | 98.4 | 78.5 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 710.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 3,350.0 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 215.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.5 | 78.4 | 1.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,320.0 | 20,150.0 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 2,050.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,704.5 | 1,335.0 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,725.0 | 20,105.0 | 1.28× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,800.0 | 20,090.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 1,500.0 | 1.30× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 9,200.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,609.0 | 39,543.0 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,495.0 | 20,160.0 | 1.31× faster |
| clip | 1,024 elements | 1,951.8 | 1,483.7 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| power | 3 elements | 271.3 | 205.9 | 1.32× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 9,100.0 | 1.32× faster |
| fromiter | 1,024 elements | 13,605.5 | 10,309.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,267.0 | 35,716.0 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,700.0 | 20,160.0 | 1.32× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,290.0 | 1.33× faster |
| bincount | 1,024 elements | 1,543.0 | 1,162.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.2 | 1,010.9 | 1.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 1,030.0 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| pow | 3 elements | 270.8 | 203.3 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 20,135.0 | 1.33× faster |
| frombuffer.writable | 1,024 elements | 159.0 | 118.5 | 1.34× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,160.0 | 20,110.0 | 1.35× faster |
| add | 3 elements | 251.0 | 185.8 | 1.35× faster |
| log | 1,024 elements | 3,147.5 | 2,329.5 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| subtract | 3 elements | 254.2 | 187.3 | 1.36× faster |
| multiply | 3 elements | 252.6 | 186.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 1,500.0 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| zeros | 1,024 elements | 229.5 | 167.7 | 1.37× faster |
| log2 | 1,024 elements | 3,123.5 | 2,272.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| remainder | 3 elements | 270.8 | 196.0 | 1.38× faster |
| Output reuse: log | 512 × 3, float64 | 4,525.0 | 3,270.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 165.0 | 119.0 | 1.39× faster |
| nvarray | 3 elements | 119.7 | 86.3 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 9,300.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| mod | 3 elements | 272.6 | 195.9 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 9,600.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 9,600.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 9,300.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| zeros | 3 elements | 119.4 | 85.2 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,310.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,350.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| iterable | 1,024 elements | 111.0 | 78.5 | 1.41× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 205.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 520.9 | 368.1 | 1.42× faster |
| nvarray | 1,024 elements | 232.2 | 163.8 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 9,000.0 | 1.42× faster |
| iterable | 3 elements | 111.0 | 78.0 | 1.42× faster |
| frombuffer | 3 elements | 165.5 | 116.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 9,000.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 525.8 | 368.0 | 1.43× faster |
| Array method: reshape | 3 elements | 136.9 | 95.8 | 1.43× faster |
| isneginf | 1,024 elements | 1,318.0 | 921.5 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 600.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,075.0 | 750.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 11,175.0 | 1.43× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 7,910.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 9,200.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,490.0 | 3,120.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,495.0 | 3,120.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,795.0 | 10,940.0 | 1.44× faster |
| frombuffer | 1,024 elements | 167.5 | 116.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,500.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 9,200.0 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 10,970.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 420.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| empty | 3 elements | 120.5 | 82.8 | 1.46× faster |
| remainder | 1,024 elements | 7,500.0 | 5,117.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,600.0 | 1.47× faster |
| mod | 1,024 elements | 7,488.1 | 5,094.9 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| floor divide | 3 elements | 273.5 | 185.2 | 1.48× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 6,845.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,400.0 | 2,970.0 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 875.0 | 590.0 | 1.48× faster |
| arctan | 1,024 elements | 3,592.0 | 2,418.0 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,500.0 | 1.49× faster |
| random.seed | seed value | 1,425.5 | 952.5 | 1.50× faster |
| fromiter | 3 elements | 370.5 | 247.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 500.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 399.9 | 1.50× faster |
| divide | 3 elements | 245.4 | 161.9 | 1.52× faster |
| interp | 1,024 elements | 4,787.0 | 3,155.0 | 1.52× faster |
| true divide | 3 elements | 244.5 | 161.1 | 1.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 645.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,510.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 655.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,750.0 | 1.54× faster |
| trunc | 3 elements | 255.5 | 165.5 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| ceil | 1,024 elements | 427.5 | 276.4 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 8,400.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| floor | 1,024 elements | 428.9 | 276.2 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,050.0 | 8,400.0 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.7 | 170.3 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,305.2 | 1,482.6 | 1.55× faster |
| where(condition): 1d | 8 elements | 280.0 | 180.0 | 1.56× faster |
| 3D vector subtraction | pre-existing rows | 266.4 | 171.2 | 1.56× faster |
| 2D vector subtraction | pre-existing rows | 263.4 | 169.1 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,150.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 1,700.0 | 1.56× faster |
| 3D vector addition | pre-existing rows | 264.4 | 169.4 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 8,200.0 | 1.56× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.0 | 300.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| concatenate | 3 elements | 434.5 | 276.5 | 1.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.7 | 167.8 | 1.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 1,170.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,350.0 | 1.57× faster |
| empty | 1,024 elements | 142.4 | 90.3 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,482.0 | 16,151.5 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,775.0 | 2,390.0 | 1.58× faster |
| 2D vector addition | pre-existing rows | 264.8 | 167.6 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| ndim | 3 elements | 152.0 | 96.0 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| negative | 1,024 elements | 422.6 | 265.1 | 1.59× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 3,870.0 | 1.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 3,260.0 | 1.60× faster |
| less | 1,024 elements | 598.3 | 374.8 | 1.60× faster |
| equal | 1,024 elements | 599.3 | 375.3 | 1.60× faster |
| ndim | 1,024 elements | 152.5 | 95.5 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,856.4 | 2,412.8 | 1.60× faster |
| greater | 1,024 elements | 604.2 | 377.9 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 799.9 | 500.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 499.9 | 1.60× faster |
| not equal | 1,024 elements | 601.4 | 375.3 | 1.60× faster |
| less equal | 1,024 elements | 599.5 | 374.1 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 7,800.0 | 1.60× faster |
| squeeze | 1 × 3 | 247.0 | 154.0 | 1.60× faster |
| greater equal | 1,024 elements | 601.4 | 374.7 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| var | 3 elements | 4,552.0 | 2,826.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,000.0 | 1.61× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,410.0 | 1.61× faster |
| fabs | 3 elements | 256.0 | 158.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,800.0 | 1.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| copysign | 3 elements | 276.5 | 171.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,700.0 | 1.62× faster |
| absolute | 1,024 elements | 425.3 | 262.4 | 1.62× faster |
| expm1 | 1,024 elements | 3,030.0 | 1,869.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| abs | 1,024 elements | 427.8 | 262.7 | 1.63× faster |
| array | 3 elements | 224.2 | 137.2 | 1.63× faster |
| vecdot | 1,024 elements | 884.0 | 540.5 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,050.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| prod | 1,024 elements | 2,156.5 | 1,315.5 | 1.64× faster |
| square | 3 elements | 267.5 | 163.0 | 1.64× faster |
| var | 1,024 elements | 5,459.5 | 3,324.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 260.0 | 1.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,705.0 | 1,030.0 | 1.66× faster |
| Arguments: take clip | 8 × 3, float64 | 715.0 | 430.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 299.9 | 1.67× faster |
| subtract | 1,024 elements | 493.9 | 296.1 | 1.67× faster |
| fmax | 3 elements | 282.0 | 168.5 | 1.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 248.8 | 148.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 5,900.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 810.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 6,100.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| flip | 1,024 elements | 342.5 | 203.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,100.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 740.0 | 1.69× faster |
| multiply | 1,024 elements | 495.9 | 293.2 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| add | 1,024 elements | 494.5 | 291.4 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 7,360.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| rint | 3 elements | 243.5 | 143.0 | 1.70× faster |
| Array method: copy | 3 elements | 164.5 | 96.4 | 1.71× faster |
| arcsin | 1,024 elements | 4,224.5 | 2,473.5 | 1.71× faster |
| flip | 3 elements | 347.0 | 202.5 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| empty like | 3 elements | 208.5 | 121.5 | 1.72× faster |
| arange | 1,024 elements | 452.3 | 263.5 | 1.72× faster |
| fmin | 3 elements | 290.5 | 169.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 17,190.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| atleast 1d | 1,024 elements | 229.0 | 132.5 | 1.73× faster |
| diagonal | 1 × 3 | 471.0 | 272.5 | 1.73× faster |
| atleast 1d | 3 elements | 230.0 | 133.0 | 1.73× faster |
| ones | 1,024 elements | 722.3 | 417.6 | 1.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| diagonal | 32 × 32 | 471.0 | 272.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| integer floor divide | 3 elements, int64 | 249.6 | 143.2 | 1.74× faster |
| exp | 3 elements | 248.0 | 142.0 | 1.75× faster |
| Array method: flatten | 3 elements | 168.3 | 96.3 | 1.75× faster |
| expm1 | 3 elements | 257.0 | 147.0 | 1.75× faster |
| log | 3 elements | 247.5 | 141.5 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.0 | 580.0 | 1.76× faster |
| arctan | 3 elements | 260.0 | 147.5 | 1.76× faster |
| sinh | 3 elements | 260.0 | 147.5 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 6,350.0 | 1.76× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 17,160.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,700.0 | 1.77× faster |
| log1p | 1,024 elements | 4,865.5 | 2,751.5 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,800.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,550.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,750.0 | 1.77× faster |
| isposinf | 1,024 elements | 1,634.5 | 921.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 6,000.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,550.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,800.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,972.3 | 1,098.1 | 1.80× faster |
| log1p | 3 elements | 267.0 | 148.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| logical xor | 3 elements | 250.9 | 139.3 | 1.80× faster |
| fmin.different | 3 elements | 256.0 | 142.0 | 1.80× faster |
| full | 1,024 elements | 654.5 | 362.5 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| log2 | 3 elements | 257.5 | 142.5 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,735.0 | 8,705.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,800.0 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| size | 1,024 elements | 180.5 | 99.5 | 1.81× faster |
| integer pow | 3 elements, int64 | 250.2 | 137.8 | 1.82× faster |
| integer power | 3 elements, int64 | 250.6 | 137.8 | 1.82× faster |
| size | 3 elements | 180.5 | 99.0 | 1.82× faster |
| degrees | 3 elements | 232.3 | 127.4 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| logical or | 3 elements | 256.4 | 140.6 | 1.82× faster |
| integer equal | 3 elements, int64 | 251.8 | 138.0 | 1.82× faster |
| integer less equal | 3 elements, int64 | 251.8 | 138.0 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| arcsin | 3 elements | 261.0 | 143.0 | 1.83× faster |
| square | 1,024 elements | 451.0 | 247.0 | 1.83× faster |
| integer greater | 3 elements, int64 | 254.4 | 139.3 | 1.83× faster |
| integer less | 3 elements, int64 | 251.7 | 137.8 | 1.83× faster |
| Array method: astype | 3 elements | 202.9 | 111.0 | 1.83× faster |
| rad2deg | 3 elements | 232.8 | 127.3 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 253.0 | 137.9 | 1.83× faster |
| integer not equal | 3 elements, int64 | 254.0 | 138.3 | 1.84× faster |
| left shift | 3 elements | 248.9 | 135.5 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| greater | 3 elements | 258.5 | 140.1 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| log10 | 3 elements | 264.0 | 143.0 | 1.85× faster |
| 3D vector component-wise division | pre-existing rows | 260.8 | 141.2 | 1.85× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 3,825.0 | 1.85× faster |
| Array method: flatten | 1,024 elements | 336.2 | 181.8 | 1.85× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 135.0 | 1.85× faster |
| integer remainder | 3 elements, int64 | 250.3 | 135.1 | 1.85× faster |
| arcsinh | 3 elements | 266.0 | 143.5 | 1.85× faster |
| less | 3 elements | 258.2 | 139.2 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,100.0 | 1.86× faster |
| integer mod | 3 elements, int64 | 250.9 | 135.1 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Array method: copy | 1,024 elements | 337.1 | 181.4 | 1.86× faster |
| radians | 3 elements | 231.2 | 124.3 | 1.86× faster |
| bincount | 3 elements | 268.5 | 144.0 | 1.86× faster |
| right shift | 3 elements | 248.9 | 133.4 | 1.87× faster |
| sin out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 6,050.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| deg2rad | 3 elements | 232.5 | 124.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 399.9 | 1.88× faster |
| bitwise and | 3 elements | 251.3 | 133.7 | 1.88× faster |
| bitwise or | 3 elements | 251.6 | 133.8 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| equal | 3 elements | 260.1 | 138.1 | 1.88× faster |
| unique: return counts | 512 elements | 7,295.0 | 3,870.0 | 1.89× faster |
| less equal | 3 elements | 260.1 | 137.9 | 1.89× faster |
| not equal | 3 elements | 260.2 | 137.9 | 1.89× faster |
| isscalar | 1,024 elements | 431.5 | 228.5 | 1.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| bitwise xor | 3 elements | 252.3 | 133.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| 2D vector component-wise division | pre-existing rows | 260.2 | 137.2 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| greater equal | 3 elements | 261.7 | 137.9 | 1.90× faster |
| integer subtract | 3 elements, int64 | 247.4 | 130.3 | 1.90× faster |
| operator.divmod | 3 elements | 566.9 | 298.5 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,000.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,540.0 | 810.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,330.0 | 4,380.0 | 1.90× faster |
| integer add | 3 elements, int64 | 249.7 | 131.1 | 1.90× faster |
| log10 | 1,024 elements | 4,720.0 | 2,476.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| unique | 1,024 elements | 12,330.5 | 6,451.3 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,769.5 | 924.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| where | 1,024 elements | 1,100.8 | 574.2 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,773.0 | 924.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer multiply | 3 elements, int64 | 251.3 | 130.3 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 481.8 | 249.5 | 1.93× faster |
| integer add | 1,024 elements, int64 | 482.6 | 249.8 | 1.93× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,000.0 | 1.93× faster |
| isnan | 3 elements | 263.0 | 136.0 | 1.93× faster |
| sin out | 512 elements | 2,740.0 | 1,415.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 165.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 565.0 | 290.0 | 1.95× faster |
| signbit | 3 elements | 252.5 | 129.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| isfinite | 3 elements | 253.5 | 130.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.0 | 1,780.0 | 1.96× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 4,700.0 | 1.96× faster |
| linspace: dtype=float64 | 512 samples | 3,295.0 | 1,680.0 | 1.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,655.0 | 17,100.0 | 1.97× faster |
| isscalar | 3 elements | 434.0 | 220.5 | 1.97× faster |
| arctan2 | 1,024 elements | 8,663.8 | 4,400.0 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,070.0 | 9,160.0 | 1.97× faster |
| logical and | 3 elements | 257.3 | 129.9 | 1.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 7,700.0 | 1.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 7,700.0 | 1.99× faster |
| isinf | 3 elements | 257.0 | 129.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 568.6 | 284.5 | 2.00× faster |
| sinh | 1,024 elements | 4,933.5 | 2,468.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 599.9 | 300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,600.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 7,850.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 7,850.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 275.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,305.2 | 650.1 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 119.5 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,307.2 | 649.8 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 7,800.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 7,800.0 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 7,600.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 4,700.0 | 2.02× faster |
| arange | 3 elements | 264.3 | 130.7 | 2.02× faster |
| ceil | 3 elements | 235.5 | 116.3 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 1,185.0 | 2.03× faster |
| atleast 2d | 1,024 elements | 392.0 | 193.5 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 1,700.0 | 2.03× faster |
| full like | 1,024 elements | 813.5 | 400.5 | 2.03× faster |
| operator.floordiv | 3 elements | 263.1 | 129.3 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| atleast 2d | 3 elements | 395.0 | 194.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| concatenate | 1,024 elements | 936.5 | 457.5 | 2.05× faster |
| array split | 1,024 elements | 3,822.5 | 1,867.0 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 35,255.0 | 17,200.0 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,270.0 | 4,520.0 | 2.05× faster |
| hypot | 3 elements | 253.4 | 123.5 | 2.05× faster |
| floor | 3 elements | 237.9 | 115.8 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 777.4 | 376.9 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,650.0 | 2.06× faster |
| repeat | 1,024 elements | 1,694.0 | 820.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: remainder | 8 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,450.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,132.9 | 1,514.0 | 2.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,300.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| copy | 1,024 elements | 496.0 | 238.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,205.0 | 3,930.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,321.8 | 633.0 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 493.6 | 235.2 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,380.0 | 1,610.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| copy | 3 elements | 319.5 | 151.0 | 2.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 935.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.5 | 234.2 | 2.12× faster |
| result type | 3 elements | 143.3 | 67.5 | 2.12× faster |
| ones like | 1,024 elements | 944.0 | 444.5 | 2.12× faster |
| normalize | 1,024 elements | 1,921.7 | 904.7 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| result type | 1,024 elements | 143.5 | 67.5 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,935.0 | 1,380.0 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 550.0 | 2.13× faster |
| shape | 3 elements | 166.0 | 78.0 | 2.13× faster |
| operator.left shift | 3 elements | 263.0 | 123.5 | 2.13× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 875.0 | 410.0 | 2.13× faster |
| operator.right shift | 3 elements | 261.3 | 122.4 | 2.13× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 295.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| arctan2 | 3 elements | 270.9 | 126.7 | 2.14× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.1 | 123.5 | 2.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,280.0 | 1,060.0 | 2.15× faster |
| around.decimals | 3 elements | 1,515.0 | 704.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| operator.xor | 3 elements | 263.3 | 122.2 | 2.15× faster |
| arccos | 3 elements | 240.2 | 111.4 | 2.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.7 | 122.5 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 266.7 | 123.3 | 2.16× faster |
| round.decimals | 3 elements | 1,518.5 | 701.5 | 2.16× faster |
| cos | 3 elements | 236.2 | 109.1 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| sin | 3 elements | 238.4 | 110.0 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 266.0 | 122.7 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| tan | 3 elements | 238.6 | 109.7 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 263.2 | 120.4 | 2.19× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,400.0 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 635.0 | 290.0 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 268.9 | 122.8 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| minimum | 3 elements | 255.5 | 116.3 | 2.20× faster |
| cos | 1,024 elements | 2,846.4 | 1,294.8 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| split | 1,024 elements | 4,268.5 | 1,940.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 4,220.0 | 2.20× faster |
| maximum | 3 elements | 256.6 | 116.4 | 2.20× faster |
| integer operator.greater equal | 3 elements, int64 | 271.2 | 123.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 263.2 | 119.0 | 2.21× faster |
| linalg.norm | 1,024 elements | 1,230.1 | 556.1 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 700.0 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 560.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| integer operator.not equal | 3 elements, int64 | 270.9 | 122.0 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| array split | 3 elements | 3,281.5 | 1,472.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| integer negative | 3 elements, int64 | 231.6 | 103.6 | 2.24× faster |
| bitwise not | 3 elements | 229.4 | 102.4 | 2.24× faster |
| integer operator.greater | 3 elements, int64 | 276.1 | 123.2 | 2.24× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,350.0 | 6,400.0 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 830.0 | 2.25× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,950.0 | 2.25× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,950.0 | 2.25× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 793.3 | 351.6 | 2.26× faster |
| array equal | 1,024 elements | 1,343.0 | 595.0 | 2.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| invert | 3 elements | 232.8 | 102.7 | 2.27× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 4,100.0 | 2.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,700.0 | 2.27× faster |
| logical not | 3 elements | 233.9 | 103.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 263.4 | 115.8 | 2.27× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 4,000.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 233.2 | 102.5 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 263.1 | 115.3 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 699.9 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 262.5 | 114.8 | 2.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,820.0 | 4,725.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,700.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,700.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,155.0 | 3,110.0 | 2.30× faster |
| transpose | 1 × 3 | 281.0 | 122.0 | 2.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,950.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,500.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,500.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 234.5 | 101.6 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| bitwise invert | 3 elements | 235.6 | 101.8 | 2.31× faster |
| positive | 3 elements | 237.1 | 102.4 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| integer absolute | 3 elements, int64 | 234.2 | 101.0 | 2.32× faster |
| unravel index | 3 elements | 497.5 | 214.5 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 431.2 | 185.9 | 2.32× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.5 | 129.5 | 2.32× faster |
| indices | 32 × 32 | 2,317.0 | 998.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| integer minimum | 3 elements, int64 | 249.2 | 107.2 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 1,320.0 | 2.33× faster |
| count nonzero | 3 elements | 217.5 | 93.5 | 2.33× faster |
| transpose | 16 × 64 | 285.0 | 122.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| bool | scalar 3 | 180.0 | 77.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| integer maximum | 3 elements, int64 | 251.7 | 107.2 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| arcsinh | 1,024 elements | 6,721.5 | 2,859.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 700.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 560.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,900.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,400.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| split | 3 elements | 3,715.0 | 1,561.0 | 2.38× faster |
| sign | 3 elements | 241.8 | 101.6 | 2.38× faster |
| bool | scalar 1,024 | 183.5 | 77.0 | 2.38× faster |
| array equiv | 1,024 elements | 1,514.5 | 634.0 | 2.39× faster |
| Array method: all | 1,024 elements | 1,156.7 | 484.0 | 2.39× faster |
| fliplr | 1,024 elements | 262.5 | 109.5 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,670.0 | 2.41× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 350.0 | 2.43× faster |
| fliplr | 3 elements | 267.5 | 110.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 436.3 | 179.1 | 2.44× faster |
| sqrt | 3 elements | 228.0 | 93.4 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,115.0 | 7,000.0 | 2.44× faster |
| absolute | 3 elements | 236.3 | 96.6 | 2.45× faster |
| frombuffer.offset | 3 elements | 323.5 | 132.0 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 1,530.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,800.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| abs | 3 elements | 238.1 | 96.5 | 2.47× faster |
| isclose | 1,024 elements | 10,684.5 | 4,311.0 | 2.48× faster |
| 2D vector absolute value | pre-existing rows | 237.4 | 95.4 | 2.49× faster |
| column stack | 1,024 elements | 2,314.0 | 927.5 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 240.3 | 96.3 | 2.50× faster |
| negative | 3 elements | 237.6 | 95.2 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| nonzero | 3 elements | 391.5 | 156.5 | 2.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 4,500.0 | 2.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| linspace: dtype=int64 | 512 samples | 4,130.0 | 1,630.0 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,355.0 | 2,900.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| frombuffer.offset | 1,024 elements | 336.5 | 132.0 | 2.55× faster |
| take | 1,024 elements | 2,465.5 | 963.5 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 243.7 | 95.0 | 2.57× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,550.0 | 4,500.0 | 2.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,540.0 | 600.0 | 2.57× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 3,820.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| divmod | 3 elements | 566.6 | 219.9 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 247.2 | 95.6 | 2.59× faster |
| tan | 1,024 elements | 3,717.1 | 1,429.7 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 710.0 | 2.61× faster |
| integer operator.positive | 3 elements, int64 | 245.9 | 94.3 | 2.61× faster |
| Array method: min | 3 elements | 396.2 | 151.8 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,230.5 | 7,347.8 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,870.0 | 4,530.0 | 2.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 610.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D vector unary plus | pre-existing rows | 247.1 | 94.1 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 246.6 | 93.5 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,653.0 | 7,430.0 | 2.65× faster |
| reshape | 1,024 elements | 446.0 | 168.5 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,000.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| 3D vector unary plus | pre-existing rows | 249.6 | 94.0 | 2.66× faster |
| intp | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Array method: max | 3 elements | 399.8 | 149.3 | 2.68× faster |
| int64 | scalar 3 | 200.0 | 74.5 | 2.68× faster |
| int64 | scalar 1,024 | 200.0 | 74.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| array equiv | 3 elements | 1,072.0 | 397.5 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| Array method: prod | 3 elements | 443.0 | 163.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| integer true divide | 1,024 elements, int64 | 1,704.8 | 627.7 | 2.72× faster |
| integer divide | 1,024 elements, int64 | 1,707.2 | 628.5 | 2.72× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 645.0 | 235.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 560.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| in-place left shift | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| Array method: any | 3 elements | 735.0 | 267.0 | 2.75× faster |
| diag | 32 elements | 970.0 | 352.0 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| matmul | 1,024 elements | 898.7 | 323.9 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 250.0 | 90.0 | 2.78× faster |
| intp | scalar 1,024 | 207.0 | 74.5 | 2.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.5 | 184.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 245.0 | 2.80× faster |
| column stack | 3 elements | 1,263.0 | 450.5 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,335.0 | 4,750.0 | 2.81× faster |
| allclose | 1,024 elements | 11,861.0 | 4,224.0 | 2.81× faster |
| unravel index | 1,024 elements | 1,942.5 | 691.5 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,520.0 | 2.81× faster |
| squared distance | 1,024 elements | 1,357.0 | 483.0 | 2.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.5 | 182.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 1,015.0 | 2.83× faster |
| array equal | 3 elements | 907.0 | 320.5 | 2.83× faster |
| random.rand | 3 elements | 393.5 | 139.0 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 850.0 | 300.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 795.0 | 280.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.6 | 181.2 | 2.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.1 | 181.6 | 2.85× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,734.7 | 609.0 | 2.85× faster |
| diag | 3 elements | 727.5 | 255.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,225.0 | 4,630.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Array method: sum | 1,024 elements | 605.2 | 211.4 | 2.86× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,200.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 260.0 | 2.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.7 | 182.2 | 2.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 522.1 | 180.8 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| outer | 1,024 elements | 7,106.0 | 2,456.5 | 2.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,250.0 | 2.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.2 | 175.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 435.0 | 150.0 | 2.90× faster |
| sin | 1,024 elements | 4,118.1 | 1,419.8 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 3D vector negation | pre-existing rows | 253.6 | 87.1 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,250.0 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 441.2 | 150.4 | 2.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 541.6 | 184.6 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 540.3 | 183.9 | 2.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.4 | 185.3 | 2.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 537.7 | 182.5 | 2.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 770.0 | 2.95× faster |
| eye | 32 × 32 | 1,024.5 | 347.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 220.0 | 2.95× faster |
| Array method: astype | 1,024 elements | 635.0 | 214.3 | 2.96× faster |
| 2D vector negation | pre-existing rows | 255.5 | 86.2 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,295.0 | 4,485.0 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,255.0 | 4,460.0 | 2.97× faster |
| sort | 3 elements, non-monotonic | 592.5 | 199.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,405.0 | 4,495.0 | 2.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.5 | 184.1 | 2.98× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,035.0 | 1,350.0 | 2.99× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.6 | 180.8 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.2 | 177.4 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.1 | 2,200.0 | 3.00× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.5 | 172.9 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 790.0 | 3.01× faster |
| reshape | 3 elements | 463.0 | 153.5 | 3.02× faster |
| Arguments: index tuple | 512 × 3, float64 | 910.0 | 300.0 | 3.03× faster |
| vstack | 1,024 elements | 1,911.0 | 630.0 | 3.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 755.0 | 3.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.3 | 175.2 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,780.0 | 4,470.0 | 3.08× faster |
| matmul | 3 elements | 470.2 | 152.4 | 3.09× faster |
| vstack | 3 elements | 1,337.5 | 433.5 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 495.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| eye | 2 × 2 | 752.5 | 242.5 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| trace | 32 × 32 | 724.0 | 232.5 | 3.11× faster |
| broadcast arrays | 1,024 elements | 825.0 | 264.5 | 3.12× faster |
| operator.matmul | 1,024 elements | 894.0 | 286.5 | 3.12× faster |
| 2D vector addition | existing row, tuple as right operand | 421.3 | 134.9 | 3.12× faster |
| diff | 1,024 elements | 1,557.5 | 498.5 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.5 | 136.3 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,170.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.7 | 135.4 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.1 | 2,100.0 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,480.0 | 3.17× faster |
| broadcast arrays | 3 elements | 837.0 | 264.0 | 3.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 700.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| trace | 1 × 3 | 700.0 | 220.0 | 3.18× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,690.0 | 530.0 | 3.19× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.0 | 135.2 | 3.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,600.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 490.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,895.0 | 4,320.0 | 3.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 437.4 | 135.9 | 3.22× faster |
| Array protocol: iter | 3 int64 elements | 384.8 | 119.4 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,945.0 | 4,320.0 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,000.0 | 4,330.0 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 730.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,360.0 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.3 | 137.7 | 3.26× faster |
| linalg.det | 32 × 32 | 6,321.7 | 1,938.7 | 3.26× faster |
| determinant | 32 × 32 | 6,337.7 | 1,943.4 | 3.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.5 | 137.7 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: unique equal nan | 512 elements | 7,780.0 | 2,365.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 520.0 | 3.31× faster |
| 3D vector addition | existing row, tuple as right operand | 451.7 | 136.3 | 3.31× faster |
| ravel multi index | 3 elements | 605.0 | 182.5 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,295.0 | 390.0 | 3.32× faster |
| diff | 3 elements | 1,280.5 | 385.5 | 3.32× faster |
| 3D vector subtraction | existing row, tuple as right operand | 456.4 | 137.2 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 432.3 | 129.6 | 3.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,100.0 | 3.36× faster |
| empty like | 1,024 elements | 402.0 | 119.5 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,293.6 | 1,273.5 | 3.37× faster |
| integer divide | 3 elements, int64 | 534.5 | 158.4 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 3D vector addition | existing row, tuple as left operand | 456.3 | 134.4 | 3.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.3 | 125.4 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 999.9 | 3.40× faster |
| where | 3 elements | 482.6 | 141.0 | 3.42× faster |
| integer true divide | 3 elements, int64 | 545.9 | 159.4 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,530.0 | 3.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 4,000.0 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 450.2 | 131.2 | 3.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.5 | 137.1 | 3.43× faster |
| rollaxis | 16 × 64 | 510.0 | 148.5 | 3.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| inner | 1,024 elements | 948.5 | 275.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| nonzero | 1,024 elements | 2,960.0 | 851.5 | 3.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.0 | 128.0 | 3.48× faster |
| dot | 1,024 elements | 834.8 | 240.1 | 3.48× faster |
| positive | 1,024 elements | 646.2 | 185.6 | 3.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 680.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 460.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,655.0 | 1,330.0 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 462.2 | 131.9 | 3.50× faster |
| stack | 1,024 elements | 1,882.4 | 536.3 | 3.51× faster |
| rollaxis | 1 × 3 | 522.0 | 148.5 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 535.0 | 3.53× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,000.0 | 1,130.0 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,080.0 | 2,000.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,700.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,080.0 | 3.56× faster |
| arccos | 1,024 elements | 4,580.8 | 1,279.9 | 3.58× faster |
| all | 1,024 elements | 1,567.1 | 437.2 | 3.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,180.0 | 3.58× faster |
| take | 3 elements | 627.5 | 175.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| distance | 1,024 elements | 1,840.6 | 512.9 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,719.0 | 476.5 | 3.61× faster |
| vecdot | 3 elements | 440.5 | 122.0 | 3.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 905.0 | 250.0 | 3.62× faster |
| moveaxis | 16 × 64 | 1,745.0 | 482.0 | 3.62× faster |
| identity | 32 × 32 | 1,356.5 | 374.5 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| cross | 1,024 × 3 | 17,041.0 | 4,673.0 | 3.65× faster |
| flatnonzero | 3 elements | 766.5 | 209.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 450.0 | 3.69× faster |
| flatnonzero | 1,024 elements | 3,328.0 | 901.5 | 3.69× faster |
| nansum | 1,024 elements, finite/NaN | 4,427.5 | 1,194.5 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 930.0 | 3.71× faster |
| squared length | 1,024 elements | 856.4 | 230.0 | 3.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| meshgrid | two 32-element vectors | 6,976.0 | 1,858.5 | 3.75× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 295.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| full like | 3 elements | 622.5 | 164.0 | 3.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,380.0 | 1,680.0 | 3.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,450.0 | 3.82× faster |
| broadcast to | 1,024 elements | 1,482.5 | 385.5 | 3.85× faster |
| full | 3 elements | 477.0 | 124.0 | 3.85× faster |
| 2D vector addition | existing row, tuple as left operand | 511.3 | 132.9 | 3.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,220.0 | 3.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,800.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| broadcast shapes | 3 elements | 806.5 | 208.5 | 3.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 2,800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| broadcast to | 3 elements | 1,482.5 | 381.5 | 3.89× faster |
| operator.matmul | 3 elements | 459.0 | 118.0 | 3.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 745.0 | 3.89× faster |
| degrees | 1,024 elements | 1,214.7 | 312.0 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| rad2deg | 1,024 elements | 1,218.1 | 312.1 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 818.5 | 208.5 | 3.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 645.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,700.0 | 3,985.3 | 3.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 460.0 | 3.96× faster |
| interp.unordered | 3 elements | 645.5 | 163.0 | 3.96× faster |
| unique: return index | 512 elements | 13,065.0 | 3,275.0 | 3.99× faster |
| stack | 3 elements | 1,348.0 | 337.4 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 556.4 | 139.2 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| searchsorted | 3 elements | 597.5 | 148.5 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 530.0 | 4.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.0 | 380.0 | 4.07× faster |
| identity | 2 × 2 | 1,100.5 | 270.5 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 440.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,395.0 | 1,320.0 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 540.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,145.0 | 4.13× faster |
| interp | 3 elements | 637.0 | 154.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| std | 1,024 elements | 5,845.0 | 1,410.0 | 4.15× faster |
| repeat | 3 elements | 581.0 | 140.0 | 4.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,320.0 | 4.17× faster |
| interp.unordered | 1,024 elements | 44,472.0 | 10,670.5 | 4.17× faster |
| Array method: mean | 1,024 elements | 1,558.5 | 372.5 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 270.0 | 4.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,251.5 | 1,009.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 500.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 630.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| Array method: sum | 3 elements | 390.1 | 91.0 | 4.29× faster |
| ix  | 1,024 elements | 1,467.1 | 340.3 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Array method: all | 3 elements | 661.8 | 152.7 | 4.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,695.0 | 390.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 312.8 | 71.0 | 4.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,550.0 | 350.0 | 4.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 500.0 | 4.46× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,350.0 | 750.0 | 4.47× faster |
| Array protocol: contains | 1,024 int64 elements | 1,160.1 | 259.3 | 4.47× faster |
| ix  | 3 elements | 1,463.9 | 326.9 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 750.0 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,070.0 | 6,930.0 | 4.48× faster |
| expand dims | 3 elements | 1,037.5 | 231.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,042.0 | 231.0 | 4.51× faster |
| fabs | 1,024 elements | 1,540.5 | 339.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,550.0 | 6,860.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| hstack | 1,024 elements | 1,489.4 | 322.9 | 4.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| ravel multi index | 1,024 elements | 3,646.0 | 780.5 | 4.67× faster |
| Array method: any | 1,024 elements | 1,218.0 | 260.5 | 4.68× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 700.0 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,860.0 | 5,945.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 350.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 350.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 615.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| meshgrid | two 3-element vectors | 6,335.5 | 1,331.0 | 4.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 4,200.0 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| argmin | 3 elements | 679.0 | 142.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,600.0 | 4,250.0 | 4.85× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,680.0 | 5,915.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,040.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.0 | 2,040.0 | 4.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,245.0 | 460.0 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 190.0 | 4.89× faster |
| argmax | 3 elements | 681.0 | 139.0 | 4.90× faster |
| inner | 3 elements | 520.5 | 105.5 | 4.93× faster |
| around | 3 elements | 668.5 | 135.0 | 4.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum | 1,024 elements | 1,104.1 | 220.0 | 5.02× faster |
| zeros like | 1,024 elements | 861.9 | 171.2 | 5.03× faster |
| argsort | 3 elements, non-monotonic | 771.0 | 153.0 | 5.04× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 440.0 | 5.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,870.0 | 560.0 | 5.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Array method: mean | 3 elements | 1,319.0 | 249.5 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 170.0 | 5.29× faster |
| array | 1,024 elements | 20,976.0 | 3,942.5 | 5.32× faster |
| zeros like: dtype=int | 512 elements | 905.0 | 170.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,725.0 | 5,185.0 | 5.35× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,935.0 | 5,190.0 | 5.38× faster |
| zeros like: dtype=bool | 8 elements | 760.0 | 140.0 | 5.43× faster |
| dot | 3 elements | 395.0 | 72.7 | 5.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| 3D vector dot product | pre-existing rows | 393.5 | 72.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,400.0 | 5,160.0 | 5.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,520.0 | 5,155.0 | 5.53× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 135.0 | 5.56× faster |
| argwhere | 1,024 elements | 3,960.1 | 711.5 | 5.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,055.0 | 4,680.0 | 5.57× faster |
| 2D vector dot product | pre-existing rows | 395.1 | 70.8 | 5.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,235.0 | 4,680.0 | 5.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 999.9 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| radians | 1,024 elements | 1,215.0 | 213.2 | 5.70× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,610.0 | 4,640.0 | 5.73× faster |
| deg2rad | 1,024 elements | 1,214.2 | 211.2 | 5.75× faster |
| round | 3 elements | 612.5 | 105.5 | 5.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| zeros like: dtype=float | 8 elements | 760.0 | 130.0 | 5.85× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,070.0 | 4,630.0 | 5.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,335.0 | 570.0 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,600.0 | 440.0 | 5.91× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 140.0 | 5.93× faster |
| ones like | 3 elements | 751.5 | 126.5 | 5.94× faster |
| random.uniform | 3 elements | 1,082.5 | 181.0 | 5.98× faster |
| diagflat | 32 elements | 2,505.0 | 418.5 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 190.0 | 6.05× faster |
| Output reuse: logical or | 8 × 3, float64 | 970.0 | 160.0 | 6.06× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,545.0 | 910.0 | 6.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 140.0 | 6.11× faster |
| ones | 3 elements | 529.6 | 86.7 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,070.0 | 3,430.0 | 6.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 170.0 | 6.24× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,610.0 | 415.0 | 6.29× faster |
| Arguments: interp period | 8 elements | 5,915.0 | 940.0 | 6.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 410.0 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| prod | 3 elements | 890.5 | 140.0 | 6.36× faster |
| cumsum | 3 elements | 876.5 | 137.5 | 6.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,785.0 | 280.0 | 6.38× faster |
| Arguments: unique options | 512 elements | 20,860.0 | 3,270.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean | 1,024 elements | 1,816.0 | 277.0 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| unique: return index | 8 elements | 2,745.0 | 415.0 | 6.61× faster |
| isneginf | 3 elements | 824.0 | 122.5 | 6.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 180.0 | 6.78× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 470.0 | 6.83× faster |
| squared length | 3 elements | 429.6 | 62.2 | 6.91× faster |
| outer | 3 elements | 1,240.0 | 179.0 | 6.93× faster |
| hstack | 3 elements | 982.6 | 140.7 | 6.98× faster |
| 3D vector squared length | pre-existing rows | 433.5 | 62.0 | 6.99× faster |
| tile | 1,024 elements | 2,195.5 | 314.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| zeros like | 3 elements | 680.2 | 96.8 | 7.03× faster |
| ptp | 3 elements | 1,362.0 | 192.5 | 7.08× faster |
| diagflat | 3 elements | 2,233.0 | 315.5 | 7.08× faster |
| interp.periodic | 3 elements | 5,608.0 | 791.0 | 7.09× faster |
| any | 3 elements | 1,173.5 | 165.0 | 7.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 438.8 | 60.6 | 7.24× faster |
| clip | 3 elements | 1,197.9 | 165.2 | 7.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,055.0 | 25,245.0 | 7.37× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,035.0 | 140.0 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,820.0 | 1,710.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 370.0 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,580.0 | 1,660.0 | 7.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,570.0 | 1,650.0 | 7.62× faster |
| indices | 2 × 2 | 1,519.0 | 198.0 | 7.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,075.0 | 140.0 | 7.68× faster |
| cumprod | 3 elements | 819.0 | 105.6 | 7.76× faster |
| amax | 3 elements | 848.1 | 106.5 | 7.96× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,205.0 | 150.0 | 8.03× faster |
| amin | 3 elements | 860.1 | 106.7 | 8.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 120.0 | 8.17× faster |
| isposinf | 3 elements | 1,021.5 | 123.0 | 8.30× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 360.0 | 8.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 210.0 | 8.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| linspace: retstep=True | 8 samples | 2,595.0 | 300.0 | 8.65× faster |
| linspace: endpoint=False | 8 samples | 2,435.0 | 280.0 | 8.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| sum | 3 elements | 875.8 | 100.0 | 8.76× faster |
| 3D vector squared distance | pre-existing rows | 677.5 | 76.3 | 8.88× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,230.0 | 250.0 | 8.92× faster |
| linspace | 1,024 elements | 3,167.8 | 354.4 | 8.94× faster |
| roll | 1,024 elements | 3,905.5 | 433.0 | 9.02× faster |
| squared distance | 3 elements | 672.6 | 74.5 | 9.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,230.0 | 240.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 675.0 | 72.1 | 9.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| distance | 3 elements | 1,100.7 | 115.6 | 9.52× faster |
| 2D vector distance | pre-existing rows | 1,088.5 | 113.6 | 9.58× faster |
| 3D vector distance | pre-existing rows | 1,096.8 | 114.1 | 9.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,970.0 | 820.0 | 9.72× faster |
| Output reuse: all | 512 × 3, float64 | 4,605.0 | 470.0 | 9.80× faster |
| any | 1,024 elements | 1,618.5 | 165.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| mean | 3 elements | 1,559.0 | 157.5 | 9.90× faster |
| nansum | 3 elements, finite/NaN | 2,280.5 | 228.5 | 9.98× faster |
| all | 3 elements | 1,067.2 | 106.4 | 10.03× faster |
| random.randint | 3 elements | 2,340.5 | 231.5 | 10.11× faster |
| linalg.norm | 3 elements | 795.1 | 78.5 | 10.13× faster |
| 3D vector length (norm) | pre-existing rows | 804.1 | 78.9 | 10.19× faster |
| 2D vector length (norm) | pre-existing rows | 797.8 | 76.7 | 10.40× faster |
| determinant | 3 × 3 | 1,418.3 | 136.2 | 10.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,780.0 | 170.0 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| linalg.det | 3 × 3 | 1,462.8 | 136.1 | 10.75× faster |
| tile | 3 elements | 1,677.5 | 146.5 | 11.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.0 | 130.0 | 11.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,270.0 | 420.0 | 12.55× faster |
| unique: return counts | 8 elements | 4,800.0 | 380.0 | 12.63× faster |
| argwhere | 3 elements | 1,337.7 | 104.8 | 12.76× faster |
| normalize | 3 elements | 1,221.8 | 93.8 | 13.03× faster |
| nanmax | 3 elements, finite/NaN | 1,603.0 | 123.0 | 13.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 200.0 | 13.20× faster |
| nanmin | 3 elements, finite/NaN | 1,588.0 | 120.0 | 13.23× faster |
| Output reuse: std | 8 × 3, float64 | 5,570.0 | 420.0 | 13.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| roll | 3 elements | 3,587.5 | 264.5 | 13.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,465.0 | 620.0 | 13.65× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 140.0 | 13.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,315.0 | 530.0 | 13.80× faster |
| 3D vector normalization | pre-existing rows | 1,279.3 | 92.3 | 13.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| linspace | 3 elements | 2,441.7 | 174.1 | 14.02× faster |
| 2D vector normalization | pre-existing rows | 1,264.7 | 89.9 | 14.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,050.0 | 500.0 | 14.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,750.0 | 400.0 | 14.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| unique: axis=0, return counts | 512 × 2 | 135,610.0 | 9,330.0 | 14.53× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| Array protocol: contains | 3 int64 elements | 892.0 | 60.1 | 14.84× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: unique options | 8 elements | 8,380.0 | 530.0 | 15.81× faster |
| Arguments: unique equal nan | 8 elements | 4,760.0 | 300.0 | 15.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 400.0 | 16.00× faster |
| unique: axis=0, return index | 512 × 2 | 145,005.0 | 8,890.0 | 16.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,745.0 | 9,250.0 | 16.51× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,465.0 | 320.0 | 17.08× faster |
| Arguments: var correction | 8 × 3, float64 | 5,345.0 | 310.0 | 17.24× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 290.0 | 18.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 300.0 | 18.75× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,735.0 | 300.0 | 19.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 300.0 | 19.33× faster |
| Arguments: std correction | 8 × 3, float64 | 5,660.0 | 290.0 | 19.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 300.0 | 20.00× faster |
| unique | 3 elements | 3,800.0 | 189.9 | 20.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 300.0 | 20.17× faster |
| std | 3 elements | 4,896.5 | 204.0 | 24.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,190.0 | 690.0 | 24.91× faster |
| isclose | 3 elements | 7,942.0 | 274.0 | 28.99× faster |
| unique: axis=0, return index | 8 × 2 | 14,040.0 | 410.0 | 34.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,505.0 | 560.0 | 34.83× faster |
| unique: axis=0, return counts | 8 × 2 | 15,995.0 | 410.0 | 39.01× faster |
| allclose | 3 elements | 9,003.0 | 180.5 | 49.88× faster |
| 3D vector cross product | pre-existing rows | 9,757.0 | 96.9 | 100.69× faster |
| cross | 3 elements | 9,823.0 | 97.3 | 100.96× faster |
| Array protocol: repr | 3 int64 elements | 11,173.5 | 86.3 | 129.47× faster |
| coplanar | 4 points | 12,326.0 | 66.0 | 186.76× faster |
| coplanar | 1,024 points | 751,367.0 | 989.5 | 759.34× faster |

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
