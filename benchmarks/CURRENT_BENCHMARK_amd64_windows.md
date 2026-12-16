# nvarray full benchmark (amd64, windows)

**2026-12-15 19:38 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1978/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.86× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,510.0 | 1,660.0 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,915.0 | 19,610.0 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 71,305.0 | 77,310.0 | 1.08× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,900.0 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 3,900.0 | 1.05× slower |
| isfinite **NumPy wins** | 1,024 elements | 739.0 | 776.5 | 1.05× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 4,000.0 | 4,200.0 | 1.05× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,900.0 | 9,300.0 | 1.04× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,740.0 | 8,010.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.5 | 99.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 4,100.0 | 1.02× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,249.0 | 7,420.5 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,619.0 | 6,756.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 96.5 | 98.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 97.5 | 99.0 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 80,030.0 | 81,110.0 | 1.01× slower |
| greater equal **NumPy wins** | 1,024 elements | 779.4 | 787.0 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,750.0 | 17,900.0 | 1.01× slower |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| Output reuse: divmod | 512 × 3, float64 | 22,320.0 | 22,230.0 | 1.00× faster |
| asarray | 1,024 elements | 99.0 | 98.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.5 | 53.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.1 | 1.01× faster |
| arcsinh | 1,024 elements | 18,410.0 | 18,157.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 249.8 | 244.7 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,600.0 | 17,200.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 4,000.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,140.0 | 9,860.0 | 1.03× faster |
| expm1 | 1,024 elements | 6,215.5 | 6,023.5 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 9,100.0 | 1.03× faster |
| power | 1,024 elements | 17,974.0 | 17,315.5 | 1.04× faster |
| log | 1,024 elements | 5,530.5 | 5,314.5 | 1.04× faster |
| arctan | 1,024 elements | 5,898.5 | 5,645.0 | 1.04× faster |
| less | 1,024 elements | 695.5 | 665.4 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,200.0 | 8,800.0 | 1.05× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,215.0 | 27,865.0 | 1.05× faster |
| log2 | 1,024 elements | 9,101.5 | 8,677.5 | 1.05× faster |
| pow | 1,024 elements | 17,960.5 | 17,087.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 3,800.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 3,700.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 100.8 | 95.4 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,300.0 | 8,800.0 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,611.1 | 2,468.0 | 1.06× faster |
| log1p | 1,024 elements | 7,701.5 | 7,276.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,400.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,960.0 | 13,140.0 | 1.06× faster |
| sin out | 512 elements | 3,230.0 | 3,035.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,000.0 | 1.07× faster |
| not equal | 1,024 elements | 717.0 | 671.9 | 1.07× faster |
| arccos | 1,024 elements | 6,695.8 | 6,262.5 | 1.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 3,600.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| sinh | 1,024 elements | 8,611.5 | 8,033.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,868.0 | 12,897.5 | 1.08× faster |
| integer divmod | 1,024 elements, int64 | 9,149.1 | 8,501.3 | 1.08× faster |
| greater | 1,024 elements | 750.6 | 696.3 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,258.3 | 8,547.1 | 1.08× faster |
| log10 | 1,024 elements | 5,944.5 | 5,485.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,500.0 | 1.09× faster |
| equal | 1,024 elements | 760.7 | 700.4 | 1.09× faster |
| less equal | 1,024 elements | 727.6 | 668.8 | 1.09× faster |
| tan | 1,024 elements | 6,245.7 | 5,738.9 | 1.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,850.0 | 9,950.0 | 1.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,005.0 | 8,255.0 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,000.0 | 1.10× faster |
| exp | 1,024 elements | 5,767.5 | 5,233.0 | 1.10× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,680.0 | 8,775.0 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 8,700.0 | 1.10× faster |
| cos | 1,024 elements | 4,354.9 | 3,946.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,485.0 | 72,770.0 | 1.11× faster |
| bincount | 1,024 elements | 1,575.5 | 1,417.0 | 1.11× faster |
| divmod | 1,024 elements | 14,562.0 | 13,094.5 | 1.11× faster |
| Array method: tolist | 3 elements | 137.9 | 123.8 | 1.11× faster |
| logical not | 1,024 elements | 1,219.0 | 1,090.4 | 1.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,750.0 | 1.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,200.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 347.9 | 309.0 | 1.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,960.0 | 8,820.0 | 1.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,680.0 | 72,145.0 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,700.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,751.0 | 67,534.0 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 8,700.0 | 1.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,060.0 | 930.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,246.5 | 15,116.0 | 1.14× faster |
| integer equal | 1,024 elements, int64 | 762.4 | 667.6 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,015.0 | 7,870.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,529.5 | 78,907.0 | 1.15× faster |
| Output reuse: cos | 512 × 3, float64 | 5,035.0 | 4,380.0 | 1.15× faster |
| Output reuse: tan | 512 × 3, float64 | 7,035.0 | 6,100.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: isinf | 512 × 3, float64 | 820.0 | 710.0 | 1.15× faster |
| hypot | 1,024 elements | 6,372.6 | 5,505.0 | 1.16× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,900.0 | 12,000.0 | 1.16× faster |
| logical and | 1,024 elements | 1,555.7 | 1,342.8 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 30,325.0 | 26,080.0 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 5,500.0 | 1.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,100.0 | 945.0 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,700.0 | 1,455.0 | 1.17× faster |
| sin | 1,024 elements | 4,531.6 | 3,867.5 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,590.0 | 3,050.0 | 1.18× faster |
| integer not equal | 1,024 elements, int64 | 787.1 | 664.6 | 1.18× faster |
| vecdot | 1,024 elements | 929.5 | 784.5 | 1.18× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,915.0 | 18,480.0 | 1.19× faster |
| integer floor divide | 1,024 elements, int64 | 8,645.3 | 7,233.7 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 799.0 | 663.4 | 1.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,400.0 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 3,600.0 | 1.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 18,950.0 | 1.21× faster |
| integer less | 1,024 elements, int64 | 805.2 | 662.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,860.0 | 11,390.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 807.4 | 663.2 | 1.22× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 8,600.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 3,600.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,600.0 | 5,400.0 | 1.22× faster |
| interp | 1,024 elements | 7,793.0 | 6,358.0 | 1.23× faster |
| integer less equal | 1,024 elements, int64 | 817.7 | 663.1 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 3,600.0 | 1.24× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,100.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,600.0 | 18,250.0 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,373.0 | 60,699.0 | 1.24× faster |
| Output reuse: floor divide | 512 × 3, float64 | 25,220.0 | 20,310.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 3,500.0 | 1.24× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,205.0 | 3,380.0 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 214.0 | 170.5 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,250.0 | 17,650.0 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,200.0 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,202.5 | 48,222.5 | 1.27× faster |
| Output reuse: greater | 512 × 3, float64 | 1,080.0 | 850.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,000.0 | 17,300.0 | 1.27× faster |
| Output reuse: less | 512 × 3, float64 | 1,070.0 | 840.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,200.0 | 17,300.0 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,195.0 | 930.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,500.0 | 5,050.0 | 1.29× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,685.0 | 5,185.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,100.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 4,100.0 | 1.29× faster |
| random.uniform | 1,024 elements | 9,441.5 | 7,288.5 | 1.30× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,640.0 | 1,260.0 | 1.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 3,600.0 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,400.0 | 4,900.0 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 861.6 | 658.5 | 1.31× faster |
| integer operator.not equal | 1,024 elements, int64 | 864.1 | 659.7 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 3,200.0 | 1.31× faster |
| operator.floordiv | 1,024 elements | 8,112.1 | 6,164.6 | 1.32× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,585.0 | 6,515.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 876.2 | 664.7 | 1.32× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 2,800.0 | 1.32× faster |
| isinf | 1,024 elements | 692.0 | 523.5 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 17,300.0 | 1.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,270.0 | 4,730.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.0 | 132.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 11,000.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 1,075.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,300.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Array method: transpose | 1,024 elements | 279.0 | 208.5 | 1.34× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,235.0 | 4,645.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 7,000.0 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 16,800.0 | 1.35× faster |
| floor divide | 1,024 elements | 16,203.0 | 12,040.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,950.0 | 11,100.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 16,700.0 | 1.35× faster |
| rint | 1,024 elements | 744.5 | 552.0 | 1.35× faster |
| fmin | 1,024 elements | 876.0 | 647.5 | 1.35× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,810.0 | 2,070.0 | 1.36× faster |
| Array method: transpose | 3 elements | 282.0 | 207.5 | 1.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,510.0 | 1,110.0 | 1.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 897.5 | 659.4 | 1.36× faster |
| copysign | 1,024 elements | 2,749.0 | 2,012.5 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,340.0 | 1,710.0 | 1.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 780.0 | 570.0 | 1.37× faster |
| integer operator.greater | 1,024 elements, int64 | 900.9 | 658.3 | 1.37× faster |
| Output reuse: sign | 512 × 3, float64 | 1,725.0 | 1,260.0 | 1.37× faster |
| Output reuse: equal | 512 × 3, float64 | 1,070.0 | 780.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,767.8 | 2,746.3 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 3,400.0 | 1.38× faster |
| maximum | 1,024 elements | 817.1 | 590.6 | 1.38× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,060.0 | 765.0 | 1.39× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,870.0 | 2,070.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,000.0 | 7,200.0 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 10,725.0 | 7,715.0 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 924.0 | 661.1 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: rint | 512 × 3, float64 | 980.0 | 700.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 7,200.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 7,250.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 7,300.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 3,600.0 | 1.42× faster |
| float64 | scalar 3 | 128.5 | 90.5 | 1.42× faster |
| float64 | scalar 1,024 | 130.0 | 91.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 6,800.0 | 1.43× faster |
| fmin.different | 1,024 elements | 869.0 | 608.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 3,500.0 | 1.43× faster |
| Array method: reshape | 1,024 elements | 217.2 | 151.8 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 11,250.0 | 1.43× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 10,200.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 3,000.0 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 11,300.0 | 1.43× faster |
| divide | 1,024 elements | 1,023.6 | 713.9 | 1.43× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 10,600.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,600.0 | 1.43× faster |
| minimum | 1,024 elements | 839.6 | 584.9 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 6,600.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 769.5 | 534.3 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,200.0 | 3,600.0 | 1.44× faster |
| count nonzero | 1,024 elements | 1,029.5 | 712.5 | 1.44× faster |
| iterable | 3 elements | 125.0 | 86.5 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,500.0 | 12,100.0 | 1.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,230.0 | 850.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,900.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 3,100.0 | 1.45× faster |
| fmax | 1,024 elements | 930.5 | 640.0 | 1.45× faster |
| true divide | 1,024 elements | 1,017.5 | 699.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 3,500.0 | 1.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,935.0 | 18,470.0 | 1.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,590.0 | 1,090.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 3,700.0 | 1.46× faster |
| iterable | 1,024 elements | 127.0 | 87.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,250.0 | 12,500.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 760.0 | 520.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,950.0 | 12,950.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 4,500.0 | 1.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,670.0 | 1,820.0 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 940.0 | 640.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,400.0 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 8,810.0 | 5,980.0 | 1.47× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 930.0 | 630.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,900.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 3,700.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,000.0 | 12,100.0 | 1.49× faster |
| sqrt | 1,024 elements | 1,294.4 | 865.4 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 4,400.0 | 1.50× faster |
| Output reuse: invert | 512 × 3, int64 | 1,310.0 | 870.0 | 1.51× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 10,250.0 | 1.51× faster |
| power | 3 elements | 483.3 | 318.3 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 13,600.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,700.0 | 4,400.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,700.0 | 4,400.0 | 1.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 2,900.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,300.0 | 2,800.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,250.0 | 1.54× faster |
| pow | 3 elements | 474.5 | 308.2 | 1.54× faster |
| Output reuse: floor | 512 × 3, float64 | 940.0 | 610.0 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 804.8 | 521.3 | 1.54× faster |
| Output reuse: round | 512 × 3, float64 | 1,700.0 | 1,100.0 | 1.55× faster |
| right shift | 1,024 elements | 1,940.3 | 1,255.4 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 11,700.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,250.0 | 2,100.0 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,450.0 | 11,250.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,790.0 | 4,370.0 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,800.0 | 1.56× faster |
| fromiter | 1,024 elements | 17,850.5 | 11,469.0 | 1.56× faster |
| random.seed | seed value | 1,444.0 | 927.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| zeros | 3 elements | 220.8 | 141.2 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 13,800.0 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,800.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 823.8 | 523.8 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,245.0 | 790.0 | 1.58× faster |
| integer absolute | 1,024 elements, int64 | 1,173.1 | 741.2 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,855.5 | 1,171.0 | 1.58× faster |
| sqrt out | 512 elements | 880.0 | 555.0 | 1.59× faster |
| random.randint | 1,024 elements | 12,366.0 | 7,797.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| around.decimals | 1,024 elements | 4,053.0 | 2,553.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 12,900.0 | 1.59× faster |
| integer abs | 1,024 elements, int64 | 1,108.1 | 697.1 | 1.59× faster |
| isnan | 1,024 elements | 651.0 | 409.5 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| Array method: reshape | 3 elements | 216.3 | 135.7 | 1.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,550.0 | 16,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,500.0 | 1.60× faster |
| vector norm: ord=3, axis=0 | 512 elements | 19,360.0 | 12,100.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,000.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| frombuffer | 1,024 elements | 279.0 | 174.0 | 1.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,100.0 | 1.60× faster |
| integer operator.negative | 1,024 elements, int64 | 778.4 | 485.2 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 7,100.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 4,100.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 12,700.0 | 1.61× faster |
| round.decimals | 1,024 elements | 4,146.5 | 2,572.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,250.0 | 15,600.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,410.0 | 870.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,200.0 | 1.62× faster |
| squared length | 1,024 elements | 933.6 | 573.6 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 251.0 | 154.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,650.0 | 16,300.0 | 1.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,420.0 | 18,605.0 | 1.64× faster |
| atleast 1d | 1,024 elements | 301.0 | 184.0 | 1.64× faster |
| Array method: ravel | 3 elements | 152.0 | 92.9 | 1.64× faster |
| 3D vector subtraction | pre-existing rows | 476.9 | 291.2 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 3,600.0 | 1.64× faster |
| 3D vector addition | pre-existing rows | 456.2 | 278.0 | 1.64× faster |
| add | 1,024 elements | 796.3 | 485.2 | 1.64× faster |
| Array method: ravel | 1,024 elements | 150.8 | 91.8 | 1.64× faster |
| atleast 1d | 3 elements | 301.5 | 183.5 | 1.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 11,500.0 | 1.64× faster |
| trunc | 1,024 elements | 813.5 | 494.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| operator.right shift | 1,024 elements | 2,045.1 | 1,241.8 | 1.65× faster |
| logical xor | 1,024 elements | 2,111.7 | 1,282.2 | 1.65× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| ceil | 1,024 elements | 738.4 | 447.3 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 15,800.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,465.0 | 2,690.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,150.0 | 2,500.0 | 1.66× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,335.0 | 7,430.0 | 1.66× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,810.0 | 1,090.0 | 1.66× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 295.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,950.0 | 15,600.0 | 1.66× faster |
| subtract | 3 elements | 421.7 | 253.5 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 3,600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,800.0 | 15,450.0 | 1.67× faster |
| mod | 3 elements | 462.8 | 276.9 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,350.0 | 2,600.0 | 1.67× faster |
| remainder | 3 elements | 470.2 | 280.8 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 4,000.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,950.0 | 13,100.0 | 1.68× faster |
| add | 3 elements | 425.2 | 253.7 | 1.68× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 9,900.0 | 1.68× faster |
| arange | 1,024 elements | 827.6 | 493.4 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 15,500.0 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 12,100.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| Output reuse: log2 | 8 × 3, float64 | 675.0 | 400.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.0 | 13,000.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 3,600.0 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 7,125.0 | 4,200.0 | 1.70× faster |
| multiply | 3 elements | 429.5 | 253.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 257.5 | 151.5 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,900.0 | 13,450.0 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 850.0 | 1.71× faster |
| Output reuse: ceil | 512 × 3, float64 | 990.0 | 580.0 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,200.0 | 11,800.0 | 1.71× faster |
| floor | 1,024 elements | 757.6 | 442.5 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| nvarray | 3 elements | 192.4 | 112.1 | 1.72× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 14,250.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 11,500.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,111.1 | 644.2 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,600.0 | 13,100.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,215.0 | 3,015.0 | 1.73× faster |
| Output reuse: log1p | 8 × 3, float64 | 640.0 | 370.0 | 1.73× faster |
| bitwise or | 1,024 elements | 1,162.7 | 671.9 | 1.73× faster |
| signbit | 1,024 elements | 678.5 | 392.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 4,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,700.0 | 15,400.0 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 555.0 | 320.0 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 10,700.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 13,100.0 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,545.0 | 16,380.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 458.1 | 262.5 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,950.0 | 13,150.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,352.0 | 2,489.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arcsin | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 12,850.0 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 462.5 | 262.7 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| integer true divide | 1,024 elements, int64 | 2,823.1 | 1,595.9 | 1.77× faster |
| logical or | 1,024 elements | 1,632.7 | 921.9 | 1.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,320.0 | 745.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,800.0 | 13,950.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| empty | 3 elements | 190.4 | 107.1 | 1.78× faster |
| zeros | 1,024 elements | 359.5 | 201.9 | 1.78× faster |
| where(condition): 1d | 8 elements | 410.0 | 230.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 10,650.0 | 1.78× faster |
| frombuffer | 3 elements | 277.5 | 155.5 | 1.78× faster |
| multiply | 1,024 elements | 784.0 | 439.2 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Array method: max | 1,024 elements | 918.9 | 513.8 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,350.0 | 10,800.0 | 1.79× faster |
| 2D vector addition | pre-existing rows | 454.4 | 253.6 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,950.0 | 12,800.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,515.0 | 7,520.0 | 1.80× faster |
| var | 1,024 elements | 11,573.5 | 6,439.0 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,400.0 | 4,115.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| flip | 1,024 elements | 509.5 | 283.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| flip | 3 elements | 511.0 | 282.5 | 1.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,260.0 | 16,175.0 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,638.5 | 1,457.3 | 1.81× faster |
| floor divide | 3 elements | 478.9 | 264.5 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,335.0 | 16,160.0 | 1.82× faster |
| negative | 1,024 elements | 725.1 | 398.5 | 1.82× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,150.3 | 631.2 | 1.82× faster |
| subtract | 1,024 elements | 809.7 | 444.1 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 4,550.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 479.8 | 261.3 | 1.84× faster |
| size | 1,024 elements | 243.0 | 132.0 | 1.84× faster |
| fmax | 3 elements | 455.0 | 247.0 | 1.84× faster |
| trunc | 3 elements | 403.5 | 219.0 | 1.84× faster |
| copysign | 3 elements | 446.0 | 242.0 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,650.0 | 3,600.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,625.9 | 878.3 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 420.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,310.5 | 3,934.3 | 1.86× faster |
| fabs | 3 elements | 396.0 | 212.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: isfinite | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,700.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: divide | 512 × 3, float64 | 1,700.0 | 910.0 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,555.0 | 16,350.0 | 1.87× faster |
| squeeze | 1 × 3 | 380.5 | 203.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| true divide | 3 elements | 417.2 | 222.4 | 1.88× faster |
| divide | 3 elements | 416.5 | 221.7 | 1.88× faster |
| fmin | 3 elements | 467.0 | 248.5 | 1.88× faster |
| size | 3 elements | 243.5 | 129.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 760.0 | 1.88× faster |
| sign | 1,024 elements | 1,689.8 | 897.9 | 1.88× faster |
| Output reuse: degrees | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,680.0 | 890.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| abs | 1,024 elements | 742.2 | 392.4 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,850.0 | 1.89× faster |
| empty like | 3 elements | 346.0 | 182.5 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,143.9 | 1,129.8 | 1.90× faster |
| absolute | 1,024 elements | 748.5 | 394.3 | 1.90× faster |
| 3D vector unary plus | pre-existing rows | 421.6 | 222.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,657.0 | 1,398.9 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,990.0 | 1,570.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,300.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,300.0 | 1.91× faster |
| ndim | 3 elements | 210.0 | 110.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,450.0 | 3,900.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,400.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 2,154.6 | 1,126.8 | 1.91× faster |
| ndim | 1,024 elements | 210.5 | 110.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,700.0 | 3,500.0 | 1.91× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,800.0 | 940.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,600.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,400.0 | 1.92× faster |
| Output reuse: square | 512 × 3, float64 | 920.0 | 480.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,844.8 | 2,003.0 | 1.92× faster |
| Output reuse: logical not | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,800.0 | 1.92× faster |
| diagonal | 1 × 3 | 696.5 | 362.5 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 260.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| concatenate | 3 elements | 772.0 | 401.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,500.0 | 1.94× faster |
| empty | 1,024 elements | 258.6 | 133.1 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 5,300.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 360.0 | 1.94× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,400.0 | 720.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| square | 3 elements | 408.0 | 209.5 | 1.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,690.0 | 2,920.0 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| diagonal | 32 × 32 | 723.5 | 370.5 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| sin out | 8 elements | 470.0 | 240.0 | 1.96× faster |
| Arguments: take clip | 8 × 3, float64 | 1,215.0 | 620.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,300.0 | 2,700.0 | 1.96× faster |
| isscalar | 3 elements | 642.0 | 327.0 | 1.96× faster |
| left shift | 1,024 elements | 1,742.9 | 886.6 | 1.97× faster |
| isscalar | 1,024 elements | 643.0 | 327.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,100.0 | 1.97× faster |
| interp.periodic | 1,024 elements | 51,325.0 | 26,023.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,700.0 | 1.97× faster |
| nvarray | 1,024 elements | 333.4 | 168.1 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,220.0 | 615.0 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 2,197.0 | 1,099.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| mod | 1,024 elements | 14,779.5 | 7,381.3 | 2.00× faster |
| degrees | 3 elements | 388.7 | 192.5 | 2.02× faster |
| integer multiply | 1,024 elements, int64 | 1,050.6 | 519.3 | 2.02× faster |
| arcsinh | 3 elements | 463.5 | 229.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 2,000.0 | 2.02× faster |
| remainder | 1,024 elements | 14,964.5 | 7,389.6 | 2.03× faster |
| bitwise and | 1,024 elements | 1,133.9 | 559.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,954.0 | 4,400.7 | 2.03× faster |
| Output reuse: negative | 512 × 3, float64 | 855.0 | 420.0 | 2.04× faster |
| unique | 1,024 elements | 16,351.5 | 8,023.6 | 2.04× faster |
| rad2deg | 3 elements | 393.7 | 192.9 | 2.04× faster |
| Array method: min | 1,024 elements | 973.0 | 476.4 | 2.04× faster |
| rint | 3 elements | 402.5 | 197.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,350.0 | 1,150.0 | 2.04× faster |
| bitwise xor | 1,024 elements | 1,143.2 | 559.1 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,500.0 | 2,200.0 | 2.05× faster |
| expm1 | 3 elements | 416.0 | 203.0 | 2.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 426.3 | 207.8 | 2.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,020.0 | 1,470.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 12,500.0 | 2.06× faster |
| var | 3 elements | 9,821.0 | 4,775.0 | 2.06× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,938.2 | 3,858.7 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| normalize | 1,024 elements | 3,385.9 | 1,640.4 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,100.0 | 2.06× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,280.0 | 620.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 2,900.0 | 2.07× faster |
| sinh | 3 elements | 437.0 | 211.0 | 2.07× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| log1p | 3 elements | 406.5 | 196.0 | 2.07× faster |
| fromiter | 3 elements | 707.0 | 339.5 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,265.0 | 2,520.0 | 2.09× faster |
| Array method: flatten | 3 elements | 276.9 | 132.5 | 2.09× faster |
| radians | 3 elements | 390.4 | 186.5 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| fmin.different | 3 elements | 427.5 | 204.0 | 2.10× faster |
| deg2rad | 3 elements | 392.0 | 187.0 | 2.10× faster |
| arcsin | 3 elements | 420.5 | 200.5 | 2.10× faster |
| arctan | 3 elements | 401.0 | 191.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,050.0 | 2,400.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,125.0 | 2,430.0 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| log2 | 3 elements | 435.0 | 206.0 | 2.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,150.0 | 1,960.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,450.0 | 2,100.0 | 2.12× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 12,450.0 | 2.12× faster |
| square | 1,024 elements | 760.5 | 358.0 | 2.12× faster |
| operator.left shift | 1,024 elements | 1,691.0 | 795.2 | 2.13× faster |
| concatenate | 1,024 elements | 1,320.5 | 620.5 | 2.13× faster |
| Output reuse: power | 8 × 3, float64 | 1,320.0 | 620.0 | 2.13× faster |
| logical xor | 3 elements | 427.5 | 200.7 | 2.13× faster |
| Output reuse: radians | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: square | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| Array method: copy | 3 elements | 276.1 | 128.8 | 2.14× faster |
| exp | 3 elements | 423.0 | 197.0 | 2.15× faster |
| Output reuse: remainder | 512 × 3, float64 | 25,010.0 | 11,645.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 448.8 | 208.9 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| logical or | 3 elements | 443.6 | 206.0 | 2.15× faster |
| hypot | 3 elements | 486.7 | 226.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,700.0 | 3,100.0 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,350.0 | 3,400.0 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 467.0 | 215.9 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,400.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 444.4 | 205.0 | 2.17× faster |
| array | 3 elements | 406.1 | 187.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| prod | 1,024 elements | 2,574.0 | 1,182.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| log10 | 3 elements | 431.5 | 198.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,900.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,700.0 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 6,186.5 | 2,828.6 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,850.0 | 8,600.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: sin | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| equal | 3 elements | 434.8 | 197.6 | 2.20× faster |
| log | 3 elements | 422.5 | 192.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,050.0 | 8,200.0 | 2.20× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 870.0 | 395.0 | 2.20× faster |
| Arguments: searchsorted right | 512 elements | 1,160.0 | 525.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 470.4 | 211.9 | 2.22× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,620.0 | 1,180.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,200.0 | 540.0 | 2.22× faster |
| bitwise not | 1,024 elements | 1,068.4 | 480.7 | 2.22× faster |
| bitwise invert | 1,024 elements | 1,055.5 | 474.3 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| matmul | 1,024 elements | 1,082.8 | 483.6 | 2.24× faster |
| integer less equal | 3 elements, int64 | 424.1 | 189.0 | 2.24× faster |
| integer not equal | 3 elements, int64 | 422.9 | 188.4 | 2.24× faster |
| invert | 1,024 elements | 1,066.1 | 474.8 | 2.25× faster |
| empty like | 1,024 elements | 398.0 | 177.0 | 2.25× faster |
| integer less | 3 elements, int64 | 421.0 | 187.2 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,000.0 | 12,000.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| integer greater | 3 elements, int64 | 420.2 | 186.6 | 2.25× faster |
| isfinite | 3 elements | 401.0 | 177.5 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| atleast 2d | 3 elements | 614.5 | 271.5 | 2.26× faster |
| sin | 3 elements | 395.6 | 174.7 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,950.0 | 860.0 | 2.27× faster |
| isinf | 3 elements | 383.5 | 169.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,000.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,300.0 | 12,000.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,450.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| integer equal | 3 elements, int64 | 426.7 | 187.2 | 2.28× faster |
| atleast 2d | 1,024 elements | 622.0 | 272.5 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| greater equal | 3 elements | 445.3 | 194.8 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 429.2 | 187.7 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,100.0 | 11,400.0 | 2.29× faster |
| not equal | 3 elements | 436.4 | 190.6 | 2.29× faster |
| greater | 3 elements | 442.4 | 193.2 | 2.29× faster |
| integer mod | 3 elements, int64 | 447.9 | 195.5 | 2.29× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,100.0 | 480.0 | 2.29× faster |
| less | 3 elements | 425.4 | 185.5 | 2.29× faster |
| arctan2 | 3 elements | 464.0 | 202.3 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 418.2 | 182.1 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,200.0 | 11,400.0 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,205.8 | 523.5 | 2.30× faster |
| left shift | 3 elements | 454.1 | 197.1 | 2.30× faster |
| dot | 1,024 elements | 953.4 | 413.7 | 2.30× faster |
| integer mod | 1,024 elements, int64 | 9,907.6 | 4,297.3 | 2.31× faster |
| less equal | 3 elements | 441.6 | 191.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,250.0 | 11,350.0 | 2.31× faster |
| operator.xor | 1,024 elements | 1,241.7 | 536.6 | 2.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 880.0 | 380.0 | 2.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,100.0 | 13,825.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,100.0 | 2.32× faster |
| in-place mod | 1,024 elements | 8,600.0 | 3,700.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 11,400.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| right shift | 3 elements | 429.2 | 183.9 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,200.0 | 3,500.0 | 2.34× faster |
| bitwise xor | 3 elements | 422.8 | 180.3 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 1,050.9 | 446.8 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| bitwise and | 3 elements | 428.3 | 182.0 | 2.35× faster |
| integer subtract | 3 elements, int64 | 422.9 | 179.6 | 2.35× faster |
| argmax | 1,024 elements | 1,313.0 | 557.5 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| signbit | 3 elements | 401.0 | 169.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,500.0 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,850.0 | 2.38× faster |
| ceil | 3 elements | 393.3 | 165.2 | 2.38× faster |
| isnan | 3 elements | 384.5 | 161.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,600.0 | 2,350.0 | 2.38× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,840.0 | 2,030.0 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 650.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,350.0 | 3,500.0 | 2.39× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,670.0 | 700.0 | 2.39× faster |
| Output reuse: take | 8 × 3, float64 | 2,080.0 | 870.0 | 2.39× faster |
| Array method: astype | 1,024 elements | 1,095.4 | 457.5 | 2.39× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 910.0 | 380.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,400.0 | 11,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,440.0 | 600.0 | 2.40× faster |
| floor | 3 elements | 400.4 | 166.8 | 2.40× faster |
| integer multiply | 3 elements, int64 | 421.5 | 175.3 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,300.0 | 2,200.0 | 2.41× faster |
| integer add | 3 elements, int64 | 424.9 | 176.1 | 2.41× faster |
| Array method: astype | 3 elements | 372.7 | 154.3 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,500.0 | 3,500.0 | 2.43× faster |
| minimum | 3 elements | 434.8 | 178.7 | 2.43× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,203.3 | 493.9 | 2.44× faster |
| bitwise or | 3 elements | 441.9 | 181.1 | 2.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| round.decimals | 3 elements | 2,684.0 | 1,098.0 | 2.44× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,690.0 | 690.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,400.0 | 2,200.0 | 2.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,720.0 | 700.0 | 2.46× faster |
| maximum | 3 elements | 436.9 | 177.7 | 2.46× faster |
| Output reuse: add | 512 × 3, float64 | 1,205.0 | 490.0 | 2.46× faster |
| operator.matmul | 1,024 elements | 1,040.0 | 422.0 | 2.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,800.0 | 730.0 | 2.47× faster |
| logical and | 3 elements | 430.1 | 174.2 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| column stack | 1,024 elements | 3,526.0 | 1,424.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,225.0 | 490.0 | 2.50× faster |
| around.decimals | 3 elements | 2,649.5 | 1,058.5 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 381.0 | 152.0 | 2.51× faster |
| Output reuse: amax | 512 × 3, float64 | 16,460.0 | 6,565.0 | 2.51× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,680.0 | 670.0 | 2.51× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,030.0 | 410.0 | 2.51× faster |
| integer power | 3 elements, int64 | 446.7 | 177.3 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: sign | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,100.0 | 7,950.0 | 2.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,670.0 | 660.0 | 2.53× faster |
| bincount | 3 elements | 516.0 | 203.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| Output reuse: positive | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| integer positive | 3 elements, int64 | 390.6 | 153.7 | 2.54× faster |
| Output reuse: rint | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.0 | 230.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,415.0 | 550.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| Output reuse: amin | 512 × 3, float64 | 16,430.0 | 6,370.0 | 2.58× faster |
| integer divmod | 3 elements, int64 | 1,102.6 | 427.1 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 930.0 | 360.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,900.0 | 4,600.0 | 2.59× faster |
| Arguments: interp period | 512 elements | 21,130.0 | 8,140.0 | 2.60× faster |
| operator.divmod | 3 elements | 1,155.1 | 444.3 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| array equal | 1,024 elements | 2,388.5 | 918.5 | 2.60× faster |
| 3D vector absolute value | pre-existing rows | 396.1 | 151.9 | 2.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,845.0 | 12,588.5 | 2.61× faster |
| cumprod | 1,024 elements | 5,692.9 | 2,180.7 | 2.61× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| arccos | 3 elements | 408.7 | 156.5 | 2.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,280.0 | 490.0 | 2.61× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 260.0 | 2.62× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,030.0 | 1,540.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,100.0 | 2.62× faster |
| Array method: copy | 1,024 elements | 518.1 | 197.7 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Array method: flatten | 1,024 elements | 529.1 | 201.5 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| integer operator.power | 3 elements, int64 | 461.0 | 174.8 | 2.64× faster |
| arange | 3 elements | 480.4 | 181.7 | 2.64× faster |
| shape | 3 elements | 229.0 | 86.5 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 6,425.0 | 2,420.0 | 2.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,170.0 | 1,570.0 | 2.66× faster |
| nonzero | 1,024 elements | 4,640.0 | 1,745.0 | 2.66× faster |
| nanmin | 1,024 elements, finite/NaN | 3,305.5 | 1,242.5 | 2.66× faster |
| transpose | 1 × 3 | 408.5 | 153.5 | 2.66× faster |
| result type | 1,024 elements | 216.7 | 81.4 | 2.66× faster |
| copy | 3 elements | 558.0 | 209.5 | 2.66× faster |
| operator.floordiv | 3 elements | 488.1 | 183.2 | 2.66× faster |
| squared distance | 1,024 elements | 2,075.4 | 778.7 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: ceil | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| result type | 3 elements | 217.1 | 81.3 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 2,000.0 | 2.68× faster |
| shape | 1,024 elements | 229.0 | 85.5 | 2.68× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,260.0 | 1,215.0 | 2.68× faster |
| transpose | 16 × 64 | 424.0 | 157.5 | 2.69× faster |
| count nonzero | 3 elements | 310.0 | 115.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 14,700.0 | 5,450.0 | 2.70× faster |
| tan | 3 elements | 399.2 | 148.0 | 2.70× faster |
| bitwise not | 3 elements | 392.4 | 145.4 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| invert | 3 elements | 395.4 | 146.4 | 2.70× faster |
| Array protocol: iter | 1,024 int64 elements | 33,376.0 | 12,353.0 | 2.70× faster |
| flatnonzero | 1,024 elements | 4,939.5 | 1,826.5 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| array equiv | 1,024 elements | 2,843.5 | 1,048.0 | 2.71× faster |
| positive | 3 elements | 394.6 | 145.4 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 700.0 | 2.71× faster |
| nonzero | 3 elements | 574.5 | 211.5 | 2.72× faster |
| bitwise invert | 3 elements | 395.2 | 145.3 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: isnan | 8 × 3, float64 | 490.0 | 180.0 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 3,396.5 | 1,247.5 | 2.72× faster |
| cos | 3 elements | 399.6 | 146.3 | 2.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 875.0 | 320.0 | 2.73× faster |
| integer negative | 3 elements, int64 | 390.2 | 142.6 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 19,900.0 | 2.74× faster |
| sign | 3 elements | 429.2 | 156.4 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,100.0 | 4,400.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 470.3 | 171.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| integer operator.greater | 3 elements, int64 | 474.0 | 171.6 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 390.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| Output reuse: left shift | 8 × 3, int64 | 860.0 | 310.0 | 2.77× faster |
| unravel index | 3 elements | 880.5 | 317.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: fabs | 8 × 3, float64 | 500.0 | 180.0 | 2.78× faster |
| operator.xor | 3 elements | 473.9 | 170.3 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,550.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,950.0 | 700.0 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,950.0 | 700.0 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 19,850.0 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 470.1 | 168.7 | 2.79× faster |
| operator.right shift | 3 elements | 474.3 | 170.2 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,400.0 | 3,000.0 | 2.80× faster |
| inner | 1,024 elements | 1,123.0 | 401.0 | 2.80× faster |
| operator.left shift | 3 elements | 473.2 | 168.9 | 2.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,250.0 | 5,800.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 470.0 | 167.3 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 471.5 | 167.5 | 2.81× faster |
| integer minimum | 3 elements, int64 | 426.0 | 151.3 | 2.82× faster |
| integer subtract | 1,024 elements, int64 | 1,035.8 | 367.8 | 2.82× faster |
| logical not | 3 elements | 399.5 | 141.7 | 2.82× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,416.8 | 501.7 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 477.4 | 169.0 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 480.2 | 168.3 | 2.85× faster |
| integer maximum | 3 elements, int64 | 429.8 | 150.6 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 1,050.0 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 468.9 | 163.2 | 2.87× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,180.0 | 410.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,185.0 | 410.0 | 2.89× faster |
| reshape | 3 elements | 712.0 | 245.5 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 462.5 | 158.5 | 2.92× faster |
| integer absolute | 3 elements, int64 | 448.5 | 153.6 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,650.0 | 5,700.0 | 2.92× faster |
| integer operator.multiply | 3 elements, int64 | 456.6 | 156.1 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 422.5 | 144.3 | 2.93× faster |
| interp.unordered | 1,024 elements | 42,686.0 | 14,542.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 396.1 | 134.2 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| Array protocol: contains | 1,024 int64 elements | 2,381.5 | 805.1 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 5,100.0 | 2.98× faster |
| reshape | 1,024 elements | 767.5 | 257.5 | 2.98× faster |
| absolute | 3 elements | 409.4 | 137.0 | 2.99× faster |
| integer add | 1,024 elements, int64 | 1,122.8 | 374.8 | 3.00× faster |
| integer abs | 3 elements, int64 | 424.0 | 141.4 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,510.0 | 1,170.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,855.0 | 950.0 | 3.01× faster |
| abs | 3 elements | 407.3 | 135.5 | 3.01× faster |
| around | 1,024 elements | 1,620.0 | 533.0 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| Arguments: index range | 512 × 3, float64 | 29,320.0 | 9,575.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,000.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,900.0 | 3.08× faster |
| integer operator.bitwise or | 3 elements, int64 | 469.9 | 152.3 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| negative | 3 elements | 410.1 | 132.8 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| argmin | 1,024 elements | 1,286.5 | 415.0 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 450.0 | 3.11× faster |
| array equiv | 3 elements | 1,856.0 | 594.0 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 6,715.0 | 2,140.0 | 3.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 910.0 | 290.0 | 3.14× faster |
| Output reuse: round | 8 × 3, float64 | 1,165.0 | 370.0 | 3.15× faster |
| sqrt | 3 elements | 411.3 | 129.9 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,145.0 | 990.0 | 3.18× faster |
| Array method: prod | 3 elements | 722.5 | 227.0 | 3.18× faster |
| integer operator.invert | 3 elements, int64 | 401.7 | 126.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| round | 1,024 elements | 1,731.2 | 540.1 | 3.21× faster |
| where | 1,024 elements | 2,758.9 | 859.7 | 3.21× faster |
| Array method: max | 3 elements | 702.8 | 218.6 | 3.22× faster |
| bool | scalar 3 | 275.0 | 85.5 | 3.22× faster |
| integer operator.add | 3 elements, int64 | 556.1 | 172.7 | 3.22× faster |
| random.rand | 3 elements | 669.5 | 207.0 | 3.23× faster |
| bool | scalar 1,024 | 275.0 | 85.0 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,720.0 | 3,000.0 | 3.24× faster |
| indices | 32 × 32 | 4,188.0 | 1,289.5 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: add | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,725.0 | 530.0 | 3.25× faster |
| integer operator.positive | 3 elements, int64 | 431.5 | 132.5 | 3.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,275.0 | 390.0 | 3.27× faster |
| Array method: all | 1,024 elements | 2,530.3 | 773.2 | 3.27× faster |
| eye | 32 × 32 | 1,684.5 | 514.5 | 3.27× faster |
| copy | 1,024 elements | 864.5 | 264.0 | 3.27× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,775.0 | 4,490.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| take | 1,024 elements | 4,456.0 | 1,352.5 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.0 | 3,800.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,550.0 | 4,100.0 | 3.30× faster |
| integer operator.absolute | 3 elements, int64 | 423.7 | 128.2 | 3.30× faster |
| sort | 3 elements, non-monotonic | 958.5 | 290.0 | 3.31× faster |
| frombuffer.offset | 1,024 elements | 585.5 | 177.0 | 3.31× faster |
| integer operator.add | 1,024 elements, int64 | 1,303.1 | 393.6 | 3.31× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| isneginf | 1,024 elements | 2,659.0 | 802.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,650.0 | 3,800.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,650.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,420.0 | 2,225.0 | 3.33× faster |
| isclose | 1,024 elements | 19,638.0 | 5,886.5 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| 3D vector negation | pre-existing rows | 435.7 | 130.2 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 4,200.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,100.0 | 4,200.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| 2D vector negation | pre-existing rows | 433.4 | 129.0 | 3.36× faster |
| Output reuse: divide | 8 × 3, float64 | 790.0 | 235.0 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| integer operator.subtract | 3 elements, int64 | 503.1 | 148.9 | 3.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,890.0 | 1,150.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,014.7 | 298.8 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| frombuffer.offset | 3 elements | 569.5 | 167.5 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,450.0 | 1,600.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 8,475.0 | 2,465.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,100.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| column stack | 3 elements | 2,273.0 | 659.5 | 3.45× faster |
| vstack | 1,024 elements | 3,228.0 | 936.5 | 3.45× faster |
| linspace: dtype=bool | 512 samples | 7,795.0 | 2,260.0 | 3.45× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,055.0 | 3,780.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,650.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.0 | 340.0 | 3.47× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,187.2 | 342.0 | 3.47× faster |
| moveaxis | 16 × 64 | 2,418.5 | 696.5 | 3.47× faster |
| linspace: retstep=True | 512 samples | 6,255.0 | 1,795.0 | 3.48× faster |
| unique: return counts | 512 elements | 14,420.0 | 4,130.0 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,140.3 | 326.5 | 3.49× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Array method: min | 3 elements | 698.7 | 199.6 | 3.50× faster |
| divmod | 3 elements | 1,204.8 | 343.3 | 3.51× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,430.0 | 690.0 | 3.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 465.0 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,130.0 | 320.0 | 3.53× faster |
| array equal | 3 elements | 1,529.5 | 432.5 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,121.7 | 316.7 | 3.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,950.0 | 550.0 | 3.55× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,096.4 | 308.8 | 3.55× faster |
| diag | 3 elements | 1,289.5 | 363.0 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| Array method: sum | 1,024 elements | 973.7 | 273.0 | 3.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,006.0 | 281.6 | 3.57× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 7,100.0 | 3.58× faster |
| fliplr | 1,024 elements | 437.5 | 122.0 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,475.0 | 690.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: take clip | 512 × 3, float64 | 6,095.0 | 1,690.0 | 3.61× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,345.0 | 650.0 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,036.4 | 287.1 | 3.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,240.0 | 620.0 | 3.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,160.0 | 320.0 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,785.0 | 1,870.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 4,150.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,043.1 | 286.4 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 840.0 | 230.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,100.0 | 3.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 393.5 | 107.5 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,050.0 | 285.8 | 3.67× faster |
| vstack | 3 elements | 2,469.0 | 671.0 | 3.68× faster |
| Output reuse: less equal | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Arguments: searchsorted right | 8 elements | 1,105.0 | 300.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| diag | 32 elements | 1,693.0 | 459.5 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,150.0 | 3.69× faster |
| allclose | 1,024 elements | 21,710.0 | 5,873.5 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 615.3 | 166.3 | 3.70× faster |
| eye | 2 × 2 | 1,455.0 | 393.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,700.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,078.8 | 290.8 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,940.0 | 1,330.0 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,440.0 | 2,000.0 | 3.72× faster |
| cumsum | 1,024 elements | 3,854.5 | 1,028.5 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| ptp | 1,024 elements | 3,062.0 | 815.0 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,080.0 | 1,350.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,800.0 | 3.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 810.0 | 215.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,119.1 | 296.5 | 3.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 6,700.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,600.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,850.0 | 3,400.0 | 3.78× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: index range | 8 × 3, float64 | 2,280.0 | 600.0 | 3.80× faster |
| distance | 1,024 elements | 3,266.1 | 857.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 3,800.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,300.0 | 3.82× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,380.0 | 1,670.0 | 3.82× faster |
| linspace: endpoint=False | 512 samples | 5,575.0 | 1,450.0 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 650.0 | 3.85× faster |
| moveaxis | 1 × 3 | 2,452.5 | 637.5 | 3.85× faster |
| determinant | 32 × 32 | 10,927.0 | 2,839.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,300.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: clip | 8 × 3, float64 | 2,320.0 | 600.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 3,800.0 | 3.87× faster |
| intp | scalar 1,024 | 321.5 | 83.0 | 3.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,410.0 | 880.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,300.0 | 3.88× faster |
| Array method: any | 3 elements | 1,396.0 | 359.5 | 3.88× faster |
| amax | 1,024 elements | 1,635.5 | 421.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,970.0 | 1,020.0 | 3.89× faster |
| flatnonzero | 3 elements | 1,172.5 | 301.0 | 3.90× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,870.0 | 480.0 | 3.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,770.0 | 710.0 | 3.90× faster |
| Output reuse: minimum | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| diff | 3 elements | 2,140.0 | 548.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,146.9 | 293.4 | 3.91× faster |
| trace | 32 × 32 | 1,255.0 | 321.0 | 3.91× faster |
| fliplr | 3 elements | 467.5 | 119.5 | 3.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,910.0 | 1,255.0 | 3.91× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 465.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,050.0 | 1,800.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,950.0 | 3,300.0 | 3.92× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,280.0 | 835.0 | 3.93× faster |
| intp | scalar 3 | 328.0 | 83.5 | 3.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,750.0 | 700.0 | 3.93× faster |
| int64 | scalar 3 | 332.5 | 84.5 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,104.8 | 280.4 | 3.94× faster |
| amin | 1,024 elements | 1,593.4 | 403.8 | 3.95× faster |
| int64 | scalar 1,024 | 333.5 | 84.5 | 3.95× faster |
| isposinf | 1,024 elements | 3,223.5 | 813.5 | 3.96× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 825.8 | 206.3 | 4.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,130.0 | 1,780.0 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,850.0 | 3,700.0 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,250.0 | 3,050.0 | 4.02× faster |
| positive | 1,024 elements | 865.3 | 214.9 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,080.2 | 267.6 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,033.2 | 255.6 | 4.04× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,040.1 | 257.3 | 4.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 850.0 | 210.0 | 4.05× faster |
| Output reuse: less | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,795.0 | 690.0 | 4.05× faster |
| Output reuse: take | 512 × 3, float64 | 5,935.0 | 1,465.0 | 4.05× faster |
| unique: return index | 512 elements | 16,515.0 | 4,065.0 | 4.06× faster |
| stack | 1,024 elements | 3,601.3 | 886.1 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,250.0 | 3,750.0 | 4.07× faster |
| linalg.det | 32 × 32 | 11,173.0 | 2,746.8 | 4.07× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,440.0 | 2,565.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 420.0 | 4.07× faster |
| Output reuse: equal | 8 × 3, float64 | 815.0 | 200.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 3,500.0 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 320.0 | 4.09× faster |
| integer true divide | 3 elements, int64 | 993.3 | 242.4 | 4.10× faster |
| Output reuse: not equal | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| Output reuse: greater equal | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,650.0 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,077.4 | 261.4 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: greater | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,745.0 | 1,865.0 | 4.15× faster |
| identity | 32 × 32 | 2,289.5 | 550.0 | 4.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| diff | 1,024 elements | 3,072.5 | 734.0 | 4.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,210.0 | 1,240.0 | 4.20× faster |
| ix  | 1,024 elements | 2,164.1 | 513.6 | 4.21× faster |
| identity | 2 × 2 | 1,743.0 | 412.5 | 4.23× faster |
| ravel multi index | 3 elements | 1,112.0 | 263.0 | 4.23× faster |
| trace | 1 × 3 | 1,250.0 | 295.5 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 5,000.0 | 4.26× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,050.0 | 950.0 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,070.0 | 720.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 750.0 | 4.27× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,410.0 | 330.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| take | 3 elements | 1,037.5 | 242.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| broadcast arrays | 3 elements | 1,472.5 | 340.5 | 4.32× faster |
| rad2deg | 1,024 elements | 2,063.2 | 476.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| clip | 1,024 elements | 3,106.1 | 713.9 | 4.35× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 530.0 | 4.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 4,700.0 | 4.36× faster |
| integer positive | 1,024 elements, int64 | 996.8 | 228.2 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 775.8 | 177.6 | 4.37× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 799.3 | 182.8 | 4.37× faster |
| rollaxis | 16 × 64 | 801.0 | 183.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 4,800.0 | 4.40× faster |
| broadcast arrays | 1,024 elements | 1,469.0 | 333.5 | 4.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,650.0 | 4,900.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| degrees | 1,024 elements | 2,060.3 | 465.0 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 756.3 | 169.7 | 4.46× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,535.0 | 1,690.0 | 4.46× faster |
| 2D vector addition | existing row, tuple as left operand | 791.8 | 177.5 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,700.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,900.0 | 4.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,120.0 | 1,590.0 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,600.0 | 4.48× faster |
| integer operator.negative | 3 elements, int64 | 596.3 | 133.1 | 4.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,550.0 | 2,800.0 | 4.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 792.1 | 176.7 | 4.48× faster |
| expand dims | 1,024 elements | 1,524.0 | 339.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| cross | 1,024 × 3 | 28,692.0 | 6,356.2 | 4.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 796.6 | 176.4 | 4.52× faster |
| integer divide | 3 elements, int64 | 990.1 | 219.1 | 4.52× faster |
| ix  | 3 elements | 2,394.2 | 529.7 | 4.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,350.0 | 4,500.0 | 4.52× faster |
| full like | 3 elements | 1,230.5 | 271.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 805.6 | 177.7 | 4.53× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,100.0 | 5,300.0 | 4.55× faster |
| rollaxis | 1 × 3 | 834.0 | 183.0 | 4.56× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,725.0 | 2,130.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 823.3 | 179.9 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| Output reuse: sum | 512 × 3, float64 | 8,135.0 | 1,770.0 | 4.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 4,300.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector subtraction | existing row, tuple as left operand | 834.2 | 180.3 | 4.63× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,365.0 | 2,020.0 | 4.64× faster |
| 3D vector addition | existing row, tuple as left operand | 839.2 | 180.2 | 4.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.0 | 4,400.0 | 4.66× faster |
| where | 3 elements | 1,047.4 | 224.6 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,360.0 | 1,570.0 | 4.69× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,645.0 | 6,320.0 | 4.69× faster |
| broadcast shapes | 3 elements | 1,343.5 | 285.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| expand dims | 3 elements | 1,520.0 | 322.0 | 4.72× faster |
| 2D vector addition | existing row, tuple as right operand | 838.5 | 177.3 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,150.0 | 4.74× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 3,605.0 | 760.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,500.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| all | 1,024 elements | 3,395.1 | 708.9 | 4.79× faster |
| searchsorted | 1,024 elements | 15,151.5 | 3,161.5 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 4,700.0 | 4.81× faster |
| Output reuse: stack | 8 × 3, float64 | 3,255.0 | 675.0 | 4.82× faster |
| Arguments: var correction | 512 × 3, float64 | 28,485.0 | 5,900.0 | 4.83× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,355.0 | 6,080.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: std correction | 512 × 3, float64 | 29,375.0 | 6,070.0 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 846.6 | 174.8 | 4.84× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,850.0 | 4,300.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,600.0 | 2,800.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| integer operator.positive | 1,024 elements, int64 | 980.7 | 201.2 | 4.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 4,300.0 | 4.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 4,300.0 | 4.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,500.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,545.0 | 5,795.0 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 4,100.0 | 4.93× faster |
| full | 3 elements | 980.5 | 199.0 | 4.93× faster |
| meshgrid | two 32-element vectors | 13,952.5 | 2,825.5 | 4.94× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,470.0 | 500.0 | 4.94× faster |
| broadcast to | 3 elements | 2,299.0 | 464.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,450.0 | 1,100.0 | 4.95× faster |
| 3D vector addition | existing row, tuple as right operand | 872.2 | 175.4 | 4.97× faster |
| full like | 1,024 elements | 1,514.5 | 304.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,500.0 | 300.0 | 5.00× faster |
| outer | 1,024 elements | 16,515.5 | 3,298.0 | 5.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,205.0 | 640.0 | 5.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,810.0 | 760.0 | 5.01× faster |
| matmul | 3 elements | 953.9 | 190.0 | 5.02× faster |
| vecdot | 3 elements | 846.0 | 168.5 | 5.02× faster |
| interp | 3 elements | 1,060.0 | 211.0 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 922.0 | 183.4 | 5.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,670.0 | 530.0 | 5.04× faster |
| broadcast shapes | 1,024 elements | 1,412.0 | 279.5 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 923.6 | 182.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| interp.unordered | 3 elements | 991.0 | 195.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| full | 1,024 elements | 1,301.0 | 254.0 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 905.6 | 176.3 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,970.0 | 380.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,750.0 | 1,300.0 | 5.19× faster |
| broadcast to | 1,024 elements | 2,421.5 | 466.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: std | 512 × 3, float64 | 31,275.0 | 6,010.0 | 5.20× faster |
| Arguments: unique equal nan | 512 elements | 14,480.0 | 2,755.0 | 5.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,230.0 | 610.0 | 5.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,310.0 | 435.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 1,100.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,790.0 | 710.0 | 5.34× faster |
| integer operator.true divide | 3 elements, int64 | 1,026.3 | 191.9 | 5.35× faster |
| Array protocol: repr | 1,024 int64 elements | 33,770.0 | 6,290.9 | 5.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,645.0 | 5,325.0 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: var | 512 × 3, float64 | 30,350.0 | 5,600.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,350.0 | 800.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,400.0 | 800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,330.0 | 1,150.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 927.9 | 168.1 | 5.52× faster |
| fabs | 1,024 elements | 2,584.0 | 465.5 | 5.55× faster |
| Array method: mean | 1,024 elements | 2,823.0 | 508.0 | 5.56× faster |
| stack | 3 elements | 2,775.1 | 497.6 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,630.0 | 830.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,270.0 | 585.0 | 5.59× faster |
| 2D vector cross product | pre-existing rows | 495.0 | 88.5 | 5.59× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| repeat | 1,024 elements | 7,015.0 | 1,252.5 | 5.60× faster |
| Output reuse: radians | 512 × 3, float64 | 3,030.0 | 540.0 | 5.61× faster |
| hstack | 1,024 elements | 2,746.6 | 488.6 | 5.62× faster |
| argmax | 3 elements | 1,033.5 | 183.0 | 5.65× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,320.0 | 410.0 | 5.66× faster |
| argmin | 3 elements | 1,030.0 | 182.0 | 5.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,840.0 | 855.0 | 5.66× faster |
| repeat | 3 elements | 1,104.5 | 195.0 | 5.66× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 3,400.0 | 600.0 | 5.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,575.0 | 630.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,040.0 | 1,760.0 | 5.70× faster |
| searchsorted | 3 elements | 1,141.0 | 200.0 | 5.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,575.0 | 800.0 | 5.72× faster |
| random.uniform | 3 elements | 2,072.0 | 361.0 | 5.74× faster |
| argsort | 3 elements, non-monotonic | 1,220.5 | 211.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,045.0 | 1,030.0 | 5.87× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,175.0 | 200.0 | 5.88× faster |
| sum | 1,024 elements | 1,845.1 | 313.6 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,770.0 | 12,845.0 | 5.98× faster |
| Array method: sum | 3 elements | 657.2 | 109.9 | 5.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| radians | 1,024 elements | 2,080.4 | 346.2 | 6.01× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 200.0 | 6.05× faster |
| array | 1,024 elements | 36,702.0 | 6,058.0 | 6.06× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,520.0 | 250.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,760.0 | 12,070.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: prod | 512 × 3, float64 | 6,850.0 | 1,120.0 | 6.12× faster |
| around | 3 elements | 1,144.0 | 186.0 | 6.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,860.0 | 790.0 | 6.15× faster |
| deg2rad | 1,024 elements | 2,041.8 | 330.5 | 6.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,290.0 | 10,240.0 | 6.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,290.0 | 2,150.0 | 6.18× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| array split | 1,024 elements | 7,244.0 | 1,160.5 | 6.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,465.0 | 11,240.0 | 6.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 311,400.0 | 49,560.0 | 6.28× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,250.0 | 4,000.0 | 6.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 550.0 | 6.36× faster |
| array split | 3 elements | 6,375.5 | 994.0 | 6.41× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,030.0 | 470.0 | 6.45× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,970.0 | 460.0 | 6.46× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,415.0 | 3,150.0 | 6.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| split | 1,024 elements | 8,091.0 | 1,241.0 | 6.52× faster |
| zeros like: dtype=int | 8 elements | 1,245.0 | 190.0 | 6.55× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 200.0 | 6.60× faster |
| zeros like: dtype=float | 512 elements | 1,435.0 | 215.0 | 6.67× faster |
| Array method: all | 3 elements | 1,346.1 | 201.6 | 6.68× faster |
| meshgrid | two 3-element vectors | 12,488.5 | 1,867.0 | 6.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,100.0 | 1,500.0 | 6.73× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,230.0 | 3,000.0 | 6.74× faster |
| nansum | 1,024 elements, finite/NaN | 10,365.5 | 1,536.5 | 6.75× faster |
| ravel multi index | 1,024 elements | 6,141.5 | 909.5 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 210.0 | 6.76× faster |
| split | 3 elements | 7,123.5 | 1,050.5 | 6.78× faster |
| Output reuse: mean | 512 × 3, float64 | 11,565.0 | 1,695.0 | 6.82× faster |
| operator.matmul | 3 elements | 945.0 | 138.5 | 6.82× faster |
| argwhere | 1,024 elements | 7,613.5 | 1,107.0 | 6.88× faster |
| Array method: any | 1,024 elements | 2,516.0 | 365.0 | 6.89× faster |
| Arguments: unique options | 512 elements | 33,645.0 | 4,845.0 | 6.94× faster |
| ones | 1,024 elements | 1,289.1 | 184.9 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,855.0 | 970.0 | 7.07× faster |
| Array method: mean | 3 elements | 2,488.5 | 349.0 | 7.13× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,950.0 | 3,900.0 | 7.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 2,000.0 | 7.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 3,250.0 | 450.0 | 7.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,530.0 | 350.0 | 7.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,545.0 | 4,610.0 | 7.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,080.0 | 690.0 | 7.36× faster |
| std | 1,024 elements | 12,605.5 | 1,711.5 | 7.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,310.0 | 850.0 | 7.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| prod | 3 elements | 1,378.0 | 183.0 | 7.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,500.0 | 330.0 | 7.58× faster |
| Output reuse: amax | 8 × 3, float64 | 2,500.0 | 330.0 | 7.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,550.0 | 600.0 | 7.58× faster |
| ones like | 1,024 elements | 1,855.0 | 244.5 | 7.59× faster |
| ones like | 3 elements | 1,468.0 | 193.0 | 7.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 350.0 | 7.71× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,090.0 | 270.0 | 7.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,880.0 | 1,010.0 | 7.80× faster |
| inner | 3 elements | 977.5 | 125.0 | 7.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,940.0 | 630.0 | 7.84× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,016.0 | 2,659.0 | 7.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,750.0 | 220.0 | 7.95× faster |
| zeros like | 1,024 elements | 1,539.1 | 192.9 | 7.98× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,610.5 | 3,189.5 | 8.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,800.0 | 8.06× faster |
| ones | 3 elements | 970.4 | 120.2 | 8.07× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,180.0 | 270.0 | 8.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,695.0 | 580.0 | 8.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,550.0 | 190.0 | 8.16× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,065.0 | 615.0 | 8.24× faster |
| round | 3 elements | 1,180.5 | 143.3 | 8.24× faster |
| cumsum | 3 elements | 1,400.5 | 170.0 | 8.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 350.0 | 8.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,240.0 | 390.0 | 8.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,190.0 | 260.0 | 8.42× faster |
| Arguments: interp period | 8 elements | 11,040.0 | 1,310.0 | 8.43× faster |
| isneginf | 3 elements | 1,412.5 | 167.5 | 8.43× faster |
| Output reuse: sum | 8 × 3, float64 | 2,285.0 | 270.0 | 8.46× faster |
| mean | 1,024 elements | 3,359.5 | 392.0 | 8.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,070.0 | 240.0 | 8.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,930.0 | 570.0 | 8.65× faster |
| indices | 2 × 2 | 2,921.0 | 337.0 | 8.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| nansum | 3 elements, finite/NaN | 4,582.5 | 513.5 | 8.92× faster |
| outer | 3 elements | 2,161.0 | 242.0 | 8.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| zeros like | 3 elements | 1,210.9 | 134.1 | 9.03× faster |
| clip | 3 elements | 2,207.6 | 241.9 | 9.13× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,740.0 | 190.0 | 9.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 1,800.0 | 9.22× faster |
| linspace | 1,024 elements | 6,776.0 | 734.3 | 9.23× faster |
| diagflat | 32 elements | 5,005.5 | 539.5 | 9.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,810.0 | 410.0 | 9.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,800.0 | 9.33× faster |
| hstack | 3 elements | 1,937.1 | 207.0 | 9.36× faster |
| unique: return index | 8 elements | 5,885.0 | 620.0 | 9.49× faster |
| linspace: dtype=int64 | 8 samples | 6,930.0 | 730.0 | 9.49× faster |
| any | 3 elements | 2,260.5 | 238.0 | 9.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 180.0 | 9.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,620.0 | 590.0 | 9.53× faster |
| Output reuse: prod | 8 × 3, float64 | 2,290.0 | 240.0 | 9.54× faster |
| interp.periodic | 3 elements | 11,782.0 | 1,233.5 | 9.55× faster |
| amin | 3 elements | 1,312.7 | 137.0 | 9.58× faster |
| 3D vector dot product | pre-existing rows | 841.0 | 87.6 | 9.60× faster |
| 2D vector dot product | pre-existing rows | 834.8 | 86.8 | 9.62× faster |
| dot | 3 elements | 841.4 | 87.4 | 9.63× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,455.0 | 560.0 | 9.74× faster |
| amax | 3 elements | 1,352.1 | 138.5 | 9.76× faster |
| ptp | 3 elements | 2,516.5 | 257.5 | 9.77× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,420.0 | 550.0 | 9.85× faster |
| tile | 1,024 elements | 3,491.5 | 353.5 | 9.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 1,700.0 | 9.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,220.0 | 220.0 | 10.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,200.0 | 1,600.0 | 10.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,130.0 | 210.0 | 10.14× faster |
| Output reuse: all | 8 × 3, float64 | 2,485.0 | 240.0 | 10.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,970.0 | 190.0 | 10.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,825.0 | 2,160.0 | 10.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,270.0 | 5,390.0 | 10.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 23,035.0 | 2,160.0 | 10.66× faster |
| cumprod | 3 elements | 1,570.8 | 146.7 | 10.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,490.0 | 510.0 | 10.76× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,365.0 | 5,320.0 | 10.78× faster |
| diagflat | 3 elements | 4,552.0 | 420.0 | 10.84× faster |
| sum | 3 elements | 1,434.7 | 131.9 | 10.88× faster |
| Output reuse: any | 8 × 3, float64 | 2,525.0 | 230.0 | 10.98× faster |
| linspace: dtype=float64 | 8 samples | 6,065.0 | 550.0 | 11.03× faster |
| isposinf | 3 elements | 1,839.5 | 166.5 | 11.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,160.0 | 5,440.0 | 11.06× faster |
| 2D vector squared length | pre-existing rows | 809.8 | 73.2 | 11.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 25,880.0 | 2,330.0 | 11.11× faster |
| Output reuse: all | 512 × 3, float64 | 10,215.0 | 900.0 | 11.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,890.0 | 5,380.0 | 11.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,420.0 | 210.0 | 11.52× faster |
| squared length | 3 elements | 839.0 | 72.5 | 11.57× faster |
| 3D vector squared length | pre-existing rows | 836.3 | 71.9 | 11.63× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,055.0 | 5,065.0 | 11.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,890.0 | 5,045.0 | 11.67× faster |
| unique: axis=0, return counts | 512 × 2 | 228,525.0 | 19,370.0 | 11.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,345.0 | 5,020.0 | 11.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,070.0 | 4,995.0 | 11.83× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,545.0 | 375.0 | 12.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,615.0 | 380.0 | 12.14× faster |
| linspace: dtype=bool | 8 samples | 6,550.0 | 530.0 | 12.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,465.0 | 1,480.0 | 12.48× faster |
| unique: axis=0, return index | 512 × 2 | 248,625.0 | 19,735.0 | 12.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,555.0 | 280.0 | 12.70× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,100.0 | 2,200.0 | 12.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,700.0 | 2,000.0 | 12.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,150.0 | 1,000.0 | 13.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,950.0 | 300.0 | 13.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,000.0 | 13.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,920.0 | 220.0 | 13.27× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,610.0 | 270.0 | 13.37× faster |
| linspace: retstep=True | 8 samples | 5,485.0 | 410.0 | 13.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 268,580.0 | 20,015.0 | 13.42× faster |
| mean | 3 elements | 2,959.0 | 220.5 | 13.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 1,100.0 | 13.45× faster |
| linspace: endpoint=False | 8 samples | 5,015.0 | 370.0 | 13.55× faster |
| unravel index | 1,024 elements | 15,369.5 | 1,112.5 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 1,100.0 | 13.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,640.0 | 260.0 | 14.00× faster |
| all | 3 elements | 2,092.9 | 142.7 | 14.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 1,000.0 | 14.75× faster |
| any | 1,024 elements | 3,526.0 | 239.0 | 14.75× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,050.0 | 3,970.0 | 14.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 950.0 | 15.16× faster |
| tile | 3 elements | 2,926.0 | 189.5 | 15.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,170.0 | 3,820.0 | 15.49× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,975.0 | 3,800.0 | 15.52× faster |
| 2D vector length (norm) | pre-existing rows | 1,651.1 | 106.2 | 15.55× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,965.0 | 190.0 | 15.61× faster |
| linalg.norm | 3 elements | 1,472.4 | 94.1 | 15.65× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,590.0 | 3,840.0 | 15.78× faster |
| determinant | 3 × 3 | 2,973.9 | 186.8 | 15.92× faster |
| linalg.det | 3 × 3 | 3,009.1 | 186.1 | 16.17× faster |
| distance | 3 elements | 2,314.0 | 140.8 | 16.43× faster |
| squared distance | 3 elements | 1,468.4 | 89.0 | 16.50× faster |
| random.randint | 3 elements | 5,035.5 | 305.0 | 16.51× faster |
| 3D vector length (norm) | pre-existing rows | 1,670.3 | 100.0 | 16.70× faster |
| argwhere | 3 elements | 2,571.1 | 150.5 | 17.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 3D vector squared distance | pre-existing rows | 1,610.0 | 93.2 | 17.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 300.0 | 17.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| 2D vector squared distance | pre-existing rows | 1,607.1 | 90.3 | 17.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,975.0 | 950.0 | 17.87× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,810.0 | 210.0 | 18.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 750.0 | 18.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 750.0 | 18.40× faster |
| nanmax | 3 elements, finite/NaN | 2,915.5 | 156.5 | 18.63× faster |
| 2D vector distance | pre-existing rows | 2,828.4 | 151.7 | 18.64× faster |
| Output reuse: var | 8 × 3, float64 | 12,120.0 | 650.0 | 18.65× faster |
| normalize | 3 elements | 2,459.6 | 129.7 | 18.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,640.0 | 2,960.0 | 19.14× faster |
| nanmin | 3 elements, finite/NaN | 2,956.0 | 152.0 | 19.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 800.0 | 19.50× faster |
| Output reuse: mean | 8 × 3, float64 | 5,320.0 | 270.0 | 19.70× faster |
| 3D vector normalization | pre-existing rows | 2,811.6 | 138.2 | 20.34× faster |
| Output reuse: any | 512 × 3, float64 | 9,660.0 | 470.0 | 20.55× faster |
| unique: return counts | 8 elements | 10,720.0 | 520.0 | 20.62× faster |
| roll | 1,024 elements | 9,595.0 | 465.0 | 20.63× faster |
| 2D vector normalization | pre-existing rows | 2,819.9 | 136.3 | 20.69× faster |
| roll | 3 elements | 8,586.5 | 413.0 | 20.79× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,840.0 | 2,660.0 | 20.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,750.0 | 700.0 | 21.07× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,230.0 | 2,890.0 | 21.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,800.0 | 600.0 | 21.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 700.0 | 21.43× faster |
| Output reuse: std | 8 × 3, float64 | 12,660.0 | 590.0 | 21.46× faster |
| 3D vector distance | pre-existing rows | 3,165.5 | 146.7 | 21.58× faster |
| linspace | 3 elements | 5,479.0 | 247.9 | 22.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,400.0 | 600.0 | 22.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,195.0 | 230.0 | 22.59× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,650.0 | 600.0 | 22.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,900.0 | 860.0 | 23.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,000.0 | 460.0 | 23.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: unique equal nan | 8 elements | 10,405.0 | 430.0 | 24.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 62,295.0 | 2,570.0 | 24.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,850.0 | 600.0 | 24.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,705.0 | 270.0 | 24.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,950.0 | 600.0 | 24.92× faster |
| Array protocol: contains | 3 int64 elements | 1,807.4 | 71.8 | 25.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 500.0 | 25.20× faster |
| Arguments: var correction | 8 × 3, float64 | 10,880.0 | 430.0 | 25.30× faster |
| Arguments: unique options | 8 elements | 19,200.0 | 750.0 | 25.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,605.0 | 410.0 | 25.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,230.0 | 430.0 | 26.12× faster |
| Arguments: std correction | 8 × 3, float64 | 11,375.0 | 410.0 | 27.74× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,590.0 | 400.0 | 28.97× faster |
| unique | 3 elements | 9,700.0 | 305.9 | 31.71× faster |
| isclose | 3 elements | 15,312.5 | 417.0 | 36.72× faster |
| std | 3 elements | 10,613.5 | 281.0 | 37.77× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,435.0 | 920.0 | 47.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,650.0 | 970.0 | 53.25× faster |
| unique: axis=0, return index | 8 × 2 | 34,835.0 | 630.0 | 55.29× faster |
| unique: axis=0, return counts | 8 × 2 | 41,245.0 | 640.0 | 64.45× faster |
| allclose | 3 elements | 17,263.0 | 255.0 | 67.70× faster |
| 3D vector cross product | pre-existing rows | 18,256.0 | 146.9 | 124.28× faster |
| cross | 3 elements | 18,844.0 | 140.6 | 134.03× faster |
| Array protocol: repr | 3 int64 elements | 22,381.0 | 109.0 | 205.33× faster |
| coplanar | 4 points | 24,118.0 | 70.0 | 344.54× faster |
| coplanar | 1,024 points | 1,584,229.0 | 2,157.5 | 734.29× faster |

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
