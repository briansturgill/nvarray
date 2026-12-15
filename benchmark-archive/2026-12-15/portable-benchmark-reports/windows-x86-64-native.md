# nvarray full benchmark (amd64, windows)

Measured on December 15, 2026 on Bill Windows x86-64 with MSVC and Zig 0.17.1. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:47 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1960/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,270.0 | 1,620.0 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 5,600.0 | 1.24× slower |
| 2D std reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,700.0 | 31,500.0 | 1.23× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,342.5 | 24,749.5 | 1.22× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,030.0 | 21,740.0 | 1.14× slower |
| less equal **NumPy wins** | 1,024 elements | 734.4 | 810.5 | 1.10× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,590.0 | 8,240.0 | 1.09× slower |
| not equal **NumPy wins** | 1,024 elements | 740.2 | 800.3 | 1.08× slower |
| log **NumPy wins** | 1,024 elements | 5,518.0 | 5,956.5 | 1.08× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,805.0 | 19,145.0 | 1.08× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 20,195.0 | 21,665.0 | 1.07× slower |
| equal **NumPy wins** | 1,024 elements | 749.4 | 802.9 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,615.8 | 2,792.7 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 1,035.6 | 1,105.3 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 2,000.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 3,700.0 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 79,560.0 | 82,760.0 | 1.04× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 3,500.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,600.0 | 1.03× slower |
| less **NumPy wins** | 1,024 elements | 747.1 | 767.3 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,850.0 | 10,110.0 | 1.03× slower |
| true divide **NumPy wins** | 1,024 elements | 1,007.4 | 1,033.9 | 1.03× slower |
| greater **NumPy wins** | 1,024 elements | 748.2 | 767.0 | 1.03× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 7,750.0 | 7,930.0 | 1.02× slower |
| log10 **NumPy wins** | 1,024 elements | 5,870.5 | 6,006.5 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 76,705.0 | 78,435.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 92.0 | 94.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 94.0 | 1.02× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,240.0 | 8,370.0 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 710.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| greater equal **NumPy wins** | 1,024 elements | 759.3 | 767.4 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,573.0 | 6,621.0 | 1.01× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 3,500.0 | same speed |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,800.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 50.5 | 50.5 | same speed |
| random.rand | 1,024 elements | 6,892.5 | 6,891.5 | 1.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 3,550.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 10,600.0 | 1.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 5,000.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 100.9 | 98.8 | 1.02× faster |
| Output reuse: not equal | 512 × 3, float64 | 890.0 | 870.0 | 1.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 3,600.0 | 1.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,631.0 | 23,898.5 | 1.03× faster |
| arctan | 1,024 elements | 5,852.0 | 5,672.5 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 52.0 | 50.3 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,350.0 | 10,000.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,700.0 | 13,200.0 | 1.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 87,855.0 | 84,435.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 8,700.0 | 1.05× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 855.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 10,000.0 | 1.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,420.0 | 22,050.0 | 1.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,600.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,435.0 | 8,870.0 | 1.06× faster |
| log1p | 1,024 elements | 7,416.5 | 6,946.5 | 1.07× faster |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 850.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,265.0 | 6,770.0 | 1.07× faster |
| divmod | 1,024 elements | 14,453.5 | 13,457.0 | 1.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,305.0 | 78,435.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,030.0 | 8,355.0 | 1.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 3,500.0 | 1.09× faster |
| Output reuse: equal | 512 × 3, float64 | 925.0 | 850.0 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 14,500.0 | 13,300.0 | 1.09× faster |
| hypot | 1,024 elements | 5,332.0 | 4,841.7 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 264.9 | 237.5 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 590.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 324.8 | 290.1 | 1.12× faster |
| interp | 1,024 elements | 7,674.5 | 6,808.0 | 1.13× faster |
| Array method: tolist | 3 elements | 143.5 | 126.7 | 1.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 1,500.0 | 1.13× faster |
| integer divmod | 1,024 elements, int64 | 8,808.8 | 7,763.1 | 1.13× faster |
| vecdot | 1,024 elements | 894.0 | 787.5 | 1.14× faster |
| floor divide | 1,024 elements | 15,127.5 | 13,307.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,516.0 | 76,331.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,632.0 | 58,718.0 | 1.15× faster |
| operator.divmod | 1,024 elements | 9,396.7 | 8,156.9 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 8,900.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,473.0 | 15,074.0 | 1.16× faster |
| logical not | 1,024 elements | 1,215.0 | 1,037.8 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,400.0 | 1.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,200.0 | 2,710.0 | 1.18× faster |
| integer equal | 1,024 elements, int64 | 760.9 | 643.6 | 1.18× faster |
| exp | 1,024 elements | 5,629.0 | 4,756.5 | 1.18× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,118.0 | 64,282.5 | 1.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 900.0 | 760.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 3,700.0 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 769.6 | 646.4 | 1.19× faster |
| integer less | 1,024 elements, int64 | 789.4 | 661.4 | 1.19× faster |
| Output reuse: power | 512 × 3, float64 | 26,200.0 | 21,930.0 | 1.19× faster |
| Array method: transpose | 3 elements | 263.0 | 219.5 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,490.0 | 1,240.0 | 1.20× faster |
| copysign | 1,024 elements | 2,624.0 | 2,182.0 | 1.20× faster |
| expm1 | 1,024 elements | 6,097.0 | 5,041.0 | 1.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 760.0 | 1.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,910.0 | 7,360.0 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,700.0 | 4,700.0 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 4,700.0 | 1.21× faster |
| Output reuse: exp | 512 × 3, float64 | 7,780.0 | 6,405.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.0 | 166.0 | 1.22× faster |
| left shift | 1,024 elements | 1,665.1 | 1,366.1 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 4,100.0 | 1.22× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,893.5 | 45,800.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 264.5 | 216.5 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 520.0 | 1.23× faster |
| integer greater equal | 1,024 elements, int64 | 795.8 | 645.7 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,300.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,175.0 | 10,680.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 5,100.0 | 1.24× faster |
| integer less equal | 1,024 elements, int64 | 795.3 | 643.8 | 1.24× faster |
| isfinite | 1,024 elements | 952.0 | 768.0 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,295.0 | 10,680.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,150.0 | 8,950.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 820.0 | 655.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,540.0 | 1,230.0 | 1.25× faster |
| logical and | 1,024 elements | 1,619.9 | 1,291.2 | 1.25× faster |
| integer greater | 1,024 elements, int64 | 808.1 | 643.3 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,900.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,800.0 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,575.0 | 2,020.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 4,000.0 | 1.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,120.0 | 4,795.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,600.0 | 8,300.0 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,800.0 | 20,200.0 | 1.28× faster |
| power | 1,024 elements | 17,904.0 | 14,002.0 | 1.28× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 8,600.0 | 1.28× faster |
| integer operator.not equal | 1,024 elements, int64 | 803.4 | 628.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,100.0 | 19,600.0 | 1.28× faster |
| maximum | 1,024 elements | 854.1 | 666.6 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 18,550.0 | 1.28× faster |
| pow | 1,024 elements | 17,966.5 | 13,987.0 | 1.28× faster |
| operator.left shift | 1,024 elements | 1,748.2 | 1,360.2 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,100.0 | 1.29× faster |
| random.uniform | 1,024 elements | 8,977.0 | 6,955.5 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 7,900.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,400.0 | 18,100.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,150.0 | 19,450.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,700.0 | 1.30× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 8,700.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 3,800.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,700.0 | 19,700.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 167.5 | 128.0 | 1.31× faster |
| bincount | 1,024 elements | 1,485.5 | 1,134.0 | 1.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,670.0 | 21,085.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,800.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,200.0 | 19,900.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 824.0 | 625.6 | 1.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,860.0 | 4,440.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 6,400.0 | 4,800.0 | 1.33× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 9,450.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,000.0 | 1.33× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 1,670.0 | 1.34× faster |
| Output reuse: cos | 512 × 3, float64 | 4,505.0 | 3,370.0 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| Output reuse: ceil | 512 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| fmax | 1,024 elements | 876.0 | 653.5 | 1.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 3,700.0 | 1.35× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 370.0 | 1.35× faster |
| fmin.different | 1,024 elements | 814.0 | 600.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,450.0 | 7,700.0 | 1.36× faster |
| rint | 1,024 elements | 737.5 | 542.0 | 1.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 853.4 | 626.9 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,300.0 | 8,300.0 | 1.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,275.0 | 3,135.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 1,555.0 | 1,140.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 7,400.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,400.0 | 8,350.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,100.0 | 1.37× faster |
| Output reuse: sin | 512 × 3, float64 | 4,850.0 | 3,550.0 | 1.37× faster |
| integer operator.equal | 1,024 elements, int64 | 856.7 | 625.7 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,500.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,000.0 | 5,100.0 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| count nonzero | 1,024 elements | 1,030.0 | 748.5 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 1,170.0 | 850.0 | 1.38× faster |
| minimum | 1,024 elements | 847.1 | 613.3 | 1.38× faster |
| arctan2 | 1,024 elements | 13,887.0 | 10,047.5 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 505.0 | 365.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,600.0 | 8,350.0 | 1.39× faster |
| fmin | 1,024 elements | 889.5 | 639.5 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,115.0 | 800.0 | 1.39× faster |
| floor | 1,024 elements | 707.8 | 507.6 | 1.39× faster |
| integer operator.greater | 1,024 elements, int64 | 874.6 | 626.4 | 1.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,995.0 | 17,845.0 | 1.40× faster |
| Output reuse: rint | 512 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,510.0 | 4,610.0 | 1.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 894.8 | 629.9 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 4,500.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 3,300.0 | 1.42× faster |
| ceil | 1,024 elements | 720.2 | 504.5 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,500.0 | 1.43× faster |
| iterable | 1,024 elements | 120.0 | 84.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 4,400.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 3,700.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,350.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,950.0 | 14,550.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 3,050.0 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,160.0 | 2,190.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 223.5 | 154.7 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,185.0 | 4,280.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,250.0 | 14,700.0 | 1.45× faster |
| iterable | 3 elements | 121.0 | 83.5 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: tan | 512 × 3, float64 | 6,245.0 | 4,280.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,300.0 | 13,900.0 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,500.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 3,000.0 | 1.47× faster |
| right shift | 1,024 elements | 2,056.3 | 1,399.0 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 676.4 | 459.8 | 1.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 3,600.0 | 1.47× faster |
| fromiter | 1,024 elements | 17,292.5 | 11,740.0 | 1.47× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 970.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 2,400.0 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,500.0 | 15,150.0 | 1.49× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 3,900.0 | 1.49× faster |
| trunc | 1,024 elements | 740.0 | 497.5 | 1.49× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 840.0 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 13,400.0 | 1.49× faster |
| sqrt | 1,024 elements | 1,125.6 | 751.1 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,400.0 | 1.50× faster |
| float64 | scalar 1,024 | 134.5 | 89.5 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 8,640.0 | 5,720.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,800.0 | 13,100.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 4,100.0 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 7,799.2 | 5,156.3 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,850.0 | 1,880.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,600.0 | 14,900.0 | 1.52× faster |
| float64 | scalar 3 | 133.5 | 88.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,750.0 | 15,650.0 | 1.52× faster |
| round.decimals | 1,024 elements | 4,147.5 | 2,731.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 3,950.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,750.0 | 5,100.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,500.0 | 15,450.0 | 1.52× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 11,700.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 4,000.0 | 1.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,190.0 | 780.0 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,450.0 | 2,900.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 3,400.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,700.0 | 14,050.0 | 1.54× faster |
| around.decimals | 1,024 elements | 4,185.5 | 2,708.5 | 1.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,200.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 8,282.4 | 5,356.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 3,800.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 4,700.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 4,277.9 | 2,745.2 | 1.56× faster |
| operator.right shift | 1,024 elements | 2,165.9 | 1,388.7 | 1.56× faster |
| power | 3 elements | 496.7 | 318.1 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,800.0 | 13,300.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| pow | 3 elements | 497.6 | 316.6 | 1.57× faster |
| Array method: reshape | 3 elements | 222.6 | 141.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 3,750.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,280.0 | 810.0 | 1.58× faster |
| random.seed | seed value | 1,400.5 | 885.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 4,800.0 | 1.58× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,400.0 | 1.58× faster |
| random.randint | 1,024 elements | 11,775.0 | 7,432.5 | 1.58× faster |
| log2 | 1,024 elements | 8,924.0 | 5,630.0 | 1.59× faster |
| sqrt out | 512 elements | 920.0 | 580.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| integer operator.negative | 1,024 elements, int64 | 713.4 | 449.1 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 1,430.0 | 900.0 | 1.59× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 730.0 | 1.59× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,600.0 | 11,700.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 300.5 | 189.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 10,050.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,050.0 | 3,800.0 | 1.59× faster |
| atleast 1d | 3 elements | 301.0 | 188.5 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,550.0 | 970.0 | 1.60× faster |
| sinh | 1,024 elements | 8,411.5 | 5,258.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,930.0 | 7,440.0 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,430.0 | 890.0 | 1.61× faster |
| Output reuse: stack | 512 × 3, float64 | 7,010.0 | 4,360.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 3,900.0 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,740.0 | 2,300.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 275.0 | 169.0 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 274.5 | 168.5 | 1.63× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,010.0 | 7,980.0 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,750.0 | 2,300.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,800.0 | 18,250.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,705.0 | 1,650.0 | 1.64× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Array method: prod | 1,024 elements | 1,789.5 | 1,090.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,250.0 | 3,800.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| subtract | 3 elements | 438.7 | 266.6 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| integer maximum | 1,024 elements, int64 | 820.4 | 496.6 | 1.65× faster |
| remainder | 3 elements | 478.4 | 289.5 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,100.0 | 18,200.0 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,000.0 | 13,900.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,650.0 | 15,500.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,900.0 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Array method: ravel | 3 elements | 153.0 | 92.4 | 1.66× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,350.0 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 820.4 | 493.7 | 1.66× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,090.0 | 3,655.0 | 1.67× faster |
| where(condition): 1d | 8 elements | 400.0 | 240.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Array method: ravel | 1,024 elements | 153.9 | 92.3 | 1.67× faster |
| arange | 1,024 elements | 776.6 | 465.4 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,200.0 | 15,700.0 | 1.67× faster |
| add | 3 elements | 442.1 | 264.9 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 14,300.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,250.0 | 17,500.0 | 1.67× faster |
| mod | 3 elements | 478.4 | 286.2 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,250.0 | 15,100.0 | 1.67× faster |
| logical xor | 1,024 elements | 2,165.2 | 1,294.8 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,150.0 | 18,000.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 560.0 | 1.68× faster |
| trunc | 3 elements | 394.0 | 234.5 | 1.68× faster |
| integer divide | 1,024 elements, int64 | 2,676.0 | 1,592.2 | 1.68× faster |
| multiply | 3 elements | 435.7 | 258.2 | 1.69× faster |
| bitwise or | 1,024 elements | 1,125.3 | 665.9 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,900.0 | 10,000.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,500.0 | 17,400.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 730.0 | 430.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,100.0 | 16,550.0 | 1.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,620.0 | 14,465.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 3,700.0 | 1.70× faster |
| flip | 3 elements | 464.0 | 272.5 | 1.70× faster |
| flip | 1,024 elements | 464.5 | 272.5 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,200.0 | 13,000.0 | 1.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,675.0 | 14,430.0 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 23,600.0 | 13,800.0 | 1.71× faster |
| frombuffer | 1,024 elements | 284.0 | 166.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,050.0 | 15,200.0 | 1.71× faster |
| bitwise and | 1,024 elements | 1,169.0 | 682.1 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| frombuffer | 3 elements | 287.5 | 167.0 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,150.0 | 11,700.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,050.0 | 2,350.0 | 1.72× faster |
| var | 1,024 elements | 10,618.5 | 6,153.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 1,170.2 | 677.7 | 1.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| add | 1,024 elements | 824.2 | 476.6 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 3,700.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,047.1 | 605.3 | 1.73× faster |
| expm1 | 3 elements | 393.0 | 226.5 | 1.74× faster |
| diagonal | 32 × 32 | 693.5 | 399.5 | 1.74× faster |
| diagonal | 1 × 3 | 678.0 | 390.5 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| Arguments: transpose axes | 512 × 3, float64 | 505.0 | 290.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,600.0 | 12,400.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,465.2 | 837.8 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,600.0 | 15,200.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,000.0 | 13,700.0 | 1.75× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,450.0 | 3,100.0 | 1.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,565.0 | 890.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 2,700.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,800.0 | 5,000.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,350.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,900.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,016.5 | 2,276.6 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 5,100.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,575.0 | 2,590.0 | 1.77× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,590.0 | 900.0 | 1.77× faster |
| true divide | 3 elements | 426.8 | 241.5 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,598.8 | 3,730.8 | 1.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,715.0 | 14,515.0 | 1.77× faster |
| copysign | 3 elements | 431.5 | 243.5 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,150.0 | 2,900.0 | 1.78× faster |
| logical or | 1,024 elements | 1,602.5 | 901.3 | 1.78× faster |
| negative | 1,024 elements | 664.0 | 372.4 | 1.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 2,200.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 2,700.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 295.0 | 1.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,300.0 | 7,950.0 | 1.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,200.0 | 13,450.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| unique | 1,024 elements | 13,526.0 | 7,503.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,950.0 | 3,300.0 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 560.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,050.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,600.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 1,060.1 | 584.6 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,605.0 | 6,945.0 | 1.81× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,138.2 | 626.5 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| isinf | 1,024 elements | 921.0 | 505.5 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,650.0 | 14,600.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 580.0 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 420.6 | 229.7 | 1.83× faster |
| nvarray | 3 elements | 192.3 | 105.0 | 1.83× faster |
| floor divide | 3 elements | 483.7 | 264.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,400.0 | 2,400.0 | 1.83× faster |
| in-place power | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| cos | 1,024 elements | 4,153.0 | 2,257.1 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| sign | 1,024 elements | 1,499.7 | 813.8 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 3,567.0 | 1,929.5 | 1.85× faster |
| fabs | 3 elements | 385.5 | 208.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| empty like | 3 elements | 332.5 | 179.5 | 1.85× faster |
| sin | 1,024 elements | 4,103.7 | 2,211.8 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,000.0 | 16,700.0 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 3,200.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 50,489.5 | 27,077.5 | 1.86× faster |
| var | 3 elements | 9,044.5 | 4,847.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,120.0 | 600.0 | 1.87× faster |
| ndim | 1,024 elements | 199.0 | 106.5 | 1.87× faster |
| fromiter | 3 elements | 617.0 | 330.0 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 730.0 | 390.0 | 1.87× faster |
| ndim | 3 elements | 200.5 | 107.0 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 850.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,300.0 | 6,000.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,300.0 | 6,000.0 | 1.88× faster |
| fmin | 3 elements | 460.0 | 244.0 | 1.89× faster |
| zeros | 1,024 elements | 345.0 | 182.9 | 1.89× faster |
| zeros | 3 elements | 203.8 | 108.0 | 1.89× faster |
| fmax | 3 elements | 460.5 | 244.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,700.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| empty | 3 elements | 200.7 | 105.8 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,735.0 | 6,700.0 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,960.0 | 1,555.0 | 1.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,090.0 | 14,230.0 | 1.90× faster |
| abs | 1,024 elements | 707.2 | 371.1 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 31,450.0 | 16,500.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,640.0 | 860.0 | 1.91× faster |
| squeeze | 1 × 3 | 374.0 | 196.0 | 1.91× faster |
| Array method: max | 1,024 elements | 924.7 | 484.6 | 1.91× faster |
| divide | 3 elements | 428.5 | 224.5 | 1.91× faster |
| multiply | 1,024 elements | 826.6 | 433.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,088.6 | 569.6 | 1.91× faster |
| sinh | 3 elements | 409.0 | 214.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 3,500.0 | 1.91× faster |
| subtract | 1,024 elements | 830.8 | 433.9 | 1.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,130.0 | 590.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,600.0 | 1.92× faster |
| concatenate | 3 elements | 776.0 | 404.0 | 1.92× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,710.0 | 890.0 | 1.92× faster |
| square | 3 elements | 404.5 | 210.5 | 1.92× faster |
| Output reuse: take | 8 × 3, float64 | 1,730.0 | 900.0 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 260.0 | 1.92× faster |
| integer remainder | 1,024 elements, int64 | 7,839.0 | 4,073.3 | 1.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,694.9 | 1,399.9 | 1.93× faster |
| normalize | 1,024 elements | 3,045.9 | 1,581.6 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,000.0 | 13,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 2,700.0 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,837.9 | 4,068.6 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| integer mod | 1,024 elements, int64 | 7,835.8 | 4,057.6 | 1.93× faster |
| fmin.different | 3 elements | 421.0 | 218.0 | 1.93× faster |
| exp | 3 elements | 381.5 | 197.0 | 1.94× faster |
| absolute | 1,024 elements | 765.2 | 395.1 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 3,300.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,950.0 | 1,000.0 | 1.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| operator.xor | 1,024 elements | 1,284.7 | 657.0 | 1.96× faster |
| array equal | 1,024 elements | 1,944.5 | 993.0 | 1.96× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| isscalar | 1,024 elements | 611.0 | 311.0 | 1.96× faster |
| log1p | 3 elements | 397.0 | 202.0 | 1.97× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 305.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 3,550.0 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 390.0 | 1.97× faster |
| log | 3 elements | 395.0 | 200.0 | 1.97× faster |
| in-place mod | 1,024 elements | 8,500.0 | 4,300.0 | 1.98× faster |
| size | 1,024 elements | 247.5 | 125.0 | 1.98× faster |
| size | 3 elements | 248.5 | 125.5 | 1.98× faster |
| log10 | 3 elements | 389.5 | 196.5 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,330.0 | 1,175.0 | 1.98× faster |
| atleast 2d | 3 elements | 552.0 | 277.5 | 1.99× faster |
| Array method: min | 1,024 elements | 930.0 | 467.3 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 460.7 | 230.7 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 400.0 | 2.00× faster |
| atleast 2d | 1,024 elements | 554.0 | 277.0 | 2.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,050.0 | 2,020.0 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 457.8 | 227.3 | 2.01× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,555.0 | 11,185.0 | 2.02× faster |
| remainder | 1,024 elements | 14,929.5 | 7,391.7 | 2.02× faster |
| mod | 1,024 elements | 15,003.5 | 7,404.3 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,900.0 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,700.0 | 8,700.0 | 2.03× faster |
| log2 | 3 elements | 412.0 | 202.5 | 2.03× faster |
| arcsin | 3 elements | 403.0 | 198.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,800.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 2,834.1 | 1,391.5 | 2.04× faster |
| arctan | 3 elements | 393.5 | 193.0 | 2.04× faster |
| isscalar | 3 elements | 628.0 | 308.0 | 2.04× faster |
| rint | 3 elements | 392.5 | 192.5 | 2.04× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 510.0 | 2.04× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| sin out | 8 elements | 500.0 | 245.0 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.0 | 690.0 | 2.04× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,150.0 | 2,520.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,525.0 | 1,230.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,820.0 | 2,345.0 | 2.06× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 350.0 | 2.06× faster |
| rad2deg | 3 elements | 382.1 | 185.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,360.0 | 660.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 5,544.7 | 2,684.0 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| nvarray | 1,024 elements | 330.3 | 159.2 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,530.0 | 2,660.0 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,850.0 | 8,100.0 | 2.08× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| empty like | 1,024 elements | 379.5 | 182.0 | 2.09× faster |
| concatenate | 1,024 elements | 1,309.0 | 627.5 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,250.0 | 2.09× faster |
| array | 3 elements | 373.1 | 178.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 3,000.0 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,092.3 | 519.7 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 195.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 2,750.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,750.0 | 3,200.0 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,750.0 | 2.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| radians | 3 elements | 377.8 | 178.3 | 2.12× faster |
| bincount | 3 elements | 415.0 | 195.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| degrees | 3 elements | 381.2 | 179.3 | 2.13× faster |
| isnan | 1,024 elements | 867.0 | 407.5 | 2.13× faster |
| 3D vector addition | pre-existing rows | 485.5 | 227.9 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,300.0 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 3,000.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,430.0 | 670.0 | 2.13× faster |
| 2D vector component-wise multiplication | pre-existing rows | 481.6 | 225.5 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 510.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 2,900.0 | 2.14× faster |
| sin out | 512 elements | 3,400.0 | 1,590.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,250.0 | 9,000.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,500.0 | 10,050.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| arcsinh | 3 elements | 415.0 | 193.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,600.0 | 2.15× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,400.0 | 650.0 | 2.15× faster |
| deg2rad | 3 elements | 388.1 | 180.1 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D vector addition | pre-existing rows | 486.9 | 225.6 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,490.0 | 690.0 | 2.16× faster |
| logical xor | 3 elements | 449.2 | 207.8 | 2.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 185.0 | 2.16× faster |
| prod | 1,024 elements | 2,570.0 | 1,188.5 | 2.16× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,950.0 | 900.0 | 2.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,950.0 | 900.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 520.0 | 240.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 7,400.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 432.1 | 196.6 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| matmul | 1,024 elements | 1,012.3 | 458.9 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,850.0 | 9,900.0 | 2.21× faster |
| array equiv | 1,024 elements | 2,438.0 | 1,103.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 3,100.0 | 2.21× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,260.0 | 570.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| where(condition): 2d | 512 × 2 | 6,160.0 | 2,785.0 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| tan | 1,024 elements | 6,588.4 | 2,975.3 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 2,700.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Array method: copy | 3 elements | 292.2 | 131.4 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,900.0 | 13,400.0 | 2.23× faster |
| Array method: flatten | 3 elements | 293.7 | 131.5 | 2.23× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,430.0 | 640.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,050.0 | 13,400.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,300.0 | 13,500.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 720.0 | 2.25× faster |
| dot | 1,024 elements | 848.2 | 376.9 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,450.0 | 13,500.0 | 2.26× faster |
| bitwise invert | 1,024 elements | 1,012.9 | 448.7 | 2.26× faster |
| invert | 1,024 elements | 1,017.2 | 450.2 | 2.26× faster |
| integer multiply | 1,024 elements, int64 | 1,154.7 | 510.6 | 2.26× faster |
| empty | 1,024 elements | 246.3 | 108.9 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| bitwise not | 1,024 elements | 1,021.3 | 449.6 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,750.0 | 12,200.0 | 2.27× faster |
| right shift | 3 elements | 432.8 | 190.2 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 180.0 | 2.28× faster |
| logical or | 3 elements | 460.5 | 201.9 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,850.0 | 810.0 | 2.28× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| signbit | 3 elements | 393.5 | 172.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| sqrt out | 8 elements | 460.0 | 200.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,580.0 | 1,990.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,100.0 | 12,200.0 | 2.30× faster |
| minimum | 3 elements | 458.9 | 199.2 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| argmax | 1,024 elements | 1,278.5 | 554.0 | 2.31× faster |
| isfinite | 3 elements | 397.0 | 172.0 | 2.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 7,050.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,600.0 | 12,800.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,750.0 | 9,400.0 | 2.31× faster |
| square | 1,024 elements | 769.0 | 331.5 | 2.32× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,700.0 | 2.32× faster |
| isinf | 3 elements | 383.5 | 165.0 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,350.0 | 2,300.0 | 2.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,550.0 | 13,115.0 | 2.33× faster |
| left shift | 3 elements | 431.9 | 185.4 | 2.33× faster |
| cumprod | 1,024 elements | 5,129.2 | 2,198.6 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| bitwise and | 3 elements | 431.3 | 184.8 | 2.33× faster |
| array split | 1,024 elements | 6,721.5 | 2,879.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 450.1 | 192.5 | 2.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,155.9 | 494.1 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,850.0 | 2,500.0 | 2.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 320.0 | 2.34× faster |
| signbit | 1,024 elements | 899.0 | 383.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| isnan | 3 elements | 390.0 | 164.5 | 2.37× faster |
| operator.matmul | 1,024 elements | 939.0 | 396.0 | 2.37× faster |
| integer mod | 3 elements, int64 | 431.2 | 181.8 | 2.37× faster |
| integer not equal | 3 elements, int64 | 421.3 | 177.6 | 2.37× faster |
| integer less equal | 3 elements, int64 | 421.6 | 177.7 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 444.8 | 187.4 | 2.37× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 720.0 | 2.38× faster |
| integer less | 3 elements, int64 | 422.2 | 177.7 | 2.38× faster |
| integer remainder | 3 elements, int64 | 431.9 | 181.5 | 2.38× faster |
| integer power | 3 elements, int64 | 414.2 | 174.0 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 419.7 | 176.3 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| equal | 3 elements | 449.3 | 188.6 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,112.6 | 886.7 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,114.9 | 886.0 | 2.39× faster |
| bitwise xor | 3 elements | 429.8 | 180.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| hypot | 3 elements | 440.7 | 184.3 | 2.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,600.0 | 8,600.0 | 2.40× faster |
| Output reuse: amax | 512 × 3, float64 | 14,930.0 | 6,230.0 | 2.40× faster |
| arctan2 | 3 elements | 474.3 | 197.7 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| integer greater | 3 elements, int64 | 423.0 | 176.1 | 2.40× faster |
| not equal | 3 elements | 457.7 | 190.4 | 2.40× faster |
| bitwise or | 3 elements | 445.5 | 185.1 | 2.41× faster |
| integer operator.invert | 1,024 elements, int64 | 1,049.3 | 435.9 | 2.41× faster |
| less equal | 3 elements | 447.5 | 185.7 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,050.0 | 850.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer equal | 3 elements, int64 | 424.9 | 176.1 | 2.41× faster |
| integer pow | 3 elements, int64 | 419.5 | 173.8 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,450.0 | 600.0 | 2.42× faster |
| less | 3 elements | 457.0 | 189.1 | 2.42× faster |
| column stack | 1,024 elements | 3,456.0 | 1,428.5 | 2.42× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 620.0 | 2.42× faster |
| Array method: astype | 3 elements | 392.7 | 162.3 | 2.42× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 380.0 | 2.42× faster |
| split | 1,024 elements | 7,161.0 | 2,957.0 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,730.0 | 1,540.0 | 2.42× faster |
| floor | 3 elements | 391.2 | 161.4 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,250.0 | 2.42× faster |
| greater equal | 3 elements | 454.0 | 187.2 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| greater | 3 elements | 453.4 | 186.6 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,300.0 | 2.43× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 320.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 44,200.0 | 18,100.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,650.0 | 1,900.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| around.decimals | 3 elements | 2,725.5 | 1,106.5 | 2.46× faster |
| round.decimals | 3 elements | 2,792.0 | 1,131.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,800.0 | 2.47× faster |
| Array method: astype | 1,024 elements | 1,111.8 | 449.5 | 2.47× faster |
| Arguments: searchsorted right | 512 elements | 1,065.0 | 430.0 | 2.48× faster |
| arange | 3 elements | 428.1 | 172.1 | 2.49× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| ceil | 3 elements | 391.3 | 157.0 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 363.0 | 145.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| sin | 3 elements | 385.1 | 153.2 | 2.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,030.0 | 1,200.0 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| tan | 3 elements | 408.4 | 161.3 | 2.53× faster |
| Output reuse: amin | 512 × 3, float64 | 15,140.0 | 5,965.0 | 2.54× faster |
| integer add | 3 elements, int64 | 447.1 | 175.7 | 2.54× faster |
| array split | 3 elements | 5,919.5 | 2,326.0 | 2.54× faster |
| copy | 3 elements | 513.0 | 201.5 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,226.7 | 873.4 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: round | 8 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| maximum | 3 elements | 457.0 | 179.2 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,900.0 | 2,300.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| integer divmod | 3 elements, int64 | 1,043.1 | 404.7 | 2.58× faster |
| integer multiply | 3 elements, int64 | 446.2 | 172.9 | 2.58× faster |
| cos | 3 elements | 387.8 | 150.1 | 2.58× faster |
| inner | 1,024 elements | 1,047.5 | 405.0 | 2.59× faster |
| operator.floordiv | 3 elements | 506.1 | 195.6 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 21,500.0 | 8,300.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 21,000.0 | 8,100.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 410.5 | 157.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,045.0 | 400.0 | 2.61× faster |
| squared length | 1,024 elements | 892.0 | 341.1 | 2.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,640.0 | 1,390.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,900.0 | 2.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| operator.divmod | 3 elements | 1,188.3 | 453.3 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 2,000.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| nanmax | 1,024 elements, finite/NaN | 3,181.0 | 1,211.5 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 2,700.0 | 2.63× faster |
| squared distance | 1,024 elements | 1,860.9 | 707.0 | 2.63× faster |
| operator.right shift | 3 elements | 483.7 | 183.7 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| transpose | 1 × 3 | 390.5 | 148.0 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| result type | 3 elements | 206.9 | 78.3 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,850.0 | 2.65× faster |
| linspace: dtype=bool | 512 samples | 6,920.0 | 2,610.0 | 2.65× faster |
| logical and | 3 elements | 455.8 | 171.8 | 2.65× faster |
| integer subtract | 3 elements, int64 | 456.3 | 171.8 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 1,900.0 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,450.0 | 4,300.0 | 2.66× faster |
| result type | 1,024 elements | 209.5 | 78.6 | 2.67× faster |
| arccos | 3 elements | 416.9 | 156.4 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| transpose | 16 × 64 | 402.5 | 150.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| split | 3 elements | 6,238.0 | 2,326.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,750.0 | 2.69× faster |
| integer operator.less equal | 3 elements, int64 | 469.6 | 174.8 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,000.0 | 2,600.0 | 2.69× faster |
| nonzero | 3 elements | 577.0 | 213.5 | 2.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,981.0 | 11,449.5 | 2.71× faster |
| shape | 3 elements | 233.0 | 86.0 | 2.71× faster |
| Arguments: interp period | 512 elements | 20,470.0 | 7,555.0 | 2.71× faster |
| bitwise not | 3 elements | 385.2 | 142.1 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 473.5 | 174.2 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,236.5 | 1,189.5 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 220.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,850.0 | 5,800.0 | 2.73× faster |
| shape | 1,024 elements | 232.5 | 85.0 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,200.0 | 1,900.0 | 2.74× faster |
| Array method: copy | 1,024 elements | 550.8 | 201.1 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Array method: flatten | 1,024 elements | 550.9 | 199.4 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 650.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| linspace: dtype=float64 | 512 samples | 6,060.0 | 2,185.0 | 2.77× faster |
| diff | 1,024 elements | 2,665.0 | 960.5 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,300.0 | 2.78× faster |
| invert | 3 elements | 381.1 | 136.7 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 5,400.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 526.5 | 187.2 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,370.1 | 486.5 | 2.82× faster |
| Array protocol: iter | 1,024 int64 elements | 31,311.0 | 11,095.5 | 2.82× faster |
| bitwise invert | 3 elements | 383.9 | 136.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| positive | 3 elements | 386.4 | 136.8 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 453.6 | 160.3 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 350.0 | 2.86× faster |
| Array protocol: contains | 1,024 int64 elements | 2,196.1 | 768.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,065.0 | 1,070.0 | 2.86× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,800.0 | 5,500.0 | 2.87× faster |
| unravel index | 3 elements | 901.0 | 313.5 | 2.87× faster |
| integer positive | 3 elements, int64 | 384.9 | 133.9 | 2.87× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 27,600.0 | 9,600.0 | 2.88× faster |
| nonzero | 1,024 elements | 4,487.0 | 1,559.0 | 2.88× faster |
| interp.unordered | 1,024 elements | 37,258.5 | 12,921.5 | 2.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,195.0 | 760.0 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 469.5 | 162.1 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 463.6 | 159.9 | 2.90× faster |
| sign | 3 elements | 394.1 | 135.9 | 2.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,775.0 | 4,740.0 | 2.91× faster |
| operator.left shift | 3 elements | 488.7 | 168.1 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| count nonzero | 3 elements | 321.0 | 110.0 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 465.5 | 159.5 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 465.4 | 159.3 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,400.0 | 3,900.0 | 2.92× faster |
| reshape | 1,024 elements | 706.0 | 241.5 | 2.92× faster |
| integer maximum | 3 elements, int64 | 425.4 | 145.2 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.1 | 158.4 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,300.0 | 2.93× faster |
| logical not | 3 elements | 391.3 | 133.4 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.not equal | 3 elements, int64 | 468.5 | 158.4 | 2.96× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 225.0 | 2.98× faster |
| operator.xor | 3 elements | 490.0 | 164.5 | 2.98× faster |
| integer minimum | 3 elements, int64 | 425.4 | 142.6 | 2.98× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 28,400.0 | 9,500.0 | 2.99× faster |
| indices | 32 × 32 | 3,862.0 | 1,291.0 | 2.99× faster |
| absolute | 3 elements | 398.4 | 133.1 | 2.99× faster |
| linspace: retstep=True | 512 samples | 5,480.0 | 1,830.0 | 2.99× faster |
| integer operator.bitwise or | 3 elements, int64 | 474.0 | 158.2 | 3.00× faster |
| integer negative | 3 elements, int64 | 405.7 | 135.4 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,485.0 | 1,160.0 | 3.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,640.0 | 2,210.0 | 3.00× faster |
| around | 1,024 elements | 1,704.0 | 564.5 | 3.02× faster |
| integer operator.add | 3 elements, int64 | 455.8 | 150.9 | 3.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 2,100.0 | 3.02× faster |
| copy | 1,024 elements | 841.0 | 277.5 | 3.03× faster |
| Array method: prod | 3 elements | 681.5 | 224.5 | 3.04× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,200.0 | 2,700.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,000.0 | 3.04× faster |
| flatnonzero | 1,024 elements | 4,879.5 | 1,603.5 | 3.04× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,160.0 | 3,010.0 | 3.04× faster |
| integer abs | 3 elements, int64 | 395.3 | 129.6 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| where | 1,024 elements | 2,232.3 | 729.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 225.0 | 3.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,075.0 | 350.0 | 3.07× faster |
| integer add | 1,024 elements, int64 | 1,143.8 | 372.3 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 3,800.0 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,850.0 | 1,900.0 | 3.08× faster |
| round | 1,024 elements | 1,499.4 | 485.4 | 3.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,950.0 | 1,600.0 | 3.09× faster |
| integer operator.multiply | 3 elements, int64 | 466.7 | 150.7 | 3.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| arccos | 1,024 elements | 6,404.6 | 2,063.3 | 3.10× faster |
| unique: return counts | 512 elements | 14,715.0 | 4,730.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| argmin | 1,024 elements | 1,288.0 | 412.0 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 725.0 | 3.13× faster |
| linspace: dtype=int64 | 512 samples | 7,650.0 | 2,440.0 | 3.14× faster |
| integer absolute | 3 elements, int64 | 406.7 | 129.6 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,250.0 | 3,900.0 | 3.14× faster |
| reshape | 3 elements | 707.0 | 225.0 | 3.14× faster |
| abs | 3 elements | 397.5 | 126.4 | 3.14× faster |
| integer operator.subtract | 3 elements, int64 | 508.6 | 161.7 | 3.15× faster |
| isneginf | 1,024 elements | 2,496.0 | 793.5 | 3.15× faster |
| Arguments: index range | 512 × 3, float64 | 28,760.0 | 9,140.0 | 3.15× faster |
| negative | 3 elements | 399.4 | 126.8 | 3.15× faster |
| sqrt | 3 elements | 384.8 | 121.3 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| integer subtract | 1,024 elements, int64 | 1,197.1 | 374.7 | 3.19× faster |
| take | 1,024 elements | 4,279.0 | 1,338.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 2,085.0 | 650.0 | 3.21× faster |
| bool | scalar 3 | 274.5 | 85.5 | 3.21× faster |
| array equal | 3 elements | 1,360.0 | 423.5 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,900.0 | 4,950.0 | 3.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,000.0 | 310.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,200.0 | 4,400.0 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,970.0 | 920.0 | 3.23× faster |
| vstack | 1,024 elements | 3,059.0 | 946.5 | 3.23× faster |
| Output reuse: argmin | 8 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 946.0 | 291.5 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,300.0 | 4,400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,450.0 | 1,060.0 | 3.25× faster |
| bool | scalar 1,024 | 274.5 | 84.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 619.5 | 189.5 | 3.27× faster |
| frombuffer.offset | 3 elements | 617.0 | 188.5 | 3.27× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,360.0 | 720.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,750.0 | 4,800.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,750.0 | 4,800.0 | 3.28× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| fliplr | 1,024 elements | 396.0 | 120.5 | 3.29× faster |
| integer operator.positive | 3 elements, int64 | 410.3 | 124.7 | 3.29× faster |
| linspace: endpoint=False | 512 samples | 4,870.0 | 1,480.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,650.0 | 4,450.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,275.0 | 690.0 | 3.30× faster |
| arcsinh | 1,024 elements | 18,060.0 | 5,474.5 | 3.30× faster |
| isclose | 1,024 elements | 18,433.0 | 5,587.0 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,150.0 | 3.30× faster |
| diag | 32 elements | 1,506.5 | 455.0 | 3.31× faster |
| random.rand | 3 elements | 649.0 | 196.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| fliplr | 3 elements | 396.0 | 119.0 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 368.0 | 110.5 | 3.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 300.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| integer operator.negative | 3 elements, int64 | 412.9 | 123.8 | 3.34× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,570.0 | 770.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| Array method: all | 1,024 elements | 2,564.3 | 767.2 | 3.34× faster |
| 2D vector unary plus | pre-existing rows | 403.3 | 120.6 | 3.34× faster |
| integer operator.add | 1,024 elements, int64 | 1,199.8 | 358.3 | 3.35× faster |
| 2D vector absolute value | pre-existing rows | 415.3 | 123.9 | 3.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,475.0 | 2,230.0 | 3.35× faster |
| 3D vector unary plus | pre-existing rows | 405.8 | 120.9 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,100.0 | 3.36× faster |
| Output reuse: stack | 8 × 3, float64 | 2,520.0 | 750.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| 3D vector absolute value | pre-existing rows | 418.4 | 124.3 | 3.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,930.0 | 870.0 | 3.37× faster |
| diag | 3 elements | 1,132.0 | 335.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,100.0 | 3.38× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,590.0 | 7,850.0 | 3.39× faster |
| broadcast arrays | 3 elements | 1,237.0 | 365.0 | 3.39× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,580.0 | 760.0 | 3.39× faster |
| moveaxis | 1 × 3 | 2,236.5 | 658.0 | 3.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: sum | 512 × 3, float64 | 7,040.0 | 2,070.0 | 3.40× faster |
| integer operator.invert | 3 elements, int64 | 410.3 | 120.5 | 3.40× faster |
| Array method: min | 3 elements | 699.5 | 204.8 | 3.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,800.0 | 4,900.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,200.0 | 350.0 | 3.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,150.0 | 1,500.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,800.0 | 4,600.0 | 3.43× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.0 | 200.0 | 3.45× faster |
| eye | 32 × 32 | 1,681.0 | 487.0 | 3.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,250.0 | 650.0 | 3.46× faster |
| distance | 1,024 elements | 2,644.8 | 763.0 | 3.47× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 850.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,900.0 | 3.47× faster |
| column stack | 3 elements | 2,175.0 | 625.0 | 3.48× faster |
| Array method: max | 3 elements | 712.1 | 204.2 | 3.49× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,920.0 | 1,980.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,850.0 | 4,800.0 | 3.51× faster |
| broadcast arrays | 1,024 elements | 1,308.0 | 371.5 | 3.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 690.0 | 3.52× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| Array method: sum | 1,024 elements | 974.9 | 276.1 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 29,350.0 | 8,300.0 | 3.54× faster |
| Arguments: index range | 8 × 3, float64 | 2,270.0 | 640.0 | 3.55× faster |
| array equiv | 3 elements | 1,877.5 | 529.0 | 3.55× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 450.0 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,750.0 | 4,700.0 | 3.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| integer operator.absolute | 3 elements, int64 | 422.7 | 117.6 | 3.59× faster |
| moveaxis | 16 × 64 | 2,289.0 | 635.5 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,050.0 | 3,900.0 | 3.60× faster |
| ptp | 1,024 elements | 2,912.5 | 807.0 | 3.61× faster |
| outer | 1,024 elements | 15,893.0 | 4,401.0 | 3.61× faster |
| vstack | 3 elements | 2,406.0 | 666.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,000.0 | 4,700.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,310.0 | 1,190.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| diff | 3 elements | 1,936.0 | 533.0 | 3.63× faster |
| intp | scalar 1,024 | 304.0 | 83.5 | 3.64× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,750.0 | 480.0 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 919.1 | 251.8 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,700.0 | 4,300.0 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 938.2 | 256.5 | 3.66× faster |
| unique: return index | 512 elements | 17,445.0 | 4,750.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,500.0 | 4,200.0 | 3.69× faster |
| allclose | 1,024 elements | 20,462.5 | 5,541.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,600.0 | 3.69× faster |
| stack | 1,024 elements | 2,930.6 | 792.4 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,350.0 | 3,600.0 | 3.71× faster |
| 2D vector negation | pre-existing rows | 408.8 | 110.2 | 3.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,500.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 952.5 | 256.3 | 3.72× faster |
| flatnonzero | 3 elements | 1,089.0 | 293.0 | 3.72× faster |
| cumsum | 1,024 elements | 3,827.5 | 1,029.0 | 3.72× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 966.0 | 259.6 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,450.0 | 2,000.0 | 3.73× faster |
| isposinf | 1,024 elements | 3,017.0 | 809.0 | 3.73× faster |
| trace | 32 × 32 | 1,195.5 | 320.5 | 3.73× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 29,900.0 | 8,000.0 | 3.74× faster |
| 3D vector negation | pre-existing rows | 414.1 | 110.7 | 3.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| intp | scalar 3 | 307.5 | 82.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 934.0 | 249.0 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 587.1 | 156.3 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 958.1 | 254.8 | 3.76× faster |
| divmod | 3 elements | 1,158.2 | 307.9 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,555.0 | 1,210.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,695.0 | 3,370.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| int64 | scalar 1,024 | 306.5 | 81.0 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 968.1 | 255.8 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,900.0 | 4,450.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,000.0 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,420.0 | 900.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| rollaxis | 16 × 64 | 713.0 | 187.5 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 994.7 | 261.2 | 3.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,390.0 | 890.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,100.0 | 3,700.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 961.0 | 251.0 | 3.83× faster |
| rollaxis | 1 × 3 | 707.0 | 184.5 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,008.1 | 263.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 993.3 | 259.0 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,070.0 | 800.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,850.0 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| amax | 1,024 elements | 1,528.2 | 396.9 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 994.5 | 256.1 | 3.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,955.0 | 2,035.0 | 3.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,318.7 | 337.1 | 3.91× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,605.0 | 410.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,100.0 | 3,600.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| determinant | 32 × 32 | 10,939.0 | 2,780.5 | 3.93× faster |
| eye | 2 × 2 | 1,458.0 | 370.5 | 3.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,370.0 | 1,110.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,640.0 | 670.0 | 3.94× faster |
| broadcast to | 3 elements | 2,243.5 | 568.0 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,900.0 | 2,000.0 | 3.95× faster |
| clip | 1,024 elements | 2,669.5 | 673.4 | 3.96× faster |
| int64 | scalar 3 | 319.5 | 80.5 | 3.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,390.0 | 350.0 | 3.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,600.0 | 4,150.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,850.0 | 4,200.0 | 4.01× faster |
| trace | 1 × 3 | 1,173.0 | 292.0 | 4.02× faster |
| linalg.det | 32 × 32 | 11,239.0 | 2,792.7 | 4.02× faster |
| Array method: any | 3 elements | 1,610.0 | 398.0 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,036.9 | 256.3 | 4.05× faster |
| ravel multi index | 3 elements | 1,043.5 | 257.5 | 4.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| Arguments: take clip | 512 × 3, float64 | 6,060.0 | 1,490.0 | 4.07× faster |
| take | 3 elements | 977.5 | 240.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.0 | 650.0 | 4.08× faster |
| meshgrid | two 32-element vectors | 12,796.0 | 3,124.5 | 4.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 946.1 | 230.7 | 4.10× faster |
| positive | 1,024 elements | 820.7 | 200.1 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,000.0 | 3,900.0 | 4.10× faster |
| Output reuse: take | 512 × 3, float64 | 5,920.0 | 1,440.0 | 4.11× faster |
| amin | 1,024 elements | 1,554.2 | 377.9 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,056.0 | 256.6 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,530.0 | 1,100.0 | 4.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,730.0 | 420.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,550.0 | 4.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,600.0 | 5,700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 1,160.0 | 280.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 615.0 | 4.18× faster |
| ix  | 1,024 elements | 2,089.7 | 499.2 | 4.19× faster |
| identity | 32 × 32 | 2,282.5 | 544.5 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,094.0 | 260.8 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,095.9 | 260.8 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,285.0 | 1,730.0 | 4.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,260.0 | 1,010.0 | 4.22× faster |
| cross | 1,024 × 3 | 25,617.5 | 6,067.5 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 310.0 | 4.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,330.0 | 550.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| ix  | 3 elements | 2,063.3 | 483.0 | 4.27× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,800.0 | 5,800.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,980.0 | 1,620.0 | 4.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 744.0 | 172.3 | 4.32× faster |
| identity | 2 × 2 | 1,754.5 | 406.0 | 4.32× faster |
| searchsorted | 1,024 elements | 15,049.5 | 3,480.5 | 4.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,290.0 | 2,145.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 749.5 | 173.0 | 4.33× faster |
| full like | 3 elements | 1,139.5 | 263.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 742.2 | 171.3 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| full | 3 elements | 853.5 | 196.5 | 4.34× faster |
| expand dims | 3 elements | 1,422.5 | 327.5 | 4.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,300.0 | 1,450.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 758.8 | 174.2 | 4.36× faster |
| 2D vector addition | existing row, tuple as right operand | 753.5 | 172.8 | 4.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,000.0 | 3,200.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 320.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,150.0 | 3,000.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,432.0 | 326.5 | 4.39× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,785.0 | 1,770.0 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 777.8 | 176.6 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| degrees | 1,024 elements | 1,997.0 | 450.7 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 772.7 | 174.1 | 4.44× faster |
| rad2deg | 1,024 elements | 1,994.7 | 449.1 | 4.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 23,600.0 | 5,300.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as left operand | 795.4 | 177.6 | 4.48× faster |
| stack | 3 elements | 2,244.0 | 500.8 | 4.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,390.0 | 310.0 | 4.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 789.7 | 176.1 | 4.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,065.0 | 460.0 | 4.49× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,900.0 | 5,100.0 | 4.49× faster |
| 3D vector addition | existing row, tuple as right operand | 782.8 | 174.2 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,650.0 | 1,700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.0 | 1,700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,850.0 | 5,300.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 25,250.0 | 5,600.0 | 4.51× faster |
| broadcast to | 1,024 elements | 2,338.0 | 518.5 | 4.51× faster |
| 3D vector addition | existing row, tuple as left operand | 788.5 | 174.5 | 4.52× faster |
| Output reuse: mean | 512 × 3, float64 | 9,900.0 | 2,180.0 | 4.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,775.0 | 390.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,600.0 | 5,400.0 | 4.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 1,600.0 | 4.56× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,100.0 | 460.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 1,300.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,800.0 | 5,400.0 | 4.59× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,000.0 | 5,000.0 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 27,920.0 | 6,060.0 | 4.61× faster |
| integer positive | 1,024 elements, int64 | 907.6 | 196.8 | 4.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,000.0 | 5,200.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| Output reuse: std | 512 × 3, float64 | 28,965.0 | 6,260.0 | 4.63× faster |
| vecdot | 3 elements | 766.0 | 165.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,150.0 | 5,200.0 | 4.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,700.0 | 2,300.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,050.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,345.0 | 1,570.0 | 4.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,800.0 | 5,300.0 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 783.5 | 167.3 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 1,600.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 3D vector subtraction | existing row, tuple as right operand | 833.9 | 177.5 | 4.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,840.0 | 5,915.0 | 4.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 830.0 | 176.3 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| broadcast shapes | 1,024 elements | 1,311.5 | 278.0 | 4.72× faster |
| broadcast shapes | 3 elements | 1,311.5 | 277.0 | 4.73× faster |
| full like | 1,024 elements | 1,441.0 | 304.0 | 4.74× faster |
| Arguments: std correction | 512 × 3, float64 | 28,855.0 | 6,060.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| Arguments: var correction | 512 × 3, float64 | 28,050.0 | 5,850.0 | 4.79× faster |
| all | 1,024 elements | 3,237.4 | 674.4 | 4.80× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 825.3 | 171.7 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| integer divide | 3 elements, int64 | 976.9 | 202.7 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 830.4 | 172.2 | 4.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,105.0 | 6,030.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,490.0 | 5,875.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| matmul | 3 elements | 886.4 | 182.3 | 4.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,580.0 | 530.0 | 4.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,350.0 | 5,000.0 | 4.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,400.0 | 5,000.0 | 4.88× faster |
| integer operator.positive | 1,024 elements, int64 | 918.0 | 188.1 | 4.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,400.0 | 1,925.0 | 4.88× faster |
| interp.unordered | 3 elements | 972.0 | 199.0 | 4.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 24,450.0 | 5,000.0 | 4.89× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,035.0 | 5,935.0 | 4.89× faster |
| repeat | 3 elements | 979.5 | 200.0 | 4.90× faster |
| full | 1,024 elements | 1,171.0 | 238.5 | 4.91× faster |
| searchsorted | 3 elements | 976.5 | 198.5 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| interp | 3 elements | 1,007.5 | 204.5 | 4.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,755.0 | 1,980.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,700.0 | 4,800.0 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,210.0 | 650.0 | 4.94× faster |
| integer true divide | 3 elements, int64 | 1,115.7 | 223.2 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 24,000.0 | 4,800.0 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,350.0 | 670.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,200.0 | 4,800.0 | 5.04× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,700.0 | 4,500.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| hstack | 1,024 elements | 2,256.5 | 444.1 | 5.08× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,940.0 | 380.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 25,800.0 | 5,000.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,190.0 | 615.0 | 5.19× faster |
| Array method: mean | 1,024 elements | 2,667.0 | 511.0 | 5.22× faster |
| where | 3 elements | 969.9 | 185.4 | 5.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,250.0 | 620.0 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 31,865.0 | 6,053.8 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| array | 1,024 elements | 35,016.0 | 6,582.6 | 5.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,560.0 | 480.0 | 5.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,930.0 | 1,110.0 | 5.34× faster |
| Arguments: unique equal nan | 512 elements | 13,585.0 | 2,530.0 | 5.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,250.0 | 600.0 | 5.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,030.0 | 190.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| fabs | 1,024 elements | 2,456.0 | 451.5 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| meshgrid | two 3-element vectors | 11,210.0 | 2,052.5 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,650.0 | 1,400.0 | 5.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,085.0 | 560.0 | 5.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,860.0 | 13,745.0 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 895.8 | 162.2 | 5.52× faster |
| argmin | 3 elements | 1,012.0 | 183.0 | 5.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 770.0 | 5.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 620.0 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,130.0 | 740.0 | 5.58× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,560.0 | 1,880.0 | 5.62× faster |
| argmax | 3 elements | 1,031.0 | 183.0 | 5.63× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,470.0 | 260.0 | 5.65× faster |
| Output reuse: prod | 512 × 3, float64 | 6,165.0 | 1,090.0 | 5.66× faster |
| integer operator.true divide | 3 elements, int64 | 1,061.2 | 187.2 | 5.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,060.0 | 710.0 | 5.72× faster |
| repeat | 1,024 elements | 6,605.0 | 1,154.0 | 5.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 650.0 | 5.85× faster |
| argsort | 3 elements, non-monotonic | 1,260.5 | 213.5 | 5.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,345.0 | 12,900.0 | 5.92× faster |
| sum | 1,024 elements | 1,663.9 | 281.1 | 5.92× faster |
| 2D vector cross product | pre-existing rows | 469.8 | 78.7 | 5.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,105.0 | 3,200.0 | 5.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| ravel multi index | 1,024 elements | 5,937.0 | 986.5 | 6.02× faster |
| Array method: sum | 3 elements | 682.4 | 111.6 | 6.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,945.0 | 480.0 | 6.14× faster |
| around | 3 elements | 1,195.5 | 194.5 | 6.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 700.0 | 6.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,855.0 | 1,920.0 | 6.17× faster |
| radians | 1,024 elements | 2,002.0 | 322.3 | 6.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,990.0 | 480.0 | 6.23× faster |
| zeros like: dtype=bool | 8 elements | 1,185.0 | 190.0 | 6.24× faster |
| Array method: mean | 3 elements | 2,346.0 | 372.5 | 6.30× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,510.0 | 1,030.0 | 6.32× faster |
| deg2rad | 1,024 elements | 2,002.4 | 315.5 | 6.35× faster |
| zeros like: dtype=bool | 512 elements | 1,270.0 | 200.0 | 6.35× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 340.0 | 6.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 73,385.0 | 11,510.0 | 6.38× faster |
| std | 1,024 elements | 11,484.0 | 1,798.5 | 6.39× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,030.0 | 1,100.0 | 6.39× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,640.0 | 5,520.0 | 6.46× faster |
| argwhere | 1,024 elements | 7,072.9 | 1,094.3 | 6.46× faster |
| Output reuse: amin | 8 × 3, float64 | 2,140.0 | 330.0 | 6.48× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 195.0 | 6.51× faster |
| zeros like: dtype=float | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,800.0 | 1,500.0 | 6.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 76,805.0 | 11,710.0 | 6.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,630.0 | 550.0 | 6.60× faster |
| zeros like: dtype=float | 8 elements | 1,195.0 | 180.0 | 6.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,100.0 | 3,600.0 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,000.0 | 740.0 | 6.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 61,800.0 | 9,100.0 | 6.79× faster |
| Array method: all | 3 elements | 1,405.4 | 206.5 | 6.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,925.0 | 2,770.0 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 600.0 | 6.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 2,600.0 | 6.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,780.0 | 260.0 | 6.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,010.0 | 290.0 | 6.93× faster |
| ones like | 3 elements | 1,290.0 | 186.0 | 6.94× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 62,500.0 | 9,000.0 | 6.94× faster |
| operator.matmul | 3 elements | 921.0 | 132.5 | 6.95× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 210.0 | 6.95× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,995.0 | 850.0 | 7.05× faster |
| ones like | 1,024 elements | 1,660.0 | 235.0 | 7.06× faster |
| Arguments: unique options | 512 elements | 32,890.0 | 4,650.0 | 7.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,460.0 | 630.0 | 7.08× faster |
| ones | 1,024 elements | 1,252.6 | 176.4 | 7.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,890.0 | 400.0 | 7.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,920.0 | 265.0 | 7.25× faster |
| Array method: any | 1,024 elements | 2,894.5 | 396.5 | 7.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 17,550.0 | 2,400.0 | 7.31× faster |
| indices | 2 × 2 | 2,448.0 | 334.5 | 7.32× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,840.0 | 250.0 | 7.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 440.0 | 7.36× faster |
| Output reuse: prod | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 450.0 | 7.44× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,640.0 | 220.0 | 7.45× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,150.0 | 3,500.0 | 7.47× faster |
| prod | 3 elements | 1,445.0 | 193.0 | 7.49× faster |
| inner | 3 elements | 910.5 | 121.5 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,550.0 | 340.0 | 7.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 190.0 | 7.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,775.0 | 1,020.0 | 7.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,200.0 | 550.0 | 7.64× faster |
| Arguments: interp period | 8 elements | 10,705.0 | 1,400.0 | 7.65× faster |
| nansum | 1,024 elements, finite/NaN | 10,401.5 | 1,359.5 | 7.65× faster |
| cumsum | 3 elements | 1,362.0 | 176.0 | 7.74× faster |
| round | 3 elements | 1,085.3 | 139.7 | 7.77× faster |
| zeros like | 1,024 elements | 1,442.8 | 185.3 | 7.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,540.0 | 710.0 | 7.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,390.0 | 690.0 | 7.81× faster |
| isneginf | 3 elements | 1,369.5 | 174.0 | 7.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 400.0 | 7.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean | 1,024 elements | 3,189.5 | 397.5 | 8.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,010.0 | 250.0 | 8.04× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,390.0 | 660.0 | 8.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| linspace: dtype=int64 | 8 samples | 6,050.0 | 730.0 | 8.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 340,630.0 | 40,855.0 | 8.34× faster |
| ones | 3 elements | 940.5 | 112.7 | 8.35× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,050.0 | 240.0 | 8.54× faster |
| linspace | 1,024 elements | 5,971.0 | 697.6 | 8.56× faster |
| random.uniform | 3 elements | 2,026.0 | 236.5 | 8.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,670.0 | 660.0 | 8.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 190.0 | 8.63× faster |
| hstack | 3 elements | 1,617.5 | 187.0 | 8.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| interp.periodic | 3 elements | 10,184.5 | 1,174.0 | 8.68× faster |
| tile | 1,024 elements | 3,135.5 | 359.0 | 8.73× faster |
| clip | 3 elements | 2,027.8 | 232.1 | 8.74× faster |
| linspace: dtype=float64 | 8 samples | 5,250.0 | 600.0 | 8.75× faster |
| dot | 3 elements | 694.2 | 79.2 | 8.77× faster |
| outer | 3 elements | 2,105.0 | 239.0 | 8.81× faster |
| diagflat | 32 elements | 4,713.0 | 531.0 | 8.88× faster |
| 3D vector dot product | pre-existing rows | 700.1 | 78.4 | 8.93× faster |
| 2D vector dot product | pre-existing rows | 696.7 | 77.7 | 8.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| any | 3 elements | 2,240.5 | 242.0 | 9.26× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,960.0 | 640.0 | 9.31× faster |
| zeros like | 3 elements | 1,161.1 | 124.0 | 9.36× faster |
| Output reuse: any | 8 × 3, float64 | 2,180.0 | 230.0 | 9.48× faster |
| squared length | 3 elements | 770.5 | 80.1 | 9.62× faster |
| linspace: endpoint=False | 8 samples | 4,330.0 | 450.0 | 9.62× faster |
| 3D vector squared length | pre-existing rows | 778.6 | 80.6 | 9.66× faster |
| ptp | 3 elements | 2,430.0 | 250.0 | 9.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 170.0 | 9.76× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,860.0 | 600.0 | 9.77× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,860.0 | 190.0 | 9.79× faster |
| amin | 3 elements | 1,269.0 | 129.1 | 9.83× faster |
| linspace: dtype=bool | 8 samples | 5,670.0 | 575.0 | 9.86× faster |
| amax | 3 elements | 1,290.0 | 130.4 | 9.89× faster |
| diagflat | 3 elements | 4,186.0 | 418.5 | 10.00× faster |
| cumprod | 3 elements | 1,556.0 | 154.4 | 10.08× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,030.0 | 200.0 | 10.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,875.0 | 575.0 | 10.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,125.0 | 1,920.0 | 10.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,845.0 | 1,880.0 | 10.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,765.0 | 1,960.0 | 10.59× faster |
| nansum | 3 elements, finite/NaN | 4,252.0 | 399.0 | 10.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 9,600.0 | 900.0 | 10.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,275.0 | 5,625.0 | 10.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,585.0 | 1,545.0 | 10.73× faster |
| sum | 3 elements | 1,331.8 | 123.9 | 10.75× faster |
| isposinf | 3 elements | 1,789.0 | 166.0 | 10.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,285.0 | 5,660.0 | 10.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,500.0 | 1,800.0 | 10.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,180.0 | 200.0 | 10.90× faster |
| linspace: retstep=True | 8 samples | 4,805.0 | 440.0 | 10.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,460.0 | 5,555.0 | 11.06× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,700.0 | 5,530.0 | 11.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,165.0 | 5,385.0 | 11.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,165.0 | 370.0 | 11.26× faster |
| 2D vector squared length | pre-existing rows | 769.3 | 67.5 | 11.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,280.0 | 5,375.0 | 11.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,230.0 | 370.0 | 11.43× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,885.0 | 5,410.0 | 11.44× faster |
| mean | 3 elements | 2,590.5 | 222.5 | 11.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,300.0 | 1,300.0 | 11.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,250.0 | 1,700.0 | 11.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,600.0 | 1,300.0 | 12.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,520.0 | 210.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,750.0 | 1,300.0 | 12.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,435.0 | 270.0 | 12.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,300.0 | 1,200.0 | 12.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,455.0 | 270.0 | 12.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,700.0 | 1,300.0 | 12.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 69,610.0 | 5,350.0 | 13.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 19,600.0 | 1,500.0 | 13.07× faster |
| unique: axis=0, return counts | 512 × 2 | 250,480.0 | 19,075.0 | 13.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,700.0 | 1,250.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,700.0 | 1,250.0 | 13.36× faster |
| tile | 3 elements | 2,587.0 | 191.5 | 13.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,500.0 | 1,200.0 | 13.75× faster |
| roll | 1,024 elements | 7,148.5 | 519.5 | 13.76× faster |
| unravel index | 1,024 elements | 14,811.5 | 1,076.0 | 13.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 20,850.0 | 1,500.0 | 13.90× faster |
| unique: axis=0, return index | 512 × 2 | 267,170.0 | 19,070.0 | 14.01× faster |
| argwhere | 3 elements | 2,239.3 | 156.1 | 14.35× faster |
| distance | 3 elements | 1,944.5 | 135.2 | 14.38× faster |
| unique: return index | 8 elements | 9,830.0 | 680.0 | 14.46× faster |
| 3D vector distance | pre-existing rows | 1,937.2 | 134.0 | 14.46× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,850.0 | 4,400.0 | 14.74× faster |
| 3D vector length (norm) | pre-existing rows | 1,317.3 | 88.9 | 14.82× faster |
| linalg.norm | 3 elements | 1,326.6 | 89.4 | 14.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| all | 3 elements | 1,961.7 | 131.6 | 14.91× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 298,205.0 | 19,980.0 | 14.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 65,345.0 | 4,370.0 | 14.95× faster |
| 2D vector distance | pre-existing rows | 1,947.0 | 129.5 | 15.03× faster |
| 2D vector length (norm) | pre-existing rows | 1,327.0 | 88.0 | 15.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,265.0 | 1,010.0 | 15.11× faster |
| squared distance | 3 elements | 1,270.4 | 83.9 | 15.14× faster |
| 3D vector squared distance | pre-existing rows | 1,278.1 | 84.2 | 15.18× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,815.0 | 250.0 | 15.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| 2D vector squared distance | pre-existing rows | 1,263.8 | 80.7 | 15.66× faster |
| Output reuse: mean | 8 × 3, float64 | 4,240.0 | 270.0 | 15.70× faster |
| random.randint | 3 elements | 4,549.5 | 286.0 | 15.91× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,865.0 | 180.0 | 15.92× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,925.0 | 4,130.0 | 15.96× faster |
| determinant | 3 × 3 | 2,937.9 | 183.3 | 16.03× faster |
| linalg.det | 3 × 3 | 2,958.3 | 183.6 | 16.11× faster |
| roll | 3 elements | 6,401.0 | 397.0 | 16.12× faster |
| any | 1,024 elements | 3,914.5 | 241.5 | 16.21× faster |
| Output reuse: var | 8 × 3, float64 | 10,505.0 | 620.0 | 16.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,460.0 | 200.0 | 17.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,600.0 | 900.0 | 17.33× faster |
| nanmax | 3 elements, finite/NaN | 2,753.0 | 156.5 | 17.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 75,055.0 | 4,170.0 | 18.00× faster |
| nanmin | 3 elements, finite/NaN | 2,826.5 | 156.5 | 18.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,300.0 | 900.0 | 18.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,450.0 | 900.0 | 18.28× faster |
| normalize | 3 elements | 2,209.7 | 120.3 | 18.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| unique: return counts | 8 elements | 10,915.0 | 590.0 | 18.50× faster |
| 3D vector normalization | pre-existing rows | 2,205.1 | 117.7 | 18.73× faster |
| Output reuse: any | 512 × 3, float64 | 9,075.0 | 470.0 | 19.31× faster |
| Output reuse: std | 8 × 3, float64 | 11,080.0 | 570.0 | 19.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 800.0 | 19.50× faster |
| 2D vector normalization | pre-existing rows | 2,278.4 | 115.8 | 19.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,800.0 | 800.0 | 19.75× faster |
| linspace | 3 elements | 4,726.4 | 238.0 | 19.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,395.0 | 270.0 | 19.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,000.0 | 900.0 | 20.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,480.0 | 220.0 | 20.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,450.0 | 600.0 | 20.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,520.0 | 2,845.0 | 20.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,755.0 | 2,730.0 | 21.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,585.0 | 970.0 | 21.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,140.0 | 2,780.0 | 21.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,600.0 | 600.0 | 22.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,600.0 | 600.0 | 22.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,600.0 | 600.0 | 22.67× faster |
| Arguments: unique equal nan | 8 elements | 9,750.0 | 430.0 | 22.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,600.0 | 550.0 | 22.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,900.0 | 600.0 | 23.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,100.0 | 600.0 | 23.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,710.0 | 450.0 | 23.80× faster |
| Array protocol: contains | 3 int64 elements | 1,662.1 | 67.3 | 24.70× faster |
| Arguments: unique options | 8 elements | 18,900.0 | 760.0 | 24.87× faster |
| Arguments: var correction | 8 × 3, float64 | 10,750.0 | 430.0 | 25.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,290.0 | 450.0 | 25.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 64,795.0 | 2,560.0 | 25.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,895.0 | 410.0 | 26.57× faster |
| Arguments: std correction | 8 × 3, float64 | 10,940.0 | 410.0 | 26.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,325.0 | 410.0 | 27.62× faster |
| unique | 3 elements | 7,300.0 | 258.8 | 28.21× faster |
| isclose | 3 elements | 14,289.5 | 428.0 | 33.39× faster |
| std | 3 elements | 9,746.0 | 285.5 | 34.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,045.0 | 920.0 | 44.61× faster |
| unique: axis=0, return index | 8 × 2 | 36,075.0 | 730.0 | 49.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,345.0 | 880.0 | 54.94× faster |
| unique: axis=0, return counts | 8 × 2 | 37,735.0 | 640.0 | 58.96× faster |
| allclose | 3 elements | 16,179.5 | 266.0 | 60.83× faster |
| cross | 3 elements | 16,537.5 | 132.6 | 124.72× faster |
| 3D vector cross product | pre-existing rows | 16,909.5 | 127.5 | 132.62× faster |
| Array protocol: repr | 3 int64 elements | 20,877.0 | 102.9 | 202.89× faster |
| coplanar | 4 points | 21,795.5 | 67.5 | 322.90× faster |
| coplanar | 1,024 points | 1,351,552.5 | 2,136.0 | 632.75× faster |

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
