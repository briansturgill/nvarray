# nvarray full benchmark (amd64, windows)

**2026-12-15 16:53 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1959/1997**
Median nvarray vs NumPy: **2.52× faster** · Average nvarray vs NumPy: **4.49× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D power with broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,800.0 | 3,200.0 | 1.78× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,305.0 | 1,680.0 | 1.29× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,908.0 | 25,752.0 | 1.23× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,210.0 | 24,705.0 | 1.16× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,280.0 | 7,200.0 | 1.15× slower |
| arctan2 **NumPy wins** | 1,024 elements | 14,065.0 | 15,852.5 | 1.13× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 3,900.0 | 1.11× slower |
| isfinite **NumPy wins** | 1,024 elements | 727.0 | 807.0 | 1.11× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,870.0 | 10,810.0 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 1,002.2 | 1,083.8 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 1,155.3 | 1,246.4 | 1.08× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,610.0 | 4,970.0 | 1.08× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,050.0 | 14,040.0 | 1.08× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,240.0 | 9,930.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,150.0 | 12,900.0 | 1.06× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 900.0 | 955.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 3,700.0 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,995.0 | 18,940.0 | 1.05× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,150.0 | 8,570.0 | 1.05× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 76,430.0 | 79,810.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,200.0 | 12,700.0 | 1.04× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 145.0 | 150.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 94.5 | 97.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.5 | 97.5 | 1.03× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 70,230.0 | 72,455.0 | 1.03× slower |
| tan **NumPy wins** | 1,024 elements | 6,694.8 | 6,904.1 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,700.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 94.5 | 97.0 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,875.0 | 4,990.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,800.0 | 9,000.0 | 1.02× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 24,684.5 | 25,215.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 95.0 | 96.5 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 710.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,505.0 | 7,540.0 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,900.0 | 8,900.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.5 | 51.5 | same speed |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,950.0 | 17,800.0 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 736.1 | 727.9 | 1.01× faster |
| random.rand | 1,024 elements | 7,393.5 | 7,307.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 52.4 | 51.6 | 1.02× faster |
| divmod | 1,024 elements | 14,261.0 | 14,033.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,850.0 | 8,700.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,670.0 | 27,200.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 26,720.0 | 26,100.0 | 1.02× faster |
| power | 1,024 elements | 17,550.0 | 17,109.0 | 1.03× faster |
| log2 | 1,024 elements | 8,779.0 | 8,556.5 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,450.0 | 18,910.0 | 1.03× faster |
| Output reuse: greater | 512 × 3, float64 | 885.0 | 860.0 | 1.03× faster |
| sin out | 512 elements | 2,930.0 | 2,830.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,800.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,195.0 | 3,080.0 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,195.0 | 11,740.0 | 1.04× faster |
| greater | 1,024 elements | 703.1 | 674.8 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,430.0 | 8,090.0 | 1.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,650.0 | 3,500.0 | 1.04× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,603.5 | 66,676.0 | 1.04× faster |
| pow | 1,024 elements | 17,538.0 | 16,781.0 | 1.05× faster |
| arcsin | 1,024 elements | 6,599.5 | 6,313.5 | 1.05× faster |
| log10 | 1,024 elements | 5,801.0 | 5,549.0 | 1.05× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 860.0 | 1.05× faster |
| greater equal | 1,024 elements | 699.1 | 666.9 | 1.05× faster |
| sinh | 1,024 elements | 8,601.0 | 8,203.5 | 1.05× faster |
| Array method: tobytes | 3 elements | 99.0 | 94.4 | 1.05× faster |
| not equal | 1,024 elements | 684.4 | 651.9 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| log1p | 1,024 elements | 7,584.0 | 7,219.5 | 1.05× faster |
| expm1 | 1,024 elements | 6,162.0 | 5,836.5 | 1.06× faster |
| less | 1,024 elements | 709.4 | 669.9 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 8,300.0 | 1.06× faster |
| logical not | 1,024 elements | 1,215.1 | 1,142.6 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 3,700.0 | 1.07× faster |
| equal | 1,024 elements | 707.8 | 662.0 | 1.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 4,300.0 | 1.07× faster |
| exp | 1,024 elements | 5,621.5 | 5,253.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 4,200.0 | 1.07× faster |
| integer divmod | 1,024 elements, int64 | 9,005.3 | 8,382.5 | 1.07× faster |
| arcsinh | 1,024 elements | 19,409.0 | 18,022.0 | 1.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 3,800.0 | 1.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 3,150.0 | 1.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,270.0 | 75,230.0 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,387.5 | 8,687.2 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,600.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,950.0 | 8,260.0 | 1.08× faster |
| bincount | 1,024 elements | 1,482.5 | 1,366.0 | 1.09× faster |
| less equal | 1,024 elements | 785.0 | 721.7 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 8,900.0 | 1.09× faster |
| log | 1,024 elements | 5,722.5 | 5,232.5 | 1.09× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,745.0 | 8,910.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 328.5 | 299.3 | 1.10× faster |
| hypot | 1,024 elements | 5,312.4 | 4,799.4 | 1.11× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| arccos | 1,024 elements | 6,525.5 | 5,876.3 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 8,400.0 | 1.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,200.0 | 1.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.0 | 810.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 80,807.0 | 71,810.0 | 1.13× faster |
| integer not equal | 1,024 elements, int64 | 825.3 | 729.1 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,254.5 | 15,233.5 | 1.13× faster |
| cos | 1,024 elements | 4,171.6 | 3,674.8 | 1.14× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,600.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,609.0 | 81,290.5 | 1.14× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.0 | 780.0 | 1.14× faster |
| vecdot | 1,024 elements | 928.5 | 813.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| interp | 1,024 elements | 7,803.5 | 6,808.5 | 1.15× faster |
| arctan | 1,024 elements | 5,892.0 | 5,140.5 | 1.15× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 94,845.0 | 82,740.0 | 1.15× faster |
| Array method: tolist | 3 elements | 141.4 | 123.3 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,395.0 | 7,280.0 | 1.15× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.0 | 1,370.0 | 1.15× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,520.0 | 6,520.0 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 580.0 | 1.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 880.0 | 760.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,623.9 | 2,261.5 | 1.16× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,810.0 | 20,365.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,500.0 | 1.17× faster |
| sin | 1,024 elements | 4,186.7 | 3,564.1 | 1.17× faster |
| integer greater equal | 1,024 elements, int64 | 770.1 | 654.6 | 1.18× faster |
| logical and | 1,024 elements | 1,675.8 | 1,417.6 | 1.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,800.0 | 1.18× faster |
| Output reuse: sign | 512 × 3, float64 | 1,490.0 | 1,250.0 | 1.19× faster |
| Output reuse: signbit | 512 × 3, float64 | 620.0 | 520.0 | 1.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,290.0 | 5,275.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,600.0 | 1.19× faster |
| minimum | 1,024 elements | 832.3 | 695.7 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tobytes | 1,024 elements | 296.9 | 246.9 | 1.20× faster |
| integer less | 1,024 elements, int64 | 906.2 | 752.4 | 1.20× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,520.0 | 1,260.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 241.5 | 199.0 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,265.0 | 10,890.0 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,200.0 | 17,400.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,900.0 | 7,300.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 215.5 | 176.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,340.0 | 10,920.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 895.1 | 730.8 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 4,000.0 | 1.22× faster |
| floor divide | 1,024 elements | 14,997.0 | 12,193.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| Output reuse: trunc | 512 × 3, float64 | 820.0 | 660.0 | 1.24× faster |
| Array method: transpose | 3 elements | 239.5 | 192.5 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,850.0 | 16,750.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| integer floor divide | 1,024 elements, int64 | 7,935.4 | 6,341.5 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,300.0 | 1.26× faster |
| operator.floordiv | 1,024 elements | 8,080.0 | 6,429.9 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 8,100.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,800.0 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,469.5 | 46,276.5 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 3,600.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,600.0 | 6,800.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,700.0 | 17,100.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,300.0 | 1.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 812.7 | 633.6 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,740.0 | 4,460.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,050.0 | 4,700.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 2,950.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| integer operator.equal | 1,024 elements, int64 | 811.6 | 627.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,700.0 | 17,500.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,350.0 | 17,200.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,050.0 | 16,950.0 | 1.30× faster |
| sqrt | 1,024 elements | 1,125.8 | 865.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,750.0 | 16,700.0 | 1.30× faster |
| Output reuse: rint | 512 × 3, float64 | 770.0 | 590.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,050.0 | 7,700.0 | 1.31× faster |
| isinf | 1,024 elements | 701.5 | 537.0 | 1.31× faster |
| fmin.different | 1,024 elements | 780.5 | 596.5 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 7,100.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,800.0 | 18,900.0 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,650.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,700.0 | 1.32× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 430.0 | 1.33× faster |
| integer operator.greater | 1,024 elements, int64 | 852.3 | 639.8 | 1.33× faster |
| integer operator.greater equal | 1,024 elements, int64 | 853.6 | 640.5 | 1.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| fmax | 1,024 elements | 830.5 | 621.0 | 1.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,150.0 | 3,080.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,500.0 | 7,050.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.0 | 130.5 | 1.35× faster |
| fmin | 1,024 elements | 876.5 | 648.0 | 1.35× faster |
| integer operator.less | 1,024 elements, int64 | 862.7 | 635.8 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,200.0 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 420.0 | 1.36× faster |
| integer greater | 1,024 elements, int64 | 852.5 | 627.6 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,550.0 | 8,500.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,660.0 | 1,220.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,180.9 | 2,336.1 | 1.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 916.8 | 672.7 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 10,700.0 | 1.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,200.0 | 14,800.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 7,300.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,600.0 | 7,000.0 | 1.37× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,520.0 | 1,100.0 | 1.38× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 390.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 4,400.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 10,500.0 | 1.39× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,590.0 | 1,860.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 11,550.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,450.0 | 12,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 10,700.0 | 1.40× faster |
| count nonzero | 1,024 elements | 1,001.0 | 714.0 | 1.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,730.0 | 18,330.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,650.0 | 2,600.0 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 910.0 | 1.41× faster |
| maximum | 1,024 elements | 898.3 | 638.0 | 1.41× faster |
| random.uniform | 1,024 elements | 9,529.0 | 6,766.5 | 1.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,135.0 | 4,350.0 | 1.41× faster |
| float64 | scalar 1,024 | 128.0 | 90.5 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,100.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,900.0 | 11,900.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 850.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 210.4 | 147.7 | 1.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,540.0 | 1,080.0 | 1.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,170.0 | 820.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,750.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| copysign | 1,024 elements | 2,784.0 | 1,946.0 | 1.43× faster |
| float64 | scalar 3 | 129.0 | 90.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,205.0 | 840.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 11,200.0 | 1.44× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 375.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,400.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 4,300.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 4,300.0 | 1.44× faster |
| Output reuse: square | 512 × 3, float64 | 780.0 | 540.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,800.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,900.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,900.0 | 1.45× faster |
| iterable | 1,024 elements | 134.0 | 92.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 3,450.0 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,870.0 | 1,980.0 | 1.45× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,440.0 | 3,060.0 | 1.45× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,510.0 | 1,040.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,300.0 | 11,900.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,800.0 | 13,600.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 692.4 | 475.5 | 1.46× faster |
| iterable | 3 elements | 134.0 | 92.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 3,700.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 12,600.0 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,600.0 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 10,400.0 | 1.47× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 4,250.0 | 1.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,900.0 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,600.0 | 1.50× faster |
| Output reuse: round | 512 × 3, float64 | 1,570.0 | 1,040.0 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 740.0 | 490.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 4,300.0 | 1.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,555.0 | 18,890.0 | 1.51× faster |
| random.randint | 1,024 elements | 11,766.0 | 7,777.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,700.0 | 13,000.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| sqrt out | 512 elements | 790.0 | 520.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,800.0 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 793.0 | 519.0 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 8,350.0 | 5,460.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| trunc | 1,024 elements | 733.5 | 479.5 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.0 | 705.0 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,640.0 | 1,070.0 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,220.0 | 4,710.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| logical or | 1,024 elements | 1,597.6 | 1,041.1 | 1.53× faster |
| random.seed | seed value | 1,460.0 | 950.5 | 1.54× faster |
| pow | 3 elements | 471.8 | 307.1 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,330.0 | 4,120.0 | 1.54× faster |
| right shift | 1,024 elements | 1,887.3 | 1,226.0 | 1.54× faster |
| power | 3 elements | 471.5 | 306.1 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 13,100.0 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 3,500.0 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| isnan | 1,024 elements | 628.0 | 405.5 | 1.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 10,450.0 | 1.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,620.0 | 1,690.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,800.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 4,700.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.0 | 470.0 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,610.0 | 1,680.0 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,400.0 | 1.56× faster |
| around.decimals | 1,024 elements | 3,898.5 | 2,491.5 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 3,700.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,200.0 | 13,500.0 | 1.57× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 740.0 | 470.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,370.0 | 870.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 3,800.0 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,950.0 | 2,500.0 | 1.58× faster |
| round.decimals | 1,024 elements | 3,903.5 | 2,469.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,400.0 | 1.59× faster |
| fromiter | 1,024 elements | 18,141.0 | 11,422.0 | 1.59× faster |
| Array method: reshape | 3 elements | 206.5 | 129.9 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 12,500.0 | 1.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,850.0 | 11,200.0 | 1.59× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 640.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 2,600.0 | 1.60× faster |
| arange | 1,024 elements | 747.0 | 468.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 820.2 | 512.8 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,500.0 | 1.60× faster |
| integer operator.negative | 1,024 elements, int64 | 736.8 | 460.5 | 1.60× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 1,802.0 | 1,122.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 3,600.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 3,600.0 | 1.61× faster |
| frombuffer.writable | 3 elements | 254.0 | 157.5 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,550.0 | 1.61× faster |
| logical xor | 1,024 elements | 2,286.8 | 1,417.5 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 470.0 | 1.62× faster |
| atleast 1d | 3 elements | 263.0 | 162.5 | 1.62× faster |
| atleast 1d | 1,024 elements | 263.0 | 162.5 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,100.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,255.0 | 1,390.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 11,200.0 | 1.62× faster |
| linalg.norm | 1,024 elements | 1,439.9 | 885.1 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,500.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,700.0 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 460.0 | 1.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 11,400.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 900.0 | 1.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 4,100.0 | 1.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,400.0 | 14,300.0 | 1.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,200.0 | 1.64× faster |
| Array method: ravel | 3 elements | 151.4 | 92.4 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,800.0 | 15,700.0 | 1.64× faster |
| rint | 1,024 elements | 757.0 | 459.5 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,700.0 | 1.65× faster |
| add | 3 elements | 450.7 | 273.3 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,950.0 | 13,300.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,100.0 | 15,200.0 | 1.65× faster |
| unique | 1,024 elements | 13,067.0 | 7,897.3 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| subtract | 3 elements | 414.3 | 250.0 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 2,800.0 | 1.66× faster |
| Arguments: take clip | 8 × 3, float64 | 1,080.0 | 650.0 | 1.66× faster |
| Output reuse: take | 8 × 3, float64 | 1,680.0 | 1,010.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,800.0 | 13,100.0 | 1.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,880.0 | 2,330.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,500.0 | 12,900.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,200.0 | 12,700.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,650.0 | 15,350.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,900.0 | 14,900.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 11,900.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,400.0 | 11,000.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 13,200.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 253.0 | 151.0 | 1.68× faster |
| flip | 1,024 elements | 487.0 | 290.5 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,350.0 | 18,100.0 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 12,100.0 | 1.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,350.0 | 16,300.0 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.0 | 15,600.0 | 1.68× faster |
| mod | 3 elements | 505.8 | 301.1 | 1.68× faster |
| flip | 3 elements | 487.5 | 290.0 | 1.68× faster |
| signbit | 1,024 elements | 649.5 | 386.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 3,500.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,950.0 | 14,800.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,950.0 | 14,800.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,150.0 | 15,500.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 10,900.0 | 1.69× faster |
| true divide | 3 elements | 417.8 | 247.2 | 1.69× faster |
| ceil | 1,024 elements | 720.4 | 425.9 | 1.69× faster |
| remainder | 3 elements | 462.2 | 272.9 | 1.69× faster |
| multiply | 3 elements | 442.6 | 261.2 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,950.0 | 15,300.0 | 1.70× faster |
| diagonal | 1 × 3 | 671.0 | 395.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 3,700.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| bitwise or | 1,024 elements | 1,238.3 | 724.2 | 1.71× faster |
| operator.right shift | 1,024 elements | 2,134.6 | 1,248.1 | 1.71× faster |
| frombuffer | 1,024 elements | 269.0 | 157.0 | 1.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,115.0 | 15,200.0 | 1.72× faster |
| negative | 1,024 elements | 679.4 | 395.2 | 1.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Array method: min | 1,024 elements | 909.7 | 526.2 | 1.73× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,090.0 | 630.0 | 1.73× faster |
| frombuffer | 3 elements | 266.0 | 153.5 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,200.1 | 690.1 | 1.74× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| nvarray | 3 elements | 203.9 | 117.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 4,300.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,650.0 | 12,400.0 | 1.75× faster |
| concatenate | 3 elements | 685.0 | 392.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,014.5 | 2,295.6 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,020.0 | 14,860.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 460.0 | 260.0 | 1.77× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 13,900.0 | 1.77× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,580.0 | 2,020.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 1,092.2 | 616.1 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,750.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 410.0 | 230.0 | 1.78× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| subtract | 1,024 elements | 812.0 | 455.1 | 1.78× faster |
| var | 1,024 elements | 11,214.0 | 6,284.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| multiply | 1,024 elements | 827.2 | 462.5 | 1.79× faster |
| diagonal | 32 × 32 | 706.5 | 395.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,720.0 | 960.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,801.3 | 3,784.9 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 3,545.5 | 1,971.7 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,559.0 | 1,419.6 | 1.80× faster |
| Array method: ravel | 1,024 elements | 151.3 | 83.9 | 1.80× faster |
| squeeze | 1 × 3 | 380.0 | 210.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,850.0 | 4,900.0 | 1.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,030.0 | 14,940.0 | 1.81× faster |
| trunc | 3 elements | 391.0 | 216.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| integer abs | 1,024 elements, int64 | 1,054.2 | 578.1 | 1.82× faster |
| empty | 3 elements | 191.2 | 104.8 | 1.82× faster |
| zeros | 1,024 elements | 320.2 | 175.5 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 570.0 | 1.82× faster |
| interp.periodic | 1,024 elements | 48,551.0 | 26,596.5 | 1.83× faster |
| sin out | 8 elements | 420.0 | 230.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,850.0 | 3,200.0 | 1.83× faster |
| fromiter | 3 elements | 639.0 | 349.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| sign | 1,024 elements | 1,538.1 | 838.6 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| absolute | 1,024 elements | 708.1 | 383.1 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,300.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,800.0 | 16,100.0 | 1.85× faster |
| fmin | 3 elements | 485.0 | 262.0 | 1.85× faster |
| Array method: max | 1,024 elements | 933.2 | 504.1 | 1.85× faster |
| var | 3 elements | 9,098.0 | 4,911.0 | 1.85× faster |
| Output reuse: stack | 512 × 3, float64 | 7,365.0 | 3,970.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,100.0 | 1.86× faster |
| empty like | 3 elements | 340.0 | 183.0 | 1.86× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,195.7 | 643.4 | 1.86× faster |
| Output reuse: invert | 512 × 3, int64 | 1,190.0 | 640.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,700.0 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,975.0 | 6,930.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| divide | 3 elements | 408.0 | 217.6 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,628.1 | 1,401.3 | 1.88× faster |
| size | 1,024 elements | 261.5 | 139.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,100.0 | 5,900.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| abs | 1,024 elements | 753.9 | 400.4 | 1.88× faster |
| copysign | 3 elements | 448.5 | 238.0 | 1.88× faster |
| size | 3 elements | 260.5 | 138.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,700.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,895.0 | 6,810.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| ndim | 1,024 elements | 219.5 | 115.5 | 1.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,490.0 | 1,310.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,050.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| fmax | 3 elements | 461.0 | 242.0 | 1.90× faster |
| ndim | 3 elements | 221.0 | 116.0 | 1.91× faster |
| square | 3 elements | 402.0 | 211.0 | 1.91× faster |
| floor divide | 3 elements | 495.8 | 260.1 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,450.0 | 760.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,350.0 | 1.91× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| floor | 1,024 elements | 916.0 | 478.1 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 250.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 3,800.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,100.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 471.2 | 245.1 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 2,000.0 | 1.93× faster |
| isscalar | 1,024 elements | 628.0 | 326.0 | 1.93× faster |
| mod | 1,024 elements | 15,717.0 | 8,156.0 | 1.93× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,760.0 | 14,400.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,100.0 | 4,200.0 | 1.93× faster |
| isscalar | 3 elements | 629.0 | 326.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 3,100.0 | 1.94× faster |
| array | 3 elements | 373.7 | 192.9 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,200.0 | 1.94× faster |
| normalize | 1,024 elements | 3,892.7 | 2,005.5 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 2,137.1 | 1,100.6 | 1.94× faster |
| Output reuse: add | 512 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 12,600.0 | 1.94× faster |
| fabs | 3 elements | 423.0 | 217.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 210.0 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 1,080.6 | 553.4 | 1.95× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,650.0 | 11,570.0 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 2,724.4 | 1,391.6 | 1.96× faster |
| left shift | 1,024 elements | 1,575.1 | 801.0 | 1.97× faster |
| zeros | 3 elements | 193.6 | 98.4 | 1.97× faster |
| nvarray | 1,024 elements | 347.9 | 176.8 | 1.97× faster |
| bitwise and | 1,024 elements | 1,319.8 | 670.5 | 1.97× faster |
| integer power | 1,024 elements, int64 | 2,167.1 | 1,097.8 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,300.0 | 4,200.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 475.8 | 240.7 | 1.98× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 2,400.0 | 1.98× faster |
| arcsinh | 3 elements | 442.5 | 223.5 | 1.98× faster |
| remainder | 1,024 elements | 14,653.0 | 7,400.4 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,390.0 | 700.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 350.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,400.0 | 700.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 505.2 | 251.7 | 2.01× faster |
| Output reuse: left shift | 8 × 3, int64 | 765.0 | 380.0 | 2.01× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,010.0 | 500.0 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 910.0 | 450.0 | 2.02× faster |
| integer remainder | 1,024 elements, int64 | 7,956.3 | 3,926.3 | 2.03× faster |
| atleast 2d | 3 elements | 484.5 | 239.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,500.0 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,200.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,900.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,800.0 | 2.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,430.0 | 700.0 | 2.04× faster |
| bitwise xor | 1,024 elements | 1,096.0 | 536.5 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| empty | 1,024 elements | 238.2 | 116.5 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| exp | 3 elements | 421.0 | 205.5 | 2.05× faster |
| integer mod | 1,024 elements, int64 | 7,944.1 | 3,876.8 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,845.0 | 2,360.0 | 2.05× faster |
| fmin.different | 3 elements | 413.0 | 201.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,365.0 | 1,150.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 427.9 | 207.5 | 2.06× faster |
| concatenate | 1,024 elements | 1,209.5 | 586.5 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 492.0 | 238.5 | 2.06× faster |
| add | 1,024 elements | 900.7 | 436.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,250.0 | 8,350.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 2,240.2 | 1,083.8 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,968.4 | 3,854.0 | 2.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| log10 | 3 elements | 416.0 | 200.5 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 415.0 | 200.0 | 2.08× faster |
| degrees | 3 elements | 410.4 | 197.6 | 2.08× faster |
| integer less | 3 elements, int64 | 458.3 | 220.5 | 2.08× faster |
| 2D vector addition | pre-existing rows | 475.0 | 228.4 | 2.08× faster |
| log2 | 3 elements | 416.5 | 200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Array method: flatten | 3 elements | 294.3 | 141.0 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 12,400.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,100.0 | 10,100.0 | 2.09× faster |
| sinh | 3 elements | 422.0 | 202.0 | 2.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,400.0 | 670.0 | 2.09× faster |
| arcsin | 3 elements | 421.5 | 201.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,950.0 | 3,800.0 | 2.09× faster |
| rad2deg | 3 elements | 379.0 | 180.6 | 2.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| bincount | 3 elements | 413.0 | 196.5 | 2.10× faster |
| sqrt out | 8 elements | 410.0 | 195.0 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 458.0 | 217.7 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,700.0 | 8,400.0 | 2.11× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 280.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 370.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 360.0 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 5,737.9 | 2,717.4 | 2.11× faster |
| arctan | 3 elements | 387.5 | 183.0 | 2.12× faster |
| expm1 | 3 elements | 410.5 | 193.5 | 2.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,570.0 | 740.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,960.0 | 1,390.0 | 2.13× faster |
| operator.left shift | 1,024 elements | 1,707.6 | 800.8 | 2.13× faster |
| rint | 3 elements | 398.5 | 186.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,150.0 | 3,800.0 | 2.14× faster |
| log1p | 3 elements | 402.5 | 187.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D vector component-wise multiplication | pre-existing rows | 515.4 | 239.6 | 2.15× faster |
| logical xor | 3 elements | 486.5 | 226.1 | 2.15× faster |
| radians | 3 elements | 379.8 | 176.4 | 2.15× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| bitwise invert | 1,024 elements | 1,006.5 | 467.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,450.0 | 1,600.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,200.0 | 3,800.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,500.0 | 2.16× faster |
| logical and | 3 elements | 451.9 | 208.9 | 2.16× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,800.0 | 8,200.0 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 640.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| log | 3 elements | 409.5 | 188.5 | 2.17× faster |
| Array method: copy | 3 elements | 285.9 | 131.6 | 2.17× faster |
| invert | 1,024 elements | 1,103.5 | 507.1 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| dot | 1,024 elements | 826.4 | 378.4 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| square | 1,024 elements | 746.5 | 341.0 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,325.0 | 2,430.0 | 2.19× faster |
| matmul | 1,024 elements | 1,111.2 | 506.7 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 437.5 | 199.2 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| bitwise not | 1,024 elements | 1,021.3 | 463.9 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,000.0 | 13,600.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 452.3 | 204.7 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| array split | 1,024 elements | 6,783.5 | 3,068.5 | 2.21× faster |
| arctan2 | 3 elements | 440.1 | 199.0 | 2.21× faster |
| not equal | 3 elements | 401.0 | 181.0 | 2.22× faster |
| integer not equal | 3 elements, int64 | 456.8 | 206.1 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,150.0 | 13,600.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,750.0 | 12,950.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| empty like | 1,024 elements | 391.5 | 176.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,450.0 | 2,000.0 | 2.23× faster |
| deg2rad | 3 elements | 413.3 | 185.0 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,800.0 | 11,100.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,158.4 | 517.9 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,300.0 | 11,300.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 3,300.0 | 2.24× faster |
| integer equal | 3 elements, int64 | 449.1 | 199.8 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 3D vector component-wise multiplication | pre-existing rows | 550.7 | 244.4 | 2.25× faster |
| column stack | 1,024 elements | 3,156.0 | 1,399.5 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,990.0 | 2,655.0 | 2.26× faster |
| isinf | 3 elements | 409.5 | 181.5 | 2.26× faster |
| prod | 1,024 elements | 2,386.5 | 1,057.5 | 2.26× faster |
| Array method: astype | 1,024 elements | 1,034.1 | 457.9 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,200.0 | 11,600.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,850.0 | 11,000.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer greater | 3 elements, int64 | 456.5 | 200.8 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,910.0 | 840.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 1,330.0 | 2.28× faster |
| bitwise xor | 3 elements | 446.2 | 195.8 | 2.28× faster |
| integer greater equal | 3 elements, int64 | 416.7 | 182.7 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| logical or | 3 elements | 473.9 | 207.3 | 2.29× faster |
| Output reuse: cos | 8 × 3, float64 | 595.0 | 260.0 | 2.29× faster |
| in-place mod | 1,024 elements | 10,300.0 | 4,500.0 | 2.29× faster |
| isfinite | 3 elements | 410.0 | 179.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| integer power | 3 elements, int64 | 421.2 | 183.7 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| right shift | 3 elements | 413.3 | 180.1 | 2.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,400.0 | 13,230.0 | 2.30× faster |
| bitwise and | 3 elements | 508.8 | 221.2 | 2.30× faster |
| greater | 3 elements | 446.8 | 194.2 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 1,144.9 | 495.9 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,065.0 | 460.0 | 2.32× faster |
| argmax | 1,024 elements | 1,254.5 | 541.5 | 2.32× faster |
| cumprod | 1,024 elements | 5,036.0 | 2,170.5 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| operator.xor | 1,024 elements | 1,297.7 | 558.7 | 2.32× faster |
| integer mod | 3 elements, int64 | 430.0 | 185.1 | 2.32× faster |
| operator.floordiv | 3 elements | 449.3 | 192.9 | 2.33× faster |
| left shift | 3 elements | 417.1 | 179.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 417.0 | 178.9 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,660.0 | 710.0 | 2.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,148.2 | 490.4 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,300.0 | 11,200.0 | 2.35× faster |
| integer remainder | 3 elements, int64 | 435.4 | 185.3 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 700.0 | 2.36× faster |
| bitwise or | 3 elements | 463.9 | 196.6 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| less equal | 3 elements | 438.1 | 185.0 | 2.37× faster |
| integer add | 3 elements, int64 | 410.2 | 173.1 | 2.37× faster |
| integer multiply | 3 elements, int64 | 415.8 | 175.4 | 2.37× faster |
| greater equal | 3 elements | 438.9 | 185.0 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 400.0 | 2.38× faster |
| array equal | 1,024 elements | 2,262.5 | 952.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| floor | 3 elements | 398.4 | 167.2 | 2.38× faster |
| around.decimals | 3 elements | 2,425.0 | 1,017.5 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| isnan | 3 elements | 390.0 | 163.5 | 2.39× faster |
| integer less equal | 3 elements, int64 | 527.2 | 220.9 | 2.39× faster |
| operator.matmul | 1,024 elements | 958.5 | 401.5 | 2.39× faster |
| equal | 3 elements | 448.4 | 187.8 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| count nonzero | 3 elements | 301.5 | 126.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,750.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| signbit | 3 elements | 409.5 | 170.5 | 2.40× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,680.0 | 1,530.0 | 2.41× faster |
| less | 3 elements | 448.6 | 186.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,150.0 | 4,600.0 | 2.42× faster |
| maximum | 3 elements | 469.6 | 193.4 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| split | 1,024 elements | 7,736.5 | 3,180.5 | 2.43× faster |
| squared distance | 1,024 elements | 1,905.3 | 782.8 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 800.0 | 2.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,400.0 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 388.5 | 158.0 | 2.46× faster |
| minimum | 3 elements | 453.9 | 184.5 | 2.46× faster |
| round.decimals | 3 elements | 2,536.5 | 1,028.0 | 2.47× faster |
| integer subtract | 3 elements, int64 | 420.5 | 170.3 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,800.0 | 2.47× faster |
| indices | 32 × 32 | 3,803.0 | 1,537.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 2,600.0 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| operator.divmod | 3 elements | 1,147.3 | 458.5 | 2.50× faster |
| Output reuse: amax | 512 × 3, float64 | 15,530.0 | 6,200.0 | 2.50× faster |
| copy | 3 elements | 545.5 | 217.5 | 2.51× faster |
| nanmin | 1,024 elements, finite/NaN | 3,082.5 | 1,228.0 | 2.51× faster |
| array split | 3 elements | 6,056.5 | 2,411.0 | 2.51× faster |
| arange | 3 elements | 488.9 | 194.2 | 2.52× faster |
| Output reuse: amin | 512 × 3, float64 | 15,370.0 | 6,105.0 | 2.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 270.0 | 2.52× faster |
| hypot | 3 elements | 433.0 | 171.9 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| Array method: astype | 3 elements | 397.5 | 157.4 | 2.53× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 380.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,059.1 | 419.1 | 2.53× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,450.0 | 1,760.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,540.0 | 1,390.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 2,100.0 | 2.55× faster |
| nanmax | 1,024 elements, finite/NaN | 3,144.0 | 1,233.5 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 2,850.0 | 2.56× faster |
| tan | 3 elements | 399.0 | 155.7 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,950.0 | 2.56× faster |
| squared length | 1,024 elements | 913.1 | 355.4 | 2.57× faster |
| ceil | 3 elements | 408.0 | 158.7 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 700.0 | 2.57× faster |
| inner | 1,024 elements | 1,056.0 | 410.5 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 6,430.0 | 2,490.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,900.0 | 4,600.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,450.0 | 2,100.0 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| result type | 1,024 elements | 217.0 | 83.2 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.0 | 2.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| transpose | 16 × 64 | 402.0 | 153.5 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| transpose | 1 × 3 | 400.0 | 152.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,750.0 | 5,200.0 | 2.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| split | 3 elements | 6,765.0 | 2,552.0 | 2.65× faster |
| Array method: copy | 1,024 elements | 529.4 | 199.7 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 260.0 | 2.65× faster |
| arccos | 3 elements | 394.3 | 148.4 | 2.66× faster |
| shape | 1,024 elements | 245.0 | 92.0 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| result type | 3 elements | 222.2 | 83.2 | 2.67× faster |
| nonzero | 1,024 elements | 4,398.5 | 1,646.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| invert | 3 elements | 411.3 | 153.5 | 2.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 380.0 | 2.68× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 1,120.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,100.0 | 2.69× faster |
| nonzero | 3 elements | 570.0 | 211.5 | 2.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,650.0 | 19,900.0 | 2.70× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,050.0 | 20,000.0 | 2.70× faster |
| shape | 3 elements | 245.0 | 90.5 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| array equiv | 1,024 elements | 2,847.5 | 1,047.0 | 2.72× faster |
| Arguments: searchsorted right | 512 elements | 1,170.0 | 430.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,300.0 | 4,150.0 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| integer positive | 3 elements, int64 | 368.7 | 135.1 | 2.73× faster |
| Array method: flatten | 1,024 elements | 556.0 | 203.6 | 2.73× faster |
| integer negative | 3 elements, int64 | 390.9 | 143.1 | 2.73× faster |
| interp.unordered | 1,024 elements | 37,587.5 | 13,754.0 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 470.1 | 171.4 | 2.74× faster |
| bitwise not | 3 elements | 383.8 | 139.7 | 2.75× faster |
| bitwise invert | 3 elements | 382.5 | 139.2 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| positive | 3 elements | 383.7 | 138.9 | 2.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 472.5 | 171.0 | 2.76× faster |
| Arguments: interp period | 512 elements | 21,975.0 | 7,945.0 | 2.77× faster |
| flatnonzero | 1,024 elements | 4,837.5 | 1,744.5 | 2.77× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,607.0 | 11,754.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| sin | 3 elements | 390.7 | 140.6 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,400.0 | 4,100.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,300.0 | 2.78× faster |
| integer operator.power | 3 elements, int64 | 452.6 | 162.4 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 2,400.0 | 2.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| operator.right shift | 3 elements | 475.3 | 170.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 500.0 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,371.7 | 489.2 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| cos | 3 elements | 393.2 | 139.9 | 2.81× faster |
| operator.left shift | 3 elements | 474.5 | 168.7 | 2.81× faster |
| unravel index | 3 elements | 882.0 | 313.5 | 2.81× faster |
| integer maximum | 3 elements, int64 | 419.5 | 149.1 | 2.81× faster |
| logical not | 3 elements | 401.1 | 142.4 | 2.82× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,875.0 | 1,020.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 960.0 | 340.0 | 2.82× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,250.0 | 5,400.0 | 2.82× faster |
| operator.xor | 3 elements | 483.4 | 170.9 | 2.83× faster |
| linspace: dtype=float64 | 512 samples | 6,085.0 | 2,150.0 | 2.83× faster |
| integer minimum | 3 elements, int64 | 423.7 | 149.7 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 472.2 | 166.8 | 2.83× faster |
| Array protocol: iter | 1,024 int64 elements | 32,413.0 | 11,442.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 463.9 | 163.6 | 2.84× faster |
| amax | 1,024 elements | 1,566.1 | 551.6 | 2.84× faster |
| integer absolute | 3 elements, int64 | 382.6 | 134.4 | 2.85× faster |
| Output reuse: clip | 8 × 3, float64 | 2,050.0 | 720.0 | 2.85× faster |
| integer abs | 3 elements, int64 | 382.5 | 134.2 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 460.2 | 161.4 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 487.2 | 170.5 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,830.0 | 1,340.0 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 468.0 | 163.5 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 468.6 | 163.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,610.0 | 560.0 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 467.9 | 162.7 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| abs | 3 elements | 394.1 | 136.2 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 471.5 | 162.8 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 408.3 | 139.5 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,200.0 | 2,800.0 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 472.7 | 161.4 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| reshape | 1,024 elements | 778.0 | 263.5 | 2.95× faster |
| where | 1,024 elements | 2,193.3 | 742.3 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 240.0 | 2.96× faster |
| sqrt | 3 elements | 379.0 | 128.1 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 454.3 | 153.2 | 2.97× faster |
| array equiv | 3 elements | 1,813.5 | 609.5 | 2.98× faster |
| sign | 3 elements | 411.9 | 138.4 | 2.98× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,400.0 | 1,140.0 | 2.98× faster |
| integer operator.subtract | 3 elements, int64 | 464.7 | 155.1 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 760.0 | 3.01× faster |
| unique: return counts | 512 elements | 12,860.0 | 4,260.0 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 404.9 | 133.8 | 3.03× faster |
| argmin | 1,024 elements | 1,307.5 | 431.0 | 3.03× faster |
| negative | 3 elements | 390.1 | 128.5 | 3.04× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,220.0 | 730.0 | 3.04× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,650.0 | 3,800.0 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,600.0 | 1,500.0 | 3.07× faster |
| isclose | 1,024 elements | 18,555.0 | 6,040.5 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,000.0 | 5,800.0 | 3.10× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| integer add | 1,024 elements, int64 | 1,121.8 | 360.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| Array method: prod | 3 elements | 686.0 | 219.5 | 3.13× faster |
| linspace: retstep=True | 512 samples | 5,635.0 | 1,800.0 | 3.13× faster |
| absolute | 3 elements | 408.3 | 130.3 | 3.13× faster |
| sort | 3 elements, non-monotonic | 923.5 | 294.5 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 1,600.0 | 3.16× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,000.0 | 5,700.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| isneginf | 1,024 elements | 2,637.0 | 832.5 | 3.17× faster |
| linspace: dtype=int64 | 512 samples | 7,730.0 | 2,440.0 | 3.17× faster |
| array equal | 3 elements | 1,447.0 | 454.5 | 3.18× faster |
| linspace: dtype=bool | 512 samples | 7,230.0 | 2,270.0 | 3.19× faster |
| integer subtract | 1,024 elements, int64 | 1,127.7 | 353.7 | 3.19× faster |
| Array method: all | 1,024 elements | 2,535.3 | 794.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,850.0 | 3.19× faster |
| take | 1,024 elements | 4,307.0 | 1,348.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 541.5 | 169.0 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 6,890.0 | 2,150.0 | 3.20× faster |
| Output reuse: stack | 8 × 3, float64 | 2,550.0 | 795.0 | 3.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 670.0 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 3D vector absolute value | pre-existing rows | 410.9 | 127.9 | 3.21× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,350.0 | 5,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 4,100.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| integer operator.invert | 3 elements, int64 | 443.8 | 137.5 | 3.23× faster |
| bool | scalar 3 | 276.0 | 85.5 | 3.23× faster |
| Array method: min | 3 elements | 676.6 | 209.1 | 3.24× faster |
| reshape | 3 elements | 801.0 | 247.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,800.0 | 3.24× faster |
| Array method: max | 3 elements | 690.8 | 213.0 | 3.24× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,200.0 | 370.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,350.0 | 3,800.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| diag | 3 elements | 1,139.0 | 350.0 | 3.25× faster |
| linspace: endpoint=False | 512 samples | 4,920.0 | 1,510.0 | 3.26× faster |
| bool | scalar 1,024 | 274.5 | 84.0 | 3.27× faster |
| distance | 1,024 elements | 2,680.9 | 819.4 | 3.27× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,980.0 | 910.0 | 3.27× faster |
| Arguments: index range | 512 × 3, float64 | 28,770.0 | 8,785.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| copy | 1,024 elements | 949.0 | 289.0 | 3.28× faster |
| frombuffer.offset | 3 elements | 543.0 | 165.0 | 3.29× faster |
| fliplr | 3 elements | 423.0 | 128.5 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,550.0 | 3,500.0 | 3.30× faster |
| column stack | 3 elements | 2,022.0 | 612.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| integer operator.negative | 3 elements, int64 | 416.2 | 125.4 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,800.0 | 4,150.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| vstack | 1,024 elements | 2,806.5 | 839.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 1,340.5 | 399.5 | 3.36× faster |
| fliplr | 1,024 elements | 430.0 | 128.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,750.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,950.0 | 3,850.0 | 3.36× faster |
| Array method: any | 3 elements | 1,315.5 | 389.5 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,340.0 | 690.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,600.0 | 3,400.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 9,900.0 | 2,900.0 | 3.41× faster |
| broadcast arrays | 3 elements | 1,347.0 | 394.5 | 3.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,470.0 | 1,890.0 | 3.42× faster |
| moveaxis | 16 × 64 | 2,333.0 | 681.0 | 3.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,200.0 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 452.3 | 131.9 | 3.43× faster |
| amin | 1,024 elements | 1,608.1 | 467.9 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,700.0 | 3,400.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,700.0 | 3,400.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 580.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 550.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,550.0 | 4,200.0 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,650.0 | 3,650.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,850.0 | 3,700.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 4,200.0 | 3.48× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 389.5 | 112.0 | 3.48× faster |
| random.rand | 3 elements | 687.5 | 197.5 | 3.48× faster |
| Array method: sum | 1,024 elements | 931.2 | 267.5 | 3.48× faster |
| Arguments: searchsorted right | 8 elements | 1,010.0 | 290.0 | 3.48× faster |
| eye | 32 × 32 | 1,486.0 | 426.5 | 3.48× faster |
| diag | 32 elements | 1,470.5 | 422.0 | 3.48× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 510.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,500.0 | 3.51× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,320.0 | 660.0 | 3.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,455.0 | 4,390.0 | 3.52× faster |
| moveaxis | 1 × 3 | 2,389.5 | 678.5 | 3.52× faster |
| integer operator.add | 1,024 elements, int64 | 1,200.2 | 340.6 | 3.52× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,189.1 | 337.4 | 3.52× faster |
| ptp | 1,024 elements | 2,811.5 | 796.5 | 3.53× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,065.0 | 2,850.0 | 3.53× faster |
| 2D vector unary plus | pre-existing rows | 447.0 | 126.5 | 3.53× faster |
| ix  | 1,024 elements | 1,979.3 | 560.1 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,500.0 | 4,100.0 | 3.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,620.0 | 740.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 921.9 | 259.9 | 3.55× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| 3D vector unary plus | pre-existing rows | 444.4 | 124.9 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 2,200.0 | 3.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,550.0 | 710.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| diff | 3 elements | 2,061.5 | 570.5 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 963.3 | 266.5 | 3.61× faster |
| vstack | 3 elements | 2,138.5 | 591.5 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| 2D vector negation | pre-existing rows | 440.1 | 121.3 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,750.0 | 4,600.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,850.0 | 3,800.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 957.7 | 262.6 | 3.65× faster |
| around | 1,024 elements | 1,618.5 | 442.0 | 3.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,480.0 | 950.0 | 3.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,445.0 | 940.0 | 3.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 83,280.0 | 22,675.0 | 3.67× faster |
| clip | 1,024 elements | 2,675.5 | 728.4 | 3.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.0 | 1,230.0 | 3.67× faster |
| unique: return index | 512 elements | 15,620.0 | 4,250.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 965.4 | 262.4 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 3,750.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| int64 | scalar 1,024 | 312.0 | 84.5 | 3.69× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,635.0 | 710.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| intp | scalar 1,024 | 312.0 | 84.0 | 3.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,485.0 | 1,745.0 | 3.72× faster |
| allclose | 1,024 elements | 20,947.5 | 5,623.5 | 3.72× faster |
| cross | 1,024 × 3 | 25,382.5 | 6,810.5 | 3.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 440.0 | 3.73× faster |
| outer | 1,024 elements | 16,442.5 | 4,404.0 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,580.0 | 690.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 985.2 | 263.4 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 1,350.0 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,910.0 | 3,450.0 | 3.74× faster |
| 3D vector addition | indexed row, tuple as right operand | 999.2 | 266.9 | 3.74× faster |
| stack | 1,024 elements | 3,091.9 | 825.2 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,009.2 | 269.0 | 3.75× faster |
| cumsum | 1,024 elements | 3,854.5 | 1,027.0 | 3.75× faster |
| isposinf | 1,024 elements | 3,132.0 | 834.0 | 3.76× faster |
| divmod | 3 elements | 1,157.2 | 308.0 | 3.76× faster |
| int64 | scalar 3 | 312.5 | 83.0 | 3.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| intp | scalar 3 | 316.5 | 83.5 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,050.0 | 3,700.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: take clip | 512 × 3, float64 | 6,615.0 | 1,740.0 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 603.9 | 158.8 | 3.80× faster |
| ix  | 3 elements | 2,211.2 | 581.1 | 3.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,420.0 | 1,160.0 | 3.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| flatnonzero | 3 elements | 1,125.0 | 294.5 | 3.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,110.0 | 2,120.0 | 3.83× faster |
| round | 1,024 elements | 1,589.0 | 413.2 | 3.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 650.0 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,034.0 | 268.6 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,015.4 | 263.4 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,350.0 | 1,900.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,670.0 | 430.0 | 3.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,720.0 | 1,730.0 | 3.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| eye | 2 × 2 | 1,287.5 | 331.0 | 3.89× faster |
| trace | 32 × 32 | 1,237.5 | 317.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,054.6 | 270.0 | 3.91× faster |
| rollaxis | 1 × 3 | 711.5 | 182.0 | 3.91× faster |
| positive | 1,024 elements | 814.7 | 208.2 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 996.4 | 254.6 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,011.1 | 258.3 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 23,500.0 | 6,000.0 | 3.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 23,900.0 | 6,100.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 3,000.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,650.0 | 3.94× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,700.0 | 5,000.0 | 3.94× faster |
| rollaxis | 16 × 64 | 709.5 | 180.0 | 3.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,120.0 | 3.96× faster |
| identity | 2 × 2 | 1,464.5 | 370.0 | 3.96× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,150.0 | 6,100.0 | 3.96× faster |
| take | 3 elements | 966.0 | 244.0 | 3.96× faster |
| Output reuse: take | 512 × 3, float64 | 5,820.0 | 1,470.0 | 3.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,800.0 | 6,000.0 | 3.97× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,350.0 | 1,600.0 | 3.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,150.0 | 540.0 | 3.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,550.0 | 3,400.0 | 3.99× faster |
| 3D vector negation | pre-existing rows | 463.6 | 115.9 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 23,700.0 | 5,900.0 | 4.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,130.0 | 530.0 | 4.02× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,450.0 | 1,600.0 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,062.4 | 263.4 | 4.03× faster |
| identity | 32 × 32 | 1,947.0 | 480.0 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,065.8 | 262.7 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 19,900.0 | 4,900.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| Arguments: index range | 8 × 3, float64 | 2,520.0 | 620.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| Array protocol: contains | 1,024 int64 elements | 2,199.1 | 538.2 | 4.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 849.5 | 207.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 760.3 | 184.9 | 4.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,980.0 | 720.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,530.0 | 610.0 | 4.15× faster |
| degrees | 1,024 elements | 2,235.0 | 538.7 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,695.0 | 890.0 | 4.15× faster |
| trace | 1 × 3 | 1,191.0 | 286.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,130.0 | 271.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 786.0 | 188.5 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 2,900.0 | 4.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 753.7 | 180.2 | 4.18× faster |
| expand dims | 1,024 elements | 1,548.5 | 370.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,830.0 | 1,630.0 | 4.19× faster |
| 2D vector addition | existing row, tuple as right operand | 755.1 | 180.2 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,121.7 | 267.6 | 4.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| meshgrid | two 32-element vectors | 12,926.5 | 3,076.5 | 4.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,075.0 | 2,395.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 1,900.0 | 4.21× faster |
| expand dims | 3 elements | 1,517.0 | 360.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 28,100.0 | 6,650.0 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 796.7 | 188.3 | 4.23× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,250.0 | 2,180.0 | 4.24× faster |
| ravel multi index | 3 elements | 1,097.0 | 258.5 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| diff | 1,024 elements | 2,961.0 | 695.0 | 4.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| linalg.det | 32 × 32 | 11,340.5 | 2,659.7 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,200.0 | 5,900.0 | 4.27× faster |
| integer positive | 1,024 elements, int64 | 877.0 | 205.3 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 824.7 | 193.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 758.4 | 177.4 | 4.28× faster |
| 2D vector subtraction | existing row, tuple as left operand | 768.3 | 179.6 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| broadcast to | 1,024 elements | 2,365.5 | 549.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| broadcast to | 3 elements | 2,367.0 | 545.5 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 797.1 | 183.5 | 4.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,050.0 | 5,300.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 802.6 | 183.9 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 804.0 | 183.6 | 4.38× faster |
| rad2deg | 1,024 elements | 1,995.3 | 454.5 | 4.39× faster |
| 2D vector addition | existing row, tuple as left operand | 776.7 | 176.9 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 809.1 | 184.2 | 4.39× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,140.0 | 2,075.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 797.5 | 181.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,910.0 | 1,790.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| searchsorted | 1,024 elements | 14,749.5 | 3,329.5 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 772.4 | 174.1 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,380.0 | 760.0 | 4.45× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,575.0 | 1,700.0 | 4.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,450.0 | 325.0 | 4.46× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,650.0 | 4.48× faster |
| full | 3 elements | 818.0 | 182.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| in-place right shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 240.0 | 4.50× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,730.0 | 2,160.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 796.0 | 176.5 | 4.51× faster |
| full like | 1,024 elements | 1,317.5 | 292.0 | 4.51× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,850.0 | 410.0 | 4.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,240.0 | 1,600.0 | 4.53× faster |
| integer divide | 3 elements, int64 | 1,012.0 | 223.5 | 4.53× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,525.0 | 335.0 | 4.55× faster |
| integer true divide | 3 elements, int64 | 970.9 | 212.9 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,215.0 | 700.0 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| full like | 3 elements | 1,052.0 | 228.5 | 4.60× faster |
| stack | 3 elements | 2,360.6 | 510.0 | 4.63× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 5,000.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,835.0 | 5,985.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,600.0 | 5,500.0 | 4.65× faster |
| Output reuse: var | 512 × 3, float64 | 28,495.0 | 6,120.0 | 4.66× faster |
| vecdot | 3 elements | 820.5 | 176.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 690.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 1,500.0 | 4.70× faster |
| matmul | 3 elements | 973.9 | 206.8 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| broadcast shapes | 1,024 elements | 1,392.0 | 294.5 | 4.73× faster |
| interp | 3 elements | 993.5 | 210.0 | 4.73× faster |
| broadcast shapes | 3 elements | 1,397.5 | 295.0 | 4.74× faster |
| interp.unordered | 3 elements | 938.5 | 198.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,990.0 | 6,065.0 | 4.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.0 | 690.0 | 4.78× faster |
| integer operator.positive | 1,024 elements, int64 | 1,009.5 | 210.8 | 4.79× faster |
| Arguments: var correction | 512 × 3, float64 | 28,525.0 | 5,955.0 | 4.79× faster |
| Output reuse: radians | 512 × 3, float64 | 2,540.0 | 530.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,110.0 | 6,110.0 | 4.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,980.0 | 400.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,200.0 | 4.96× faster |
| Arguments: std correction | 512 × 3, float64 | 29,495.0 | 5,920.0 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 2,521.0 | 504.0 | 5.00× faster |
| where | 3 elements | 943.3 | 187.8 | 5.02× faster |
| Output reuse: mean | 512 × 3, float64 | 10,225.0 | 2,035.0 | 5.02× faster |
| full | 1,024 elements | 1,090.5 | 217.0 | 5.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,125.0 | 820.0 | 5.03× faster |
| repeat | 3 elements | 1,049.5 | 208.5 | 5.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 24,800.0 | 4,900.0 | 5.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 24,300.0 | 4,800.0 | 5.06× faster |
| searchsorted | 3 elements | 981.0 | 193.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,325.0 | 850.0 | 5.09× faster |
| Arguments: unique equal nan | 512 elements | 13,465.0 | 2,645.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,880.0 | 6,015.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,300.0 | 5.14× faster |
| determinant | 32 × 32 | 11,716.0 | 2,257.1 | 5.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,400.0 | 4,700.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,300.0 | 3,900.0 | 5.21× faster |
| hstack | 1,024 elements | 2,373.6 | 453.7 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 25,150.0 | 4,800.0 | 5.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| Array protocol: repr | 1,024 int64 elements | 32,284.0 | 6,114.3 | 5.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 1,190.0 | 225.0 | 5.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,150.0 | 780.0 | 5.32× faster |
| all | 1,024 elements | 3,698.4 | 694.3 | 5.33× faster |
| integer operator.true divide | 3 elements, int64 | 1,032.3 | 192.3 | 5.37× faster |
| argmin | 3 elements | 1,056.5 | 196.5 | 5.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 280.0 | 5.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| array | 1,024 elements | 35,793.5 | 6,564.2 | 5.45× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,845.0 | 520.0 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 895.2 | 162.8 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| meshgrid | two 3-element vectors | 11,643.0 | 2,113.0 | 5.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 770.0 | 5.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D vector cross product | pre-existing rows | 469.0 | 84.1 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,590.0 | 640.0 | 5.61× faster |
| zeros like: dtype=int | 8 elements | 1,235.0 | 220.0 | 5.61× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 210.0 | 5.62× faster |
| argmax | 3 elements | 1,006.0 | 179.0 | 5.62× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,210.0 | 390.0 | 5.67× faster |
| Output reuse: prod | 512 × 3, float64 | 6,350.0 | 1,120.0 | 5.67× faster |
| Output reuse: amax | 8 × 3, float64 | 2,215.0 | 390.0 | 5.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 54,200.0 | 9,500.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,700.0 | 5.71× faster |
| sum | 1,024 elements | 1,704.1 | 296.5 | 5.75× faster |
| fabs | 1,024 elements | 2,586.0 | 447.5 | 5.78× faster |
| repeat | 1,024 elements | 7,116.0 | 1,231.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 1,280.0 | 220.0 | 5.82× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,410.0 | 1,100.0 | 5.83× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,010.0 | 1,030.0 | 5.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,360.0 | 12,505.0 | 5.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,820.0 | 310.0 | 5.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,910.0 | 3,210.0 | 5.89× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,830.0 | 310.0 | 5.90× faster |
| zeros like: dtype=float | 512 elements | 1,390.0 | 235.0 | 5.91× faster |
| argsort | 3 elements, non-monotonic | 1,276.5 | 215.5 | 5.92× faster |
| Output reuse: prod | 8 × 3, float64 | 1,850.0 | 310.0 | 5.97× faster |
| Array method: mean | 3 elements | 2,092.0 | 349.5 | 5.99× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,875.0 | 480.0 | 5.99× faster |
| Array method: sum | 3 elements | 652.2 | 108.8 | 5.99× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 71,900.0 | 11,885.0 | 6.05× faster |
| Array method: all | 3 elements | 1,318.9 | 217.5 | 6.06× faster |
| Output reuse: std | 512 × 3, float64 | 38,295.0 | 6,225.0 | 6.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,045.0 | 1,950.0 | 6.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,920.0 | 310.0 | 6.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,470.0 | 720.0 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,690.0 | 270.0 | 6.26× faster |
| radians | 1,024 elements | 1,984.5 | 316.1 | 6.28× faster |
| deg2rad | 1,024 elements | 2,041.8 | 324.2 | 6.30× faster |
| std | 1,024 elements | 11,369.5 | 1,802.5 | 6.31× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,435.0 | 225.0 | 6.38× faster |
| zeros like: dtype=int | 512 elements | 1,470.0 | 230.0 | 6.39× faster |
| around | 3 elements | 1,141.0 | 178.0 | 6.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,080.0 | 480.0 | 6.42× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,000.0 | 4,200.0 | 6.43× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,220.0 | 10,405.0 | 6.46× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,235.0 | 1,270.0 | 6.48× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,650.0 | 1,170.0 | 6.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,160.0 | 480.0 | 6.58× faster |
| operator.matmul | 3 elements | 890.5 | 135.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,430.0 | 670.0 | 6.61× faster |
| Array method: any | 1,024 elements | 2,454.0 | 368.5 | 6.66× faster |
| ravel multi index | 1,024 elements | 6,050.5 | 908.0 | 6.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,990.0 | 4,800.0 | 6.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,385.0 | 500.0 | 6.77× faster |
| nansum | 1,024 elements, finite/NaN | 9,195.0 | 1,358.0 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,510.0 | 660.0 | 6.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,600.0 | 4,300.0 | 6.88× faster |
| Output reuse: all | 8 × 3, float64 | 2,070.0 | 300.0 | 6.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,900.0 | 420.0 | 6.90× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,770.0 | 690.0 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,150.0 | 600.0 | 6.92× faster |
| inner | 3 elements | 899.0 | 129.0 | 6.97× faster |
| argwhere | 1,024 elements | 7,168.0 | 1,027.9 | 6.97× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,030.0 | 290.0 | 7.00× faster |
| ones | 1,024 elements | 1,387.6 | 194.8 | 7.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 260.0 | 7.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,500.0 | 2,300.0 | 7.17× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,635.0 | 2,860.0 | 7.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| zeros like | 1,024 elements | 1,363.8 | 186.4 | 7.32× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,400.0 | 600.0 | 7.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,140.0 | 290.0 | 7.38× faster |
| prod | 3 elements | 1,299.0 | 175.5 | 7.40× faster |
| ones like | 3 elements | 1,392.5 | 188.0 | 7.41× faster |
| Arguments: unique options | 512 elements | 35,795.0 | 4,830.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,310.0 | 440.0 | 7.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,660.0 | 880.0 | 7.57× faster |
| ones like | 1,024 elements | 1,698.5 | 224.0 | 7.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,750.0 | 360.0 | 7.64× faster |
| Arguments: interp period | 8 elements | 10,410.0 | 1,360.0 | 7.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 600.0 | 7.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 305,075.0 | 39,680.0 | 7.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,865.0 | 760.0 | 7.72× faster |
| mean | 1,024 elements | 2,759.5 | 357.5 | 7.72× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 220.0 | 7.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| indices | 2 × 2 | 2,648.5 | 340.0 | 7.79× faster |
| round | 3 elements | 1,078.3 | 138.3 | 7.80× faster |
| cumsum | 3 elements | 1,452.5 | 183.0 | 7.94× faster |
| unique: return index | 8 elements | 5,085.0 | 640.0 | 7.95× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,990.0 | 250.0 | 7.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 2,100.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| random.uniform | 3 elements | 2,073.0 | 252.5 | 8.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D vector dot product | pre-existing rows | 709.6 | 85.1 | 8.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| isneginf | 3 elements | 1,418.5 | 168.5 | 8.42× faster |
| any | 3 elements | 1,960.5 | 232.5 | 8.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,400.0 | 400.0 | 8.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,040.0 | 240.0 | 8.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,995.0 | 700.0 | 8.56× faster |
| linspace: dtype=int64 | 8 samples | 6,260.0 | 730.0 | 8.58× faster |
| hstack | 3 elements | 1,700.6 | 197.9 | 8.59× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,110.0 | 710.0 | 8.61× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 3D vector dot product | pre-existing rows | 704.0 | 80.9 | 8.70× faster |
| clip | 3 elements | 2,068.3 | 237.3 | 8.72× faster |
| ptp | 3 elements | 2,118.5 | 243.0 | 8.72× faster |
| diagflat | 3 elements | 3,726.0 | 427.0 | 8.73× faster |
| linspace | 1,024 elements | 6,887.9 | 788.5 | 8.74× faster |
| zeros like | 3 elements | 1,087.4 | 123.2 | 8.83× faster |
| diagflat | 32 elements | 4,664.5 | 525.5 | 8.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,340.0 | 375.0 | 8.91× faster |
| dot | 3 elements | 719.8 | 80.5 | 8.94× faster |
| outer | 3 elements | 2,117.5 | 235.5 | 8.99× faster |
| tile | 1,024 elements | 3,383.0 | 376.0 | 9.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 19,100.0 | 2,050.0 | 9.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,195.0 | 660.0 | 9.39× faster |
| ones | 3 elements | 1,175.4 | 124.3 | 9.46× faster |
| linspace: dtype=float64 | 8 samples | 5,405.0 | 570.0 | 9.48× faster |
| interp.periodic | 3 elements | 10,419.0 | 1,094.5 | 9.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 170.0 | 9.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 1,700.0 | 9.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,400.0 | 1,700.0 | 9.65× faster |
| amax | 3 elements | 1,273.9 | 131.3 | 9.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,500.0 | 2,000.0 | 9.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,020.0 | 2,050.0 | 9.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,090.0 | 410.0 | 9.98× faster |
| amin | 3 elements | 1,371.0 | 136.7 | 10.03× faster |
| unique: axis=0, return counts | 512 × 2 | 224,145.0 | 22,330.0 | 10.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,220.0 | 420.0 | 10.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,200.0 | 2,005.0 | 10.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,520.0 | 250.0 | 10.08× faster |
| 3D vector length (norm) | pre-existing rows | 1,344.6 | 131.3 | 10.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,485.0 | 2,080.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 9,535.0 | 920.0 | 10.36× faster |
| cumprod | 3 elements | 1,457.0 | 139.6 | 10.44× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,340.0 | 320.0 | 10.44× faster |
| isposinf | 3 elements | 1,915.0 | 180.5 | 10.61× faster |
| linspace: dtype=bool | 8 samples | 5,860.0 | 550.0 | 10.65× faster |
| unique: axis=0, return index | 512 × 2 | 241,645.0 | 22,615.0 | 10.69× faster |
| sum | 3 elements | 1,399.2 | 130.9 | 10.69× faster |
| 3D vector squared length | pre-existing rows | 779.7 | 72.5 | 10.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 52,875.0 | 4,905.0 | 10.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,670.0 | 5,610.0 | 10.99× faster |
| 2D vector squared length | pre-existing rows | 801.8 | 72.6 | 11.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,005.0 | 1,440.0 | 11.11× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,795.0 | 5,540.0 | 11.15× faster |
| squared length | 3 elements | 796.0 | 70.3 | 11.32× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,195.0 | 5,635.0 | 11.39× faster |
| linspace: endpoint=False | 8 samples | 4,450.0 | 390.0 | 11.41× faster |
| nansum | 3 elements, finite/NaN | 3,739.5 | 327.0 | 11.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,405.0 | 4,930.0 | 11.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,865.0 | 22,970.0 | 11.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,270.0 | 5,705.0 | 11.62× faster |
| mean | 3 elements | 2,331.0 | 200.0 | 11.65× faster |
| linspace: retstep=True | 8 samples | 4,920.0 | 420.0 | 11.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,400.0 | 1,300.0 | 11.85× faster |
| 2D vector length (norm) | pre-existing rows | 1,341.3 | 113.1 | 11.86× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 66,575.0 | 5,380.0 | 12.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,265.0 | 5,170.0 | 12.43× faster |
| linalg.norm | 3 elements | 1,334.7 | 106.0 | 12.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 1,000.0 | 12.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,430.0 | 270.0 | 12.70× faster |
| Output reuse: mean | 8 × 3, float64 | 4,130.0 | 320.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,500.0 | 1,200.0 | 12.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,950.0 | 1,000.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 3D vector squared distance | pre-existing rows | 1,355.3 | 103.0 | 13.16× faster |
| 3D vector distance | pre-existing rows | 2,008.6 | 152.6 | 13.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,800.0 | 210.0 | 13.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,350.0 | 1,300.0 | 13.35× faster |
| tile | 3 elements | 2,800.0 | 207.0 | 13.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,350.0 | 1,200.0 | 13.62× faster |
| 2D vector squared distance | pre-existing rows | 1,363.3 | 99.9 | 13.65× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,300.0 | 240.0 | 13.75× faster |
| any | 1,024 elements | 3,197.0 | 232.5 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,550.0 | 1,200.0 | 13.79× faster |
| 2D vector distance | pre-existing rows | 1,988.6 | 144.1 | 13.80× faster |
| unravel index | 1,024 elements | 15,001.5 | 1,072.0 | 13.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,210.0 | 4,210.0 | 14.30× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,950.0 | 4,130.0 | 14.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,530.0 | 4,445.0 | 14.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,600.0 | 1,000.0 | 14.60× faster |
| distance | 3 elements | 1,990.8 | 135.4 | 14.70× faster |
| roll | 1,024 elements | 7,217.5 | 488.5 | 14.77× faster |
| argwhere | 3 elements | 2,237.5 | 151.2 | 14.80× faster |
| Output reuse: var | 8 × 3, float64 | 10,705.0 | 720.0 | 14.87× faster |
| squared distance | 3 elements | 1,317.2 | 87.7 | 15.02× faster |
| all | 3 elements | 2,301.5 | 150.9 | 15.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,290.0 | 980.0 | 15.60× faster |
| random.randint | 3 elements | 4,669.5 | 298.0 | 15.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,550.0 | 800.0 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,550.0 | 800.0 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,600.0 | 800.0 | 15.75× faster |
| determinant | 3 × 3 | 3,181.1 | 200.7 | 15.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 800.0 | 15.88× faster |
| 2D vector normalization | pre-existing rows | 2,419.0 | 151.8 | 15.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 70,650.0 | 4,400.0 | 16.06× faster |
| 3D vector normalization | pre-existing rows | 2,403.2 | 148.8 | 16.15× faster |
| unique: return counts | 8 elements | 9,260.0 | 570.0 | 16.25× faster |
| Output reuse: std | 8 × 3, float64 | 11,165.0 | 670.0 | 16.66× faster |
| normalize | 3 elements | 2,575.6 | 153.8 | 16.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,380.0 | 320.0 | 16.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| linalg.det | 3 × 3 | 3,508.5 | 204.7 | 17.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,850.0 | 800.0 | 17.31× faster |
| Output reuse: any | 512 × 3, float64 | 8,900.0 | 510.0 | 17.45× faster |
| roll | 3 elements | 6,728.5 | 378.5 | 17.78× faster |
| nanmax | 3 elements, finite/NaN | 2,714.0 | 151.0 | 17.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,435.0 | 240.0 | 18.48× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,740.0 | 2,970.0 | 19.10× faster |
| nanmin | 3 elements, finite/NaN | 2,942.0 | 151.5 | 19.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,850.0 | 915.0 | 19.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,800.0 | 600.0 | 19.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,900.0 | 700.0 | 19.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,100.0 | 600.0 | 20.17× faster |
| Arguments: unique equal nan | 8 elements | 9,345.0 | 460.0 | 20.32× faster |
| linspace | 3 elements | 4,912.6 | 240.4 | 20.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,380.0 | 500.0 | 20.76× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,065.0 | 2,540.0 | 21.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,200.0 | 700.0 | 21.71× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,300.0 | 700.0 | 21.86× faster |
| Arguments: unique options | 8 elements | 18,065.0 | 820.0 | 22.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,600.0 | 600.0 | 22.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,500.0 | 500.0 | 23.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,280.0 | 490.0 | 23.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,150.0 | 600.0 | 23.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,105.0 | 470.0 | 23.63× faster |
| Array protocol: contains | 3 int64 elements | 1,678.4 | 67.6 | 24.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,785.0 | 2,450.0 | 25.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,660.0 | 420.0 | 25.38× faster |
| unique | 3 elements | 7,300.0 | 284.0 | 25.70× faster |
| Arguments: var correction | 8 × 3, float64 | 11,705.0 | 450.0 | 26.01× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 67,610.0 | 2,310.0 | 29.27× faster |
| Arguments: std correction | 8 × 3, float64 | 12,295.0 | 420.0 | 29.27× faster |
| std | 3 elements | 9,578.0 | 278.5 | 34.39× faster |
| isclose | 3 elements | 14,257.0 | 406.0 | 35.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,895.0 | 970.0 | 43.19× faster |
| unique: axis=0, return index | 8 × 2 | 31,765.0 | 660.0 | 48.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,485.0 | 920.0 | 53.79× faster |
| unique: axis=0, return counts | 8 × 2 | 38,305.0 | 670.0 | 57.17× faster |
| allclose | 3 elements | 16,399.0 | 257.5 | 63.69× faster |
| 3D vector cross product | pre-existing rows | 17,299.0 | 150.0 | 115.33× faster |
| cross | 3 elements | 16,958.0 | 134.3 | 126.27× faster |
| Array protocol: repr | 3 int64 elements | 21,646.0 | 104.0 | 208.13× faster |
| coplanar | 4 points | 23,071.5 | 73.0 | 316.05× faster |
| coplanar | 1,024 points | 1,436,567.5 | 2,322.5 | 618.54× faster |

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
