# nvarray common-path full benchmark (arm64, windows)

**2026-12-15 13:11 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1851/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.77× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| minimum **NumPy wins** | 1,024 elements | 503.2 | 2,079.6 | 4.13× slower |
| maximum **NumPy wins** | 1,024 elements | 500.8 | 1,941.2 | 3.88× slower |
| argmin **NumPy wins** | 1,024 elements | 1,206.5 | 4,039.5 | 3.35× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 460.0 | 1,510.0 | 3.28× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 460.0 | 1,490.0 | 3.24× slower |
| argmax **NumPy wins** | 1,024 elements | 1,198.5 | 3,445.5 | 2.87× slower |
| Array method: max **NumPy wins** | 1,024 elements | 502.5 | 1,403.6 | 2.79× slower |
| Array method: min **NumPy wins** | 1,024 elements | 504.0 | 1,404.3 | 2.79× slower |
| fmax **NumPy wins** | 1,024 elements | 545.0 | 1,369.5 | 2.51× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 900.0 | 2,180.0 | 2.42× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 910.0 | 2,200.0 | 2.42× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,400.0 | 2.40× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,400.0 | 2.40× slower |
| fmin.different **NumPy wins** | 1,024 elements | 507.5 | 1,216.5 | 2.40× slower |
| trunc **NumPy wins** | 1,024 elements | 446.0 | 1,067.5 | 2.39× slower |
| rint **NumPy wins** | 1,024 elements | 452.5 | 1,046.5 | 2.31× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 420.0 | 970.0 | 2.31× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 430.0 | 980.0 | 2.28× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 430.0 | 970.0 | 2.26× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 820.0 | 1,740.0 | 2.12× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 810.0 | 1,660.0 | 2.05× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 860.0 | 1,760.0 | 2.05× slower |
| fmin **NumPy wins** | 1,024 elements | 532.0 | 1,076.0 | 2.02× slower |
| right shift **NumPy wins** | 1,024 elements | 525.2 | 1,057.1 | 2.01× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 538.8 | 1,044.9 | 1.94× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 810.0 | 1,530.0 | 1.89× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 800.0 | 1,510.0 | 1.89× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 680.0 | 1,270.0 | 1.87× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,830.0 | 1.83× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 4,300.0 | 1.79× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,295.0 | 16,327.0 | 1.76× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,525.0 | 1.75× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 680.0 | 1,150.0 | 1.69× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,805.0 | 6,427.5 | 1.69× slower |
| ptp **NumPy wins** | 1,024 elements | 1,620.0 | 2,716.5 | 1.68× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 685.0 | 1.67× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,000.0 | 1.67× slower |
| isfinite **NumPy wins** | 1,024 elements | 427.5 | 692.0 | 1.62× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,560.0 | 4,080.0 | 1.59× slower |
| isnan **NumPy wins** | 1,024 elements | 438.0 | 693.0 | 1.58× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 960.0 | 1,505.0 | 1.57× slower |
| isinf **NumPy wins** | 1,024 elements | 444.0 | 690.5 | 1.56× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,392.8 | 2,129.5 | 1.53× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 830.0 | 1,250.0 | 1.51× slower |
| copysign **NumPy wins** | 1,024 elements | 722.0 | 1,074.5 | 1.49× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 4,300.0 | 1.46× slower |
| left shift **NumPy wins** | 1,024 elements | 504.7 | 733.8 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 929.7 | 1,322.4 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,605.5 | 6,482.0 | 1.41× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 650.0 | 1.38× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 523.0 | 722.0 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 3,500.0 | 1.37× slower |
| amin **NumPy wins** | 1,024 elements | 993.4 | 1,357.2 | 1.37× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 780.0 | 1,060.0 | 1.36× slower |
| divmod **NumPy wins** | 1,024 elements | 7,893.4 | 10,718.0 | 1.36× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 11,654.5 | 15,816.5 | 1.36× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,529.0 | 10,159.0 | 1.35× slower |
| amax **NumPy wins** | 1,024 elements | 1,004.8 | 1,355.1 | 1.35× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,581.6 | 2,129.2 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,012.5 | 1,355.1 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,400.0 | 1,839.3 | 1.31× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,402.0 | 1,839.3 | 1.31× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,224.5 | 10,665.5 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| true divide **NumPy wins** | 1,024 elements | 499.8 | 645.9 | 1.29× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,412.1 | 1,823.3 | 1.29× slower |
| divide **NumPy wins** | 1,024 elements | 500.3 | 645.3 | 1.29× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,400.0 | 1.27× slower |
| sign **NumPy wins** | 1,024 elements | 955.6 | 1,214.5 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 17,500.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,100.0 | 17,600.0 | 1.25× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,406.7 | 1,748.0 | 1.24× slower |
| round **NumPy wins** | 1,024 elements | 818.1 | 1,001.6 | 1.22× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,891.5 | 2,305.2 | 1.22× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,911.5 | 2,322.7 | 1.22× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 675.0 | 820.0 | 1.21× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 675.0 | 820.0 | 1.21× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,418.1 | 1,718.5 | 1.21× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 680.0 | 820.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 17,300.0 | 1.20× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,415.0 | 16,060.0 | 1.20× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,200.0 | 2,620.0 | 1.19× slower |
| signbit **NumPy wins** | 1,024 elements | 418.5 | 497.5 | 1.19× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,800.0 | 17,400.0 | 1.18× slower |
| around **NumPy wins** | 1,024 elements | 894.0 | 1,036.5 | 1.16× slower |
| logical not **NumPy wins** | 1,024 elements | 706.8 | 816.2 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,450.0 | 1.15× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,250.0 | 2,570.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,785.0 | 14,465.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 629.0 | 703.4 | 1.12× slower |
| bitwise or **NumPy wins** | 1,024 elements | 472.2 | 527.3 | 1.12× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 13,721.0 | 15,315.0 | 1.12× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,520.0 | 13,955.0 | 1.11× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 477.0 | 527.7 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,400.0 | 1.10× slower |
| bitwise and **NumPy wins** | 1,024 elements | 480.3 | 525.8 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 15,000.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.5 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 83.0 | 1.08× slower |
| integer negative **NumPy wins** | 1,024 elements, int64 | 419.3 | 451.4 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 14,800.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,750.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 14,800.0 | 1.06× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 486.6 | 514.3 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 9,700.0 | 1.05× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 489.9 | 515.1 | 1.05× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| operator.xor **NumPy wins** | 1,024 elements | 492.0 | 514.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.0 | 1.05× slower |
| bitwise not **NumPy wins** | 1,024 elements | 428.5 | 447.6 | 1.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 429.3 | 447.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| invert **NumPy wins** | 1,024 elements | 432.6 | 447.9 | 1.04× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 440.0 | 453.5 | 1.03× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 441.9 | 453.3 | 1.03× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 10,140.0 | 10,385.0 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 444.0 | 453.8 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 9,300.0 | 1.02× slower |
| logical or **NumPy wins** | 1,024 elements | 1,014.1 | 1,033.7 | 1.02× slower |
| integer operator.negative **NumPy wins** | 1,024 elements, int64 | 433.0 | 440.5 | 1.02× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 447.5 | 454.7 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 446.9 | 453.5 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 14,600.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 51.7 | 1.01× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,600.0 | 1.01× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 438.8 | 440.3 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 14,600.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.4 | 51.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| around.decimals | 1,024 elements | 2,139.5 | 2,116.5 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 196.9 | 193.5 | 1.02× faster |
| Output reuse: tan | 512 × 3, float64 | 4,575.0 | 4,490.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,200.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,100.0 | 1.02× faster |
| Array method: tolist | 3 elements | 100.4 | 98.4 | 1.02× faster |
| round.decimals | 1,024 elements | 2,202.5 | 2,158.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 14,500.0 | 1.02× faster |
| integer not equal | 1,024 elements, int64 | 466.7 | 454.6 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,600.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.2 | 78.7 | 1.03× faster |
| integer operator.equal | 1,024 elements, int64 | 452.3 | 438.2 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 454.3 | 438.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 1,560.0 | 1.04× faster |
| integer absolute | 1,024 elements, int64 | 428.7 | 411.8 | 1.04× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.8 | 438.3 | 1.04× faster |
| integer operator.greater | 1,024 elements, int64 | 456.6 | 437.9 | 1.04× faster |
| integer abs | 1,024 elements, int64 | 428.3 | 410.7 | 1.04× faster |
| integer operator.less equal | 1,024 elements, int64 | 458.1 | 437.9 | 1.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 9,200.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,900.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 206.6 | 193.2 | 1.07× faster |
| sqrt out | 512 elements | 460.0 | 430.0 | 1.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 2,160.0 | 1.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,700.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,800.0 | 1.08× faster |
| integer operator.absolute | 1,024 elements, int64 | 442.5 | 405.2 | 1.09× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 484.1 | 438.2 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 99.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,784.0 | 45,356.0 | 1.12× faster |
| log1p | 1,024 elements | 4,869.0 | 4,347.5 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,400.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,339.0 | 49,909.0 | 1.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,260.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,600.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 136.0 | 1.14× faster |
| count nonzero | 1,024 elements | 581.5 | 508.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 171.0 | 148.5 | 1.15× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 2,230.0 | 1.15× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.0 | 1,150.0 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,905.0 | 10,206.5 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| pow | 1,024 elements | 6,838.8 | 5,825.6 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 2,000.0 | 1.18× faster |
| power | 1,024 elements | 6,835.4 | 5,816.5 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 4,400.0 | 1.18× faster |
| Array method: transpose | 3 elements | 180.0 | 152.0 | 1.18× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 4,200.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,095.0 | 2,590.0 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,515.0 | 3,750.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,310.0 | 2,740.0 | 1.21× faster |
| hypot | 1,024 elements | 3,042.2 | 2,516.4 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 4,300.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,175.0 | 3,440.0 | 1.21× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 4,100.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 450.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 455.0 | 370.0 | 1.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,950.0 | 1.23× faster |
| exp | 1,024 elements | 2,319.0 | 1,874.5 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 3,300.0 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.4 | 78.2 | 1.25× faster |
| Array method: ravel | 3 elements | 97.7 | 78.4 | 1.25× faster |
| Array method: reshape | 1,024 elements | 137.3 | 110.1 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,140.0 | 20,145.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,150.0 | 20,135.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,000.0 | 1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,610.0 | 1.25× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,570.0 | 1,250.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,700.0 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 1,500.0 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 700.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,703.0 | 1,335.5 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,825.0 | 20,110.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,890.0 | 20,090.0 | 1.29× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 9,200.0 | 1.30× faster |
| fromiter | 1,024 elements | 13,611.5 | 10,461.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,870.0 | 4,510.0 | 1.30× faster |
| clip | 1,024 elements | 1,934.1 | 1,482.5 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,895.0 | 4,515.0 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,375.0 | 1.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 1,030.0 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,550.0 | 20,170.0 | 1.32× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 9,200.0 | 1.32× faster |
| subtract | 3 elements | 247.6 | 187.4 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,762.5 | 39,164.0 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 740.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,975.5 | 35,427.5 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,740.0 | 20,155.0 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| bincount | 1,024 elements | 1,546.5 | 1,160.5 | 1.33× faster |
| pow | 3 elements | 271.0 | 203.3 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,349.5 | 1,010.7 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,935.0 | 20,155.0 | 1.34× faster |
| multiply | 3 elements | 248.9 | 186.2 | 1.34× faster |
| frombuffer.writable | 1,024 elements | 158.5 | 118.5 | 1.34× faster |
| power | 3 elements | 271.5 | 202.8 | 1.34× faster |
| log | 1,024 elements | 3,135.5 | 2,331.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,110.0 | 20,110.0 | 1.35× faster |
| zeros | 1,024 elements | 232.2 | 172.2 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,700.0 | 1.35× faster |
| add | 3 elements | 251.5 | 185.7 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| log2 | 1,024 elements | 3,120.0 | 2,258.5 | 1.38× faster |
| nvarray | 3 elements | 119.7 | 86.6 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| remainder | 3 elements | 272.7 | 196.7 | 1.39× faster |
| mod | 3 elements | 272.9 | 196.6 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 513.3 | 369.3 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 9,200.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 3,250.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 513.7 | 368.2 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 755.0 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 2,300.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,850.0 | 9,150.0 | 1.40× faster |
| isneginf | 1,024 elements | 1,296.0 | 922.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,690.0 | 11,160.0 | 1.41× faster |
| zeros | 3 elements | 119.9 | 85.2 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 9,400.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,910.0 | 11,240.0 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,755.0 | 11,120.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 9,300.0 | 1.42× faster |
| iterable | 3 elements | 110.0 | 77.5 | 1.42× faster |
| iterable | 1,024 elements | 110.0 | 77.5 | 1.42× faster |
| Array method: reshape | 3 elements | 136.9 | 96.4 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,650.0 | 8,900.0 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,445.0 | 3,120.0 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 315.0 | 220.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 9,050.0 | 1.44× faster |
| frombuffer | 3 elements | 166.0 | 115.5 | 1.44× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 7,890.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,900.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| frombuffer | 1,024 elements | 166.5 | 115.5 | 1.44× faster |
| nvarray | 1,024 elements | 229.5 | 158.9 | 1.44× faster |
| empty | 3 elements | 120.0 | 82.9 | 1.45× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,100.0 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 9,000.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 2,990.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,500.0 | 1.46× faster |
| frombuffer.writable | 3 elements | 172.5 | 118.0 | 1.46× faster |
| floor divide | 3 elements | 274.3 | 186.8 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| remainder | 1,024 elements | 7,541.7 | 5,122.4 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| Output reuse: floor divide | 8 × 3, float64 | 620.0 | 420.0 | 1.48× faster |
| mod | 1,024 elements | 7,535.0 | 5,097.2 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.0 | 4,450.0 | 1.48× faster |
| true divide | 3 elements | 244.6 | 164.9 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,740.0 | 2,510.0 | 1.49× faster |
| floor | 1,024 elements | 420.5 | 281.6 | 1.49× faster |
| random.seed | seed value | 1,424.0 | 953.0 | 1.49× faster |
| arctan | 1,024 elements | 3,593.5 | 2,396.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,500.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 4,500.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 270.0 | 180.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 1,510.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,274.7 | 1,503.5 | 1.51× faster |
| interp | 1,024 elements | 4,787.5 | 3,148.0 | 1.52× faster |
| fromiter | 3 elements | 373.0 | 245.0 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 261.9 | 172.0 | 1.52× faster |
| divide | 3 elements | 246.0 | 160.9 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| ceil | 1,024 elements | 423.9 | 277.0 | 1.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 300.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,550.0 | 8,100.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 650.0 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.0 | 168.6 | 1.55× faster |
| concatenate | 3 elements | 424.5 | 273.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 450.0 | 1.56× faster |
| square | 3 elements | 259.5 | 166.5 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,950.0 | 8,300.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,200.0 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D vector subtraction | pre-existing rows | 261.8 | 167.5 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.0 | 166.3 | 1.56× faster |
| empty | 1,024 elements | 141.4 | 90.4 | 1.56× faster |
| not equal | 1,024 elements | 592.3 | 378.1 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,322.5 | 16,142.5 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 455.0 | 290.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| equal | 1,024 elements | 591.8 | 376.1 | 1.57× faster |
| 2D vector addition | pre-existing rows | 260.8 | 165.4 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 3D vector addition | pre-existing rows | 265.8 | 167.6 | 1.59× faster |
| greater | 1,024 elements | 597.9 | 376.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 7,800.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 7,800.0 | 1.59× faster |
| less | 1,024 elements | 596.2 | 375.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,260.0 | 1.59× faster |
| expm1 | 1,024 elements | 2,963.5 | 1,860.0 | 1.59× faster |
| greater equal | 1,024 elements | 599.2 | 375.7 | 1.59× faster |
| less equal | 1,024 elements | 599.6 | 375.5 | 1.60× faster |
| negative | 1,024 elements | 419.4 | 262.6 | 1.60× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 3,860.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 799.9 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| ndim | 3 elements | 151.5 | 94.5 | 1.60× faster |
| ndim | 1,024 elements | 151.5 | 94.5 | 1.60× faster |
| abs | 1,024 elements | 423.1 | 263.6 | 1.61× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,420.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,841.5 | 2,379.1 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| vecdot | 1,024 elements | 879.0 | 544.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,700.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| var | 3 elements | 4,576.5 | 2,816.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| squeeze | 1 × 3 | 249.0 | 153.0 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.1 | 148.0 | 1.63× faster |
| array | 3 elements | 221.4 | 135.8 | 1.63× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,845.0 | 1,130.0 | 1.63× faster |
| absolute | 1,024 elements | 430.3 | 263.4 | 1.63× faster |
| trunc | 3 elements | 270.5 | 165.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 7,900.0 | 1.64× faster |
| copysign | 3 elements | 280.0 | 170.5 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 425.0 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,700.0 | 1,030.0 | 1.65× faster |
| prod | 1,024 elements | 2,162.5 | 1,308.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,100.0 | 1.66× faster |
| var | 1,024 elements | 5,566.5 | 3,346.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| add | 1,024 elements | 490.8 | 294.4 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 5,800.0 | 1.67× faster |
| arange | 1,024 elements | 446.9 | 266.3 | 1.68× faster |
| empty like | 3 elements | 206.5 | 123.0 | 1.68× faster |
| fabs | 3 elements | 261.5 | 155.5 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 6,000.0 | 1.68× faster |
| multiply | 1,024 elements | 494.4 | 293.5 | 1.68× faster |
| subtract | 1,024 elements | 494.5 | 293.2 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| fmax | 3 elements | 286.5 | 169.5 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,800.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,900.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| Array method: copy | 3 elements | 163.8 | 96.5 | 1.70× faster |
| fmin | 3 elements | 291.5 | 171.5 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 735.0 | 1.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 7,360.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 590.0 | 1.71× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| atleast 1d | 3 elements | 226.5 | 132.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,385.0 | 805.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 1,980.3 | 1,147.4 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,600.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,900.0 | 1.73× faster |
| arcsin | 1,024 elements | 4,223.5 | 2,441.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| flip | 3 elements | 342.0 | 197.5 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,400.0 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 248.0 | 142.9 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| Array method: flatten | 3 elements | 166.4 | 95.8 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,685.0 | 17,080.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 229.5 | 132.0 | 1.74× faster |
| ones | 1,024 elements | 726.1 | 417.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 6,000.0 | 1.74× faster |
| diagonal | 1 × 3 | 467.0 | 267.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 6,500.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,350.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 6,000.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 350.0 | 200.0 | 1.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 455.0 | 260.0 | 1.75× faster |
| size | 3 elements | 179.5 | 102.5 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 405.0 | 1.75× faster |
| isposinf | 1,024 elements | 1,627.0 | 926.5 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| rad2deg | 3 elements | 226.8 | 128.5 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 265.0 | 150.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| arcsinh | 3 elements | 261.0 | 147.5 | 1.77× faster |
| fmin.different | 3 elements | 259.5 | 146.5 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| flip | 1,024 elements | 349.0 | 197.0 | 1.77× faster |
| size | 1,024 elements | 180.0 | 101.5 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,370.0 | 17,080.0 | 1.78× faster |
| log | 3 elements | 259.0 | 145.5 | 1.78× faster |
| degrees | 3 elements | 227.1 | 127.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| integer less | 3 elements, int64 | 247.4 | 138.5 | 1.79× faster |
| integer less equal | 3 elements, int64 | 248.3 | 138.9 | 1.79× faster |
| integer equal | 3 elements, int64 | 247.3 | 138.2 | 1.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,450.0 | 1.79× faster |
| rint | 3 elements | 259.5 | 144.5 | 1.80× faster |
| log10 | 3 elements | 260.0 | 144.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| integer power | 3 elements, int64 | 246.8 | 136.8 | 1.80× faster |
| integer greater | 3 elements, int64 | 249.8 | 138.2 | 1.81× faster |
| left shift | 3 elements | 246.0 | 135.9 | 1.81× faster |
| diagonal | 32 × 32 | 488.0 | 269.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 247.6 | 136.5 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 250.7 | 138.1 | 1.82× faster |
| full | 1,024 elements | 655.5 | 361.0 | 1.82× faster |
| log1p | 3 elements | 273.0 | 150.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 505.0 | 1.82× faster |
| right shift | 3 elements | 247.1 | 135.6 | 1.82× faster |
| integer not equal | 3 elements, int64 | 251.7 | 138.1 | 1.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| log10 | 1,024 elements | 4,857.0 | 2,662.5 | 1.82× faster |
| expm1 | 3 elements | 266.5 | 146.0 | 1.83× faster |
| bitwise xor | 3 elements | 249.4 | 136.6 | 1.83× faster |
| log2 | 3 elements | 263.5 | 144.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 257.2 | 140.4 | 1.83× faster |
| bitwise or | 3 elements | 248.4 | 135.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,990.0 | 8,720.0 | 1.83× faster |
| square | 1,024 elements | 454.0 | 247.5 | 1.83× faster |
| Array method: copy | 1,024 elements | 333.7 | 181.6 | 1.84× faster |
| integer mod | 3 elements, int64 | 246.8 | 134.3 | 1.84× faster |
| bincount | 3 elements | 266.5 | 145.0 | 1.84× faster |
| bitwise and | 3 elements | 249.7 | 135.8 | 1.84× faster |
| integer remainder | 3 elements, int64 | 246.7 | 134.1 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| 3D vector component-wise division | pre-existing rows | 258.5 | 140.3 | 1.84× faster |
| logical xor | 3 elements | 253.5 | 137.4 | 1.84× faster |
| sinh | 3 elements | 269.5 | 146.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| not equal | 3 elements | 255.8 | 138.5 | 1.85× faster |
| less | 3 elements | 258.1 | 139.4 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 820.0 | 1.85× faster |
| deg2rad | 3 elements | 229.0 | 123.4 | 1.86× faster |
| arctan | 3 elements | 271.0 | 146.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| equal | 3 elements | 256.0 | 137.8 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| sin out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| Array method: astype | 3 elements | 203.3 | 108.9 | 1.87× faster |
| signbit | 3 elements | 245.5 | 131.5 | 1.87× faster |
| arcsin | 3 elements | 268.0 | 143.5 | 1.87× faster |
| integer add | 3 elements, int64 | 246.5 | 131.9 | 1.87× faster |
| radians | 3 elements | 231.5 | 123.6 | 1.87× faster |
| greater equal | 3 elements | 260.5 | 139.0 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| greater | 3 elements | 261.2 | 139.1 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| logical or | 3 elements | 258.9 | 137.5 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 245.0 | 130.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,750.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,260.0 | 3,850.0 | 1.89× faster |
| integer subtract | 3 elements, int64 | 246.7 | 130.7 | 1.89× faster |
| Array method: flatten | 1,024 elements | 344.0 | 182.0 | 1.89× faster |
| less equal | 3 elements | 260.2 | 137.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,850.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,390.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,000.0 | 1.90× faster |
| exp | 3 elements | 271.0 | 142.5 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| integer add | 1,024 elements, int64 | 476.2 | 249.7 | 1.91× faster |
| unique | 1,024 elements | 12,319.0 | 6,455.8 | 1.91× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| integer subtract | 1,024 elements, int64 | 480.1 | 250.4 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,650.0 | 1,900.0 | 1.92× faster |
| sin out | 512 elements | 2,730.0 | 1,420.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| isscalar | 1,024 elements | 435.5 | 226.0 | 1.93× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 4,800.0 | 1.93× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| integer multiply | 3 elements, int64 | 252.5 | 130.7 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| where | 1,024 elements | 1,098.8 | 568.2 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 1,790.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 165.0 | 1.94× faster |
| integer divmod | 3 elements, int64 | 549.1 | 282.6 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,850.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| ceil | 3 elements | 231.4 | 118.8 | 1.95× faster |
| operator.divmod | 3 elements | 585.4 | 299.8 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,360.0 | 17,070.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| arange | 3 elements | 261.9 | 133.8 | 1.96× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,670.0 | 1.96× faster |
| arctan2 | 1,024 elements | 8,668.1 | 4,425.7 | 1.96× faster |
| isnan | 3 elements | 260.0 | 132.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| isscalar | 3 elements | 440.5 | 224.0 | 1.97× faster |
| floor | 3 elements | 232.3 | 117.9 | 1.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,070.0 | 9,155.0 | 1.97× faster |
| nanmax | 1,024 elements, finite/NaN | 1,834.0 | 927.5 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,800.0 | 1.98× faster |
| sinh | 1,024 elements | 4,936.0 | 2,493.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,700.0 | 17,020.0 | 1.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,838.0 | 928.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 121.0 | 1.99× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,340.0 | 670.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| isfinite | 3 elements | 265.0 | 132.5 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,300.3 | 649.3 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,301.0 | 649.1 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 4,900.0 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 1,190.0 | 2.01× faster |
| full like | 1,024 elements | 808.0 | 401.0 | 2.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,600.0 | 2.02× faster |
| logical and | 3 elements | 257.5 | 127.6 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,800.0 | 2.02× faster |
| hypot | 3 elements | 251.3 | 123.7 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| operator.floordiv | 3 elements | 259.8 | 127.7 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,870.0 | 1,410.0 | 2.04× faster |
| array split | 1,024 elements | 3,852.5 | 1,891.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| isinf | 3 elements | 268.5 | 131.0 | 2.05× faster |
| copy | 3 elements | 310.0 | 151.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,520.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| concatenate | 1,024 elements | 949.0 | 459.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 7,350.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,118.8 | 1,504.8 | 2.07× faster |
| round.decimals | 3 elements | 1,487.5 | 717.5 | 2.07× faster |
| operator.left shift | 3 elements | 258.8 | 124.8 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,312.6 | 632.6 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,620.0 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 7,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,210.0 | 3,940.0 | 2.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 4,600.0 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.0 | 235.6 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 7,400.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,300.0 | 2.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 935.0 | 2.10× faster |
| operator.right shift | 3 elements | 258.9 | 123.4 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,750.0 | 7,500.0 | 2.10× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 260.5 | 124.0 | 2.10× faster |
| repeat | 1,024 elements | 1,729.0 | 823.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,799.9 | 7,500.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 7,400.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 7,300.0 | 2.11× faster |
| split | 1,024 elements | 4,255.5 | 2,016.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.4 | 123.8 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 776.8 | 367.6 | 2.11× faster |
| ones like | 1,024 elements | 940.0 | 444.5 | 2.11× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 130.0 | 2.12× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| operator.xor | 3 elements | 261.5 | 123.6 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 635.0 | 300.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 497.4 | 234.7 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| atleast 2d | 1,024 elements | 406.0 | 191.0 | 2.13× faster |
| result type | 3 elements | 143.5 | 67.5 | 2.13× faster |
| shape | 1,024 elements | 166.0 | 78.0 | 2.13× faster |
| atleast 2d | 3 elements | 405.5 | 190.5 | 2.13× faster |
| copy | 1,024 elements | 496.0 | 233.0 | 2.13× faster |
| result type | 1,024 elements | 143.8 | 67.5 | 2.13× faster |
| normalize | 1,024 elements | 1,927.4 | 904.7 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 750.0 | 2.13× faster |
| sin | 3 elements | 237.9 | 111.5 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 700.0 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 263.9 | 123.1 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 263.1 | 122.6 | 2.15× faster |
| integer operator.less | 3 elements, int64 | 264.9 | 123.2 | 2.15× faster |
| arctan2 | 3 elements | 268.8 | 125.0 | 2.15× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,280.0 | 1,060.0 | 2.15× faster |
| integer operator.not equal | 3 elements, int64 | 264.6 | 122.9 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 290.0 | 2.16× faster |
| cos | 3 elements | 232.3 | 107.7 | 2.16× faster |
| arccos | 3 elements | 236.6 | 109.5 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 266.1 | 123.0 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 261.5 | 120.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 260.6 | 120.1 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 267.2 | 123.1 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,140.0 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 570.0 | 2.18× faster |
| tan | 3 elements | 236.1 | 108.4 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| maximum | 3 elements | 256.8 | 117.5 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| array split | 3 elements | 3,254.5 | 1,486.0 | 2.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 920.0 | 420.0 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| cos | 1,024 elements | 2,843.2 | 1,297.2 | 2.19× faster |
| linalg.norm | 1,024 elements | 1,211.9 | 552.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 4,220.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| sum method: out | 8 × 4 × 3, float64 | 950.0 | 430.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| minimum | 3 elements | 257.1 | 116.3 | 2.21× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,300.0 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 540.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 228.9 | 103.0 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 175.0 | 2.23× faster |
| bitwise invert | 3 elements | 228.9 | 102.6 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 4,200.0 | 2.24× faster |
| integer positive | 3 elements, int64 | 228.9 | 102.2 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 289.0 | 129.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 455.0 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 260.6 | 116.2 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 791.1 | 352.0 | 2.25× faster |
| logical not | 3 elements | 230.3 | 102.4 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 258.7 | 114.9 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,300.0 | 2.25× faster |
| sign | 3 elements | 233.3 | 103.3 | 2.26× faster |
| around.decimals | 3 elements | 1,480.0 | 655.0 | 2.26× faster |
| positive | 3 elements | 229.9 | 101.7 | 2.26× faster |
| invert | 3 elements | 230.6 | 102.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 230.0 | 101.6 | 2.26× faster |
| integer absolute | 3 elements, int64 | 229.6 | 101.3 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 635.0 | 280.0 | 2.27× faster |
| bitwise not | 3 elements | 231.1 | 101.9 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 422.4 | 186.1 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,715.0 | 4,710.0 | 2.27× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 4,000.0 | 2.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,855.0 | 815.0 | 2.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,600.0 | 2.28× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 699.9 | 2.29× faster |
| split | 3 elements | 3,726.5 | 1,629.5 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 262.5 | 114.6 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 246.0 | 107.2 | 2.29× faster |
| bool | scalar 1,024 | 178.0 | 77.5 | 2.30× faster |
| integer minimum | 3 elements, int64 | 246.5 | 107.3 | 2.30× faster |
| bool | scalar 3 | 178.5 | 77.5 | 2.30× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,165.0 | 3,110.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,320.0 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 270.0 | 2.31× faster |
| count nonzero | 3 elements | 220.5 | 95.0 | 2.32× faster |
| indices | 32 × 32 | 2,318.0 | 998.5 | 2.32× faster |
| arcsinh | 1,024 elements | 6,724.0 | 2,893.5 | 2.32× faster |
| unravel index | 3 elements | 500.5 | 215.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,650.0 | 2,850.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| transpose | 16 × 64 | 286.5 | 122.5 | 2.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 560.0 | 2.34× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,900.0 | 2.35× faster |
| Array method: all | 1,024 elements | 1,134.2 | 482.7 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,900.0 | 2.36× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,600.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 6,300.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 6,300.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 950.0 | 400.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,450.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| transpose | 1 × 3 | 293.5 | 122.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 233.2 | 96.8 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,400.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 6,400.0 | 2.41× faster |
| array equal | 1,024 elements | 1,330.0 | 550.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| abs | 3 elements | 237.6 | 97.8 | 2.43× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 7,040.0 | 2.43× faster |
| sqrt | 3 elements | 227.0 | 93.4 | 2.43× faster |
| absolute | 3 elements | 236.2 | 97.0 | 2.44× faster |
| array equiv | 1,024 elements | 1,519.0 | 623.5 | 2.44× faster |
| negative | 3 elements | 233.2 | 95.7 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,540.0 | 630.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 235.5 | 96.1 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,755.0 | 1,530.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 4,800.0 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 441.7 | 178.8 | 2.47× faster |
| Array method: min | 3 elements | 376.6 | 152.3 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 385.0 | 2.49× faster |
| frombuffer.offset | 3 elements | 331.0 | 132.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Array method: max | 3 elements | 380.9 | 152.0 | 2.51× faster |
| column stack | 1,024 elements | 2,288.5 | 912.5 | 2.51× faster |
| frombuffer.offset | 1,024 elements | 332.5 | 132.5 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,280.0 | 2,900.0 | 2.51× faster |
| fliplr | 3 elements | 264.0 | 105.0 | 2.51× faster |
| isclose | 1,024 elements | 10,875.5 | 4,315.5 | 2.52× faster |
| linspace: dtype=int64 | 512 samples | 4,090.0 | 1,620.0 | 2.52× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 4,700.0 | 2.53× faster |
| take | 1,024 elements | 2,442.5 | 962.5 | 2.54× faster |
| Output reuse: sum | 512 × 3, float64 | 4,240.0 | 1,670.0 | 2.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 635.0 | 250.0 | 2.54× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 3,855.0 | 2.55× faster |
| nonzero | 3 elements | 397.0 | 154.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| fliplr | 1,024 elements | 270.0 | 104.5 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 247.6 | 95.8 | 2.58× faster |
| tan | 1,024 elements | 3,720.6 | 1,433.8 | 2.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 94.5 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 246.0 | 94.3 | 2.61× faster |
| integer operator.positive | 3 elements, int64 | 246.4 | 94.4 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,865.0 | 4,530.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,500.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,500.0 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,835.0 | 700.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 2,300.0 | 2.63× faster |
| integer operator.invert | 3 elements, int64 | 246.0 | 93.5 | 2.63× faster |
| divmod | 3 elements | 581.0 | 220.8 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 249.0 | 94.6 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| intp | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,428.0 | 7,354.0 | 2.64× faster |
| int64 | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,590.0 | 600.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| reshape | 1,024 elements | 448.5 | 169.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,736.0 | 7,435.9 | 2.65× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,150.0 | 2,300.0 | 2.67× faster |
| diag | 32 elements | 960.5 | 359.0 | 2.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,350.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,150.0 | 2.69× faster |
| array equiv | 3 elements | 1,065.5 | 396.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,698.8 | 629.1 | 2.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,515.0 | 560.0 | 2.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,701.0 | 627.4 | 2.71× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 350.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 350.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,050.0 | 2.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,300.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Array method: prod | 3 elements | 429.0 | 157.0 | 2.73× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Array method: any | 3 elements | 743.5 | 272.0 | 2.73× faster |
| int64 | scalar 1,024 | 205.5 | 75.0 | 2.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,550.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.7 | 184.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,350.0 | 2.77× faster |
| unravel index | 1,024 elements | 1,918.0 | 693.0 | 2.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.3 | 182.5 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,100.0 | 2.77× faster |
| intp | scalar 1,024 | 208.5 | 75.0 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,050.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matmul | 1,024 elements | 903.8 | 324.3 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,709.0 | 612.2 | 2.79× faster |
| 3D vector negation | pre-existing rows | 249.5 | 89.3 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,400.0 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,000.0 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,370.0 | 4,770.0 | 2.80× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,100.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| allclose | 1,024 elements | 11,949.0 | 4,253.0 | 2.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.4 | 182.3 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,855.0 | 1,015.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.1 | 182.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,510.0 | 2.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 145.0 | 2.83× faster |
| Arguments: index range | 8 × 3, float64 | 1,245.0 | 440.0 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.4 | 181.1 | 2.83× faster |
| array equal | 3 elements | 894.5 | 315.5 | 2.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.6 | 180.9 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,175.0 | 4,630.0 | 2.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.0 | 176.5 | 2.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,050.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| random.rand | 3 elements | 400.0 | 140.0 | 2.86× faster |
| squared distance | 1,024 elements | 1,363.8 | 476.5 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.4 | 184.5 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D vector negation | pre-existing rows | 254.1 | 88.5 | 2.87× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 780.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 2,000.0 | 2.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 433.1 | 150.2 | 2.88× faster |
| Array method: sum | 1,024 elements | 600.2 | 207.9 | 2.89× faster |
| sin | 1,024 elements | 4,119.6 | 1,426.3 | 2.89× faster |
| outer | 1,024 elements | 7,101.5 | 2,454.5 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| column stack | 3 elements | 1,250.0 | 431.0 | 2.90× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.5 | 183.7 | 2.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.9 | 173.3 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 262.5 | 90.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 538.7 | 183.9 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.9 | 182.4 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| diag | 3 elements | 747.5 | 254.5 | 2.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.8 | 181.3 | 2.94× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 530.0 | 2.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.6 | 181.6 | 2.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 765.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,320.0 | 4,490.0 | 2.97× faster |
| eye | 32 × 32 | 1,035.5 | 349.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.2 | 178.3 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,295.0 | 4,470.0 | 2.97× faster |
| sort | 3 elements, non-monotonic | 596.0 | 200.0 | 2.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 790.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,365.0 | 4,480.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 524.7 | 175.3 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 299.9 | 3.00× faster |
| Array method: astype | 1,024 elements | 638.1 | 212.6 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,055.0 | 1,340.0 | 3.03× faster |
| eye | 2 × 2 | 748.5 | 246.5 | 3.04× faster |
| matmul | 3 elements | 470.4 | 153.6 | 3.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 610.0 | 3.07× faster |
| reshape | 3 elements | 471.0 | 153.5 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 490.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,810.0 | 4,480.0 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.7 | 134.2 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 610.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 300.0 | 3.10× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 499.9 | 3.10× faster |
| vstack | 1,024 elements | 1,945.5 | 627.0 | 3.10× faster |
| 2D vector addition | existing row, tuple as right operand | 416.6 | 134.1 | 3.11× faster |
| trace | 32 × 32 | 711.5 | 229.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 417.4 | 134.1 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.7 | 134.8 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| operator.matmul | 1,024 elements | 895.0 | 285.5 | 3.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.6 | 135.7 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 255.0 | 3.14× faster |
| vstack | 3 elements | 1,336.5 | 425.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,170.0 | 3.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.6 | 134.5 | 3.16× faster |
| diff | 1,024 elements | 1,557.0 | 493.0 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.0 | 1,490.0 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 730.0 | 3.17× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 414.1 | 130.1 | 3.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 437.2 | 136.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,955.0 | 4,320.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,955.0 | 4,320.0 | 3.23× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,550.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.3 | 137.8 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,965.0 | 4,320.0 | 3.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,205.0 | 680.0 | 3.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.3 | 137.3 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,415.0 | 1,360.0 | 3.25× faster |
| trace | 1 × 3 | 706.5 | 217.5 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 392.2 | 120.7 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as right operand | 441.8 | 135.5 | 3.26× faster |
| Arguments: unique equal nan | 512 elements | 7,750.0 | 2,375.0 | 3.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 380.0 | 3.26× faster |
| 3D vector addition | existing row, tuple as left operand | 442.8 | 135.2 | 3.28× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.7 | 136.6 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,550.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,850.0 | 3.30× faster |
| determinant | 32 × 32 | 6,501.0 | 1,955.0 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.7 | 125.8 | 3.33× faster |
| diff | 3 elements | 1,324.0 | 397.0 | 3.34× faster |
| integer divide | 3 elements, int64 | 528.4 | 158.2 | 3.34× faster |
| linalg.det | 32 × 32 | 6,538.0 | 1,953.8 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| broadcast arrays | 3 elements | 828.0 | 246.5 | 3.36× faster |
| broadcast arrays | 1,024 elements | 828.0 | 246.5 | 3.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 447.0 | 132.0 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| integer true divide | 3 elements, int64 | 538.0 | 158.4 | 3.40× faster |
| ravel multi index | 3 elements | 608.0 | 179.0 | 3.40× faster |
| positive | 1,024 elements | 639.9 | 188.3 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: mean | 512 × 3, float64 | 5,210.0 | 1,530.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,334.6 | 1,272.3 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| rollaxis | 16 × 64 | 519.5 | 152.0 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 470.0 | 3.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 510.0 | 3.43× faster |
| inner | 1,024 elements | 951.5 | 276.5 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 899.9 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.6 | 127.9 | 3.44× faster |
| dot | 1,024 elements | 827.5 | 239.9 | 3.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,000.0 | 3.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,630.0 | 1,340.0 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,650.0 | 3.48× faster |
| rollaxis | 1 × 3 | 524.5 | 150.5 | 3.49× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 680.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,900.0 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,130.0 | 3.51× faster |
| nonzero | 1,024 elements | 2,977.5 | 846.5 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| stack | 1,024 elements | 1,868.0 | 529.8 | 3.53× faster |
| integer operator.matmul | 3 elements, int64 | 470.6 | 133.3 | 3.53× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.0 | 1,080.0 | 3.54× faster |
| distance | 1,024 elements | 1,813.9 | 511.9 | 3.54× faster |
| all | 1,024 elements | 1,562.7 | 440.7 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| arccos | 1,024 elements | 4,562.9 | 1,283.0 | 3.56× faster |
| empty like | 1,024 elements | 426.0 | 119.5 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,700.0 | 3,000.0 | 3.57× faster |
| vecdot | 3 elements | 446.0 | 125.0 | 3.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.0 | 1,990.0 | 3.57× faster |
| take | 3 elements | 622.0 | 174.0 | 3.57× faster |
| identity | 32 × 32 | 1,360.0 | 379.0 | 3.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,180.0 | 3.59× faster |
| moveaxis | 1 × 3 | 1,701.0 | 473.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 250.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| where | 3 elements | 489.9 | 135.3 | 3.62× faster |
| moveaxis | 16 × 64 | 1,711.5 | 472.5 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| flatnonzero | 3 elements | 765.0 | 211.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| in-place bitwise or | 3 elements | 550.0 | 150.0 | 3.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 940.0 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 450.0 | 3.69× faster |
| cross | 1,024 × 3 | 16,514.0 | 4,457.4 | 3.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| squared length | 1,024 elements | 859.6 | 230.6 | 3.73× faster |
| flatnonzero | 1,024 elements | 3,374.0 | 903.0 | 3.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| full like | 3 elements | 623.0 | 165.5 | 3.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,365.0 | 1,680.0 | 3.79× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 300.0 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 480.0 | 3.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,438.5 | 1,157.5 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,685.0 | 1,220.0 | 3.84× faster |
| full | 3 elements | 481.0 | 125.0 | 3.85× faster |
| identity | 2 × 2 | 1,070.0 | 277.5 | 3.86× faster |
| rad2deg | 1,024 elements | 1,213.8 | 314.7 | 3.86× faster |
| broadcast shapes | 1,024 elements | 793.0 | 205.5 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 215.0 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,117.0 | 1,843.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| integer operator.true divide | 3 elements, int64 | 542.1 | 139.4 | 3.89× faster |
| degrees | 1,024 elements | 1,211.4 | 311.3 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| interp.unordered | 3 elements | 641.0 | 164.0 | 3.91× faster |
| operator.matmul | 3 elements | 458.5 | 117.0 | 3.92× faster |
| Array protocol: repr | 1,024 int64 elements | 15,729.0 | 4,006.6 | 3.93× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,675.0 | 1,445.0 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,520.0 | 385.0 | 3.95× faster |
| broadcast to | 3 elements | 1,486.0 | 374.0 | 3.97× faster |
| stack | 3 elements | 1,345.2 | 337.7 | 3.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 640.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,960.0 | 740.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| broadcast to | 1,024 elements | 1,503.5 | 375.0 | 4.01× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,365.0 | 340.0 | 4.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 550.0 | 4.02× faster |
| unique: return index | 512 elements | 13,230.0 | 3,290.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,390.0 | 1,330.0 | 4.05× faster |
| searchsorted | 3 elements | 590.5 | 145.0 | 4.07× faster |
| broadcast shapes | 3 elements | 839.0 | 206.0 | 4.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 520.0 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| Array method: sum | 3 elements | 373.9 | 90.3 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| repeat | 3 elements | 582.5 | 140.5 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,325.0 | 4.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 510.0 | 4.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 430.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| interp | 3 elements | 642.0 | 153.5 | 4.18× faster |
| std | 1,024 elements | 5,907.0 | 1,411.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,246.5 | 1,009.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Array method: all | 3 elements | 634.0 | 150.4 | 4.22× faster |
| Array method: mean | 1,024 elements | 1,562.0 | 370.0 | 4.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| ix  | 1,024 elements | 1,466.8 | 341.7 | 4.29× faster |
| interp.unordered | 1,024 elements | 46,104.5 | 10,692.0 | 4.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 630.0 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,645.0 | 380.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 500.0 | 4.40× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 4,600.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 314.7 | 70.8 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 750.0 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,190.0 | 6,950.0 | 4.49× faster |
| ix  | 3 elements | 1,478.0 | 328.9 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,375.0 | 750.0 | 4.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,400.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Array protocol: contains | 1,024 int64 elements | 1,188.8 | 259.6 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| Array method: any | 1,024 elements | 1,243.0 | 269.5 | 4.61× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,980.0 | 6,045.0 | 4.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,545.0 | 6,810.0 | 4.63× faster |
| argmin | 3 elements | 673.0 | 145.0 | 4.64× faster |
| hstack | 1,024 elements | 1,513.1 | 324.5 | 4.66× faster |
| argmax | 3 elements | 669.5 | 143.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 700.0 | 4.69× faster |
| expand dims | 3 elements | 1,093.0 | 232.5 | 4.70× faster |
| ravel multi index | 1,024 elements | 3,658.0 | 776.5 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 610.0 | 4.79× faster |
| fabs | 1,024 elements | 1,554.0 | 322.5 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,720.0 | 5,960.0 | 4.82× faster |
| inner | 3 elements | 509.0 | 105.5 | 4.82× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,915.0 | 2,050.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,905.0 | 2,040.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Array method: mean | 3 elements | 1,297.5 | 265.0 | 4.90× faster |
| around | 3 elements | 667.0 | 135.5 | 4.92× faster |
| sum | 1,024 elements | 1,098.9 | 222.5 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 455.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,900.0 | 580.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 6,370.0 | 1,273.0 | 5.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 180.0 | 5.11× faster |
| zeros like | 1,024 elements | 862.9 | 168.5 | 5.12× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 440.0 | 5.14× faster |
| argsort | 3 elements, non-monotonic | 789.0 | 153.0 | 5.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| array | 1,024 elements | 20,976.5 | 3,974.8 | 5.28× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 180.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| expand dims | 1,024 elements | 1,235.0 | 231.0 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,060.0 | 5,190.0 | 5.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,175.0 | 5,210.0 | 5.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| in-place bitwise and | 3 elements | 550.0 | 100.0 | 5.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,455.0 | 5,170.0 | 5.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,390.0 | 5,150.0 | 5.51× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,155.0 | 4,680.0 | 5.59× faster |
| zeros like: dtype=float | 8 elements | 755.0 | 135.0 | 5.59× faster |
| dot | 3 elements | 401.6 | 71.8 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 3D vector dot product | pre-existing rows | 400.2 | 71.4 | 5.61× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,395.0 | 4,690.0 | 5.63× faster |
| ones like | 3 elements | 741.0 | 131.5 | 5.63× faster |
| 2D vector dot product | pre-existing rows | 398.5 | 70.7 | 5.64× faster |
| argwhere | 1,024 elements | 4,023.5 | 711.7 | 5.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 570.0 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 450.0 | 5.71× faster |
| radians | 1,024 elements | 1,206.7 | 210.1 | 5.74× faster |
| deg2rad | 1,024 elements | 1,208.3 | 209.9 | 5.76× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,810.0 | 4,635.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| round | 3 elements | 607.1 | 104.9 | 5.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,025.0 | 4,635.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,045.0 | 3,580.0 | 5.88× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 250.0 | 5.88× faster |
| Output reuse: prod | 8 × 3, float64 | 1,130.0 | 190.0 | 5.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 100.0 | 6.00× faster |
| Arguments: interp period | 8 elements | 5,760.0 | 960.0 | 6.00× faster |
| ptp | 3 elements | 1,323.5 | 219.5 | 6.03× faster |
| random.uniform | 3 elements | 1,084.0 | 179.5 | 6.04× faster |
| Arguments: unique options | 512 elements | 20,735.0 | 3,430.0 | 6.05× faster |
| unique: return index | 8 elements | 2,725.0 | 450.0 | 6.06× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,540.0 | 910.0 | 6.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 195.0 | 6.10× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 140.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 420.0 | 6.12× faster |
| ones | 3 elements | 532.6 | 86.8 | 6.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,530.0 | 410.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,750.0 | 280.0 | 6.25× faster |
| diagflat | 32 elements | 2,582.0 | 411.5 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 350.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| cumsum | 3 elements | 886.5 | 136.5 | 6.49× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| mean | 1,024 elements | 1,826.5 | 274.5 | 6.65× faster |
| prod | 3 elements | 889.0 | 133.5 | 6.66× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 180.0 | 6.72× faster |
| isneginf | 3 elements | 836.5 | 124.0 | 6.75× faster |
| outer | 3 elements | 1,226.0 | 179.5 | 6.83× faster |
| tile | 1,024 elements | 2,179.5 | 316.5 | 6.89× faster |
| any | 3 elements | 1,157.0 | 168.0 | 6.89× faster |
| linspace: dtype=int64 | 8 samples | 3,170.0 | 460.0 | 6.89× faster |
| clip | 3 elements | 1,171.0 | 167.4 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| hstack | 3 elements | 982.7 | 140.1 | 7.01× faster |
| squared length | 3 elements | 436.7 | 61.9 | 7.05× faster |
| 3D vector squared length | pre-existing rows | 438.1 | 61.9 | 7.08× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| zeros like | 3 elements | 684.8 | 95.9 | 7.14× faster |
| interp.periodic | 3 elements | 5,698.5 | 797.5 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 433.5 | 60.6 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,035.0 | 25,250.0 | 7.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,705.0 | 1,710.0 | 7.43× faster |
| diagflat | 3 elements | 2,298.0 | 308.5 | 7.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,660.0 | 7.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,455.0 | 1,650.0 | 7.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 140.0 | 7.57× faster |
| indices | 2 × 2 | 1,518.0 | 198.0 | 7.67× faster |
| amax | 3 elements | 846.5 | 110.3 | 7.67× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 360.0 | 7.75× faster |
| amin | 3 elements | 846.8 | 108.0 | 7.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,265.0 | 160.0 | 7.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 120.0 | 8.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| isposinf | 3 elements | 1,033.5 | 127.0 | 8.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,230.0 | 150.0 | 8.20× faster |
| cumprod | 3 elements | 865.8 | 104.5 | 8.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| linspace: dtype=bool | 8 samples | 3,010.0 | 360.0 | 8.36× faster |
| sum | 3 elements | 873.4 | 103.1 | 8.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| roll | 1,024 elements | 3,879.5 | 437.5 | 8.87× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 270.0 | 8.89× faster |
| linspace | 1,024 elements | 3,161.5 | 354.1 | 8.93× faster |
| 3D vector squared distance | pre-existing rows | 674.1 | 75.3 | 8.95× faster |
| squared distance | 3 elements | 673.7 | 75.0 | 8.98× faster |
| linspace: retstep=True | 8 samples | 2,605.0 | 290.0 | 8.98× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 672.2 | 72.2 | 9.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| distance | 3 elements | 1,082.5 | 114.2 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 3D vector distance | pre-existing rows | 1,086.8 | 114.0 | 9.53× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,225.0 | 230.0 | 9.67× faster |
| 2D vector distance | pre-existing rows | 1,091.1 | 112.6 | 9.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,230.0 | 230.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| nansum | 3 elements, finite/NaN | 2,250.0 | 231.0 | 9.74× faster |
| any | 1,024 elements | 1,647.5 | 169.0 | 9.75× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 781.1 | 78.8 | 9.91× faster |
| mean | 3 elements | 1,558.0 | 156.5 | 9.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| linalg.norm | 3 elements | 786.0 | 78.4 | 10.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,950.0 | 790.0 | 10.06× faster |
| all | 3 elements | 1,070.4 | 106.3 | 10.07× faster |
| random.randint | 3 elements | 2,357.0 | 233.5 | 10.09× faster |
| 2D vector length (norm) | pre-existing rows | 784.1 | 77.3 | 10.14× faster |
| determinant | 3 × 3 | 1,413.8 | 138.1 | 10.24× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| linalg.det | 3 × 3 | 1,442.7 | 137.8 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 650.0 | 10.92× faster |
| Output reuse: mean | 8 × 3, float64 | 2,225.0 | 200.0 | 11.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,670.5 | 141.5 | 11.81× faster |
| unique: return counts | 8 elements | 4,800.0 | 400.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 420.0 | 12.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 500.0 | 12.50× faster |
| nanmax | 3 elements, finite/NaN | 1,625.5 | 127.5 | 12.75× faster |
| argwhere | 3 elements | 1,349.9 | 105.0 | 12.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,620.0 | 200.0 | 13.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmin | 3 elements, finite/NaN | 1,643.5 | 123.5 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,420.0 | 630.0 | 13.37× faster |
| roll | 3 elements | 3,591.0 | 268.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| normalize | 3 elements | 1,225.9 | 91.1 | 13.46× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 410.0 | 13.46× faster |
| 3D vector normalization | pre-existing rows | 1,259.0 | 91.9 | 13.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,925.0 | 140.0 | 13.75× faster |
| 2D vector normalization | pre-existing rows | 1,243.4 | 89.8 | 13.85× faster |
| linspace | 3 elements | 2,431.0 | 172.8 | 14.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,335.0 | 520.0 | 14.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| unique: axis=0, return counts | 512 × 2 | 136,505.0 | 9,315.0 | 14.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 450.0 | 14.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,690.0 | 310.0 | 15.13× faster |
| Array protocol: contains | 3 int64 elements | 914.8 | 59.7 | 15.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 400.0 | 15.37× faster |
| Arguments: unique options | 8 elements | 8,370.0 | 540.0 | 15.50× faster |
| unique: axis=0, return index | 512 × 2 | 145,455.0 | 8,980.0 | 16.20× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 400.0 | 16.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,705.0 | 9,235.0 | 16.64× faster |
| Arguments: var correction | 8 × 3, float64 | 5,275.0 | 310.0 | 17.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,510.0 | 320.0 | 17.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,255.0 | 300.0 | 17.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 300.0 | 18.97× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 290.0 | 19.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,615.0 | 290.0 | 19.36× faster |
| std | 3 elements | 4,905.5 | 208.5 | 23.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,275.0 | 680.0 | 25.40× faster |
| isclose | 3 elements | 8,046.5 | 271.0 | 29.69× faster |
| unique | 3 elements | 6,400.0 | 189.4 | 33.79× faster |
| unique: axis=0, return counts | 8 × 2 | 15,985.0 | 470.0 | 34.01× faster |
| unique: axis=0, return index | 8 × 2 | 14,090.0 | 410.0 | 34.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,820.0 | 540.0 | 36.70× faster |
| allclose | 3 elements | 9,229.5 | 187.5 | 49.22× faster |
| 3D vector cross product | pre-existing rows | 9,727.0 | 97.1 | 100.18× faster |
| cross | 3 elements | 9,817.0 | 96.5 | 101.73× faster |
| Array protocol: repr | 3 int64 elements | 11,141.0 | 86.3 | 129.10× faster |
| coplanar | 4 points | 12,454.5 | 65.5 | 190.15× faster |
| coplanar | 1,024 points | 749,308.0 | 986.5 | 759.56× faster |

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
