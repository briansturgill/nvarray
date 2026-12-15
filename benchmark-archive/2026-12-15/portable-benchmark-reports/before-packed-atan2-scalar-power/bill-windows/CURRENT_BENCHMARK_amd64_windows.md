# nvarray full benchmark (amd64, windows)

**2026-12-15 13:28 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1969/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,330.0 | 1,700.0 | 1.28× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 21,507.5 | 25,440.0 | 1.18× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,180.0 | 20,085.0 | 1.10× slower |
| log10 **NumPy wins** | 1,024 elements | 6,724.5 | 7,385.0 | 1.10× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 3,900.0 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 976.3 | 1,056.2 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 995.8 | 1,072.0 | 1.08× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 740.0 | 795.0 | 1.07× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,530.0 | 22,920.0 | 1.06× slower |
| log **NumPy wins** | 1,024 elements | 6,609.5 | 7,030.0 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,700.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 4,200.0 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,330.0 | 21,215.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 96.5 | 100.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 95.5 | 99.0 | 1.04× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,222.0 | 7,481.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 97.5 | 99.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 98.0 | 100.0 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,450.0 | 8,580.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,355.0 | 10,510.0 | 1.01× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 3,650.0 | 1.01× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 955.0 | 965.0 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,450.0 | 8,515.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.3 | 53.7 | 1.01× slower |
| arctan **NumPy wins** | 1,024 elements | 6,680.0 | 6,680.5 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,700.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 8,900.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 9,300.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.0 | 52.8 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 239.7 | 237.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,400.0 | 73,455.0 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 3,750.0 | 1.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,180.0 | 74,780.0 | 1.02× faster |
| log1p | 1,024 elements | 8,575.5 | 8,394.5 | 1.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,520.0 | 24,933.5 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,900.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 98.1 | 95.6 | 1.03× faster |
| less equal | 1,024 elements | 692.7 | 673.1 | 1.03× faster |
| arcsin | 1,024 elements | 7,291.5 | 7,084.5 | 1.03× faster |
| divmod | 1,024 elements | 13,862.0 | 13,369.0 | 1.04× faster |
| equal | 1,024 elements | 678.8 | 654.4 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,715.0 | 9,360.0 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 3,700.0 | 1.04× faster |
| less | 1,024 elements | 688.6 | 659.2 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,280.0 | 3,135.0 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,340.0 | 8,900.0 | 1.05× faster |
| Array method: tolist | 3 elements | 136.1 | 128.8 | 1.06× faster |
| greater equal | 1,024 elements | 687.9 | 649.9 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 12,200.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| integer divmod | 1,024 elements, int64 | 8,868.0 | 8,268.1 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 9,000.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 8,800.0 | 1.08× faster |
| bincount | 1,024 elements | 1,662.0 | 1,536.5 | 1.08× faster |
| operator.divmod | 1,024 elements | 8,977.2 | 8,291.3 | 1.08× faster |
| logical not | 1,024 elements | 1,161.8 | 1,066.4 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,470.0 | 5,920.0 | 1.09× faster |
| greater | 1,024 elements | 715.7 | 653.2 | 1.10× faster |
| integer negative | 1,024 elements, int64 | 663.1 | 605.0 | 1.10× faster |
| Output reuse: greater | 512 × 3, float64 | 960.0 | 870.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,423.5 | 70,086.5 | 1.10× faster |
| hypot | 1,024 elements | 5,209.4 | 4,714.6 | 1.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 830.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,455.0 | 8,525.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 880.0 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,290.0 | 73,820.0 | 1.11× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,575.0 | 6,790.0 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 600.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,415.5 | 80,663.5 | 1.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,300.0 | 1.12× faster |
| exp | 1,024 elements | 6,167.0 | 5,495.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,525.0 | 73,305.0 | 1.13× faster |
| not equal | 1,024 elements | 726.9 | 644.2 | 1.13× faster |
| Output reuse: equal | 512 × 3, float64 | 960.0 | 850.0 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 729.9 | 645.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,148.0 | 49,528.5 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,082.0 | 15,046.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,658.1 | 2,325.3 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.0 | 183.0 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 8,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| integer not equal | 1,024 elements, int64 | 766.3 | 662.6 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 348.7 | 301.4 | 1.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,200.0 | 11,400.0 | 1.16× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,040.0 | 20,705.0 | 1.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,265.5 | 59,881.0 | 1.17× faster |
| vecdot | 1,024 elements | 1,011.5 | 862.0 | 1.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 940.0 | 800.0 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 570.0 | 1.18× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,665.0 | 11,610.0 | 1.18× faster |
| integer operator.negative | 1,024 elements, int64 | 710.2 | 603.0 | 1.18× faster |
| logical and | 1,024 elements | 1,602.9 | 1,351.7 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,640.0 | 11,420.0 | 1.19× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,600.0 | 1.19× faster |
| interp | 1,024 elements | 8,236.5 | 6,894.0 | 1.19× faster |
| integer greater | 1,024 elements, int64 | 775.3 | 646.5 | 1.20× faster |
| expm1 | 1,024 elements | 6,859.5 | 5,719.0 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,560.0 | 1,300.0 | 1.20× faster |
| integer less | 1,024 elements, int64 | 775.9 | 644.4 | 1.20× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 930.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,420.0 | 5,310.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 3,800.0 | 1.21× faster |
| integer greater equal | 1,024 elements, int64 | 785.1 | 647.3 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 784.3 | 645.2 | 1.22× faster |
| Output reuse: power | 512 × 3, float64 | 27,425.0 | 22,465.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,375.0 | 7,670.0 | 1.22× faster |
| random.uniform | 1,024 elements | 9,272.0 | 7,535.5 | 1.23× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| isfinite | 1,024 elements | 1,058.5 | 860.0 | 1.23× faster |
| arctan2 | 1,024 elements | 13,648.0 | 11,057.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 244.5 | 196.5 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,300.0 | 1.25× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,040.0 | 3,240.0 | 1.25× faster |
| integer floor divide | 1,024 elements, int64 | 7,814.9 | 6,263.3 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| floor divide | 1,024 elements | 14,470.0 | 11,544.5 | 1.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,900.0 | 1.26× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,550.0 | 7,600.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 3,650.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 3,700.0 | 1.27× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 8,100.0 | 1.27× faster |
| operator.floordiv | 1,024 elements | 7,954.9 | 6,251.6 | 1.27× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,770.0 | 1,390.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 7,300.0 | 1.27× faster |
| Array method: transpose | 3 elements | 250.5 | 196.5 | 1.27× faster |
| pow | 1,024 elements | 17,136.0 | 13,434.0 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 171.0 | 133.5 | 1.28× faster |
| power | 1,024 elements | 17,197.0 | 13,425.0 | 1.28× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,650.0 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,600.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,800.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,200.0 | 17,200.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 7,100.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,350.0 | 18,750.0 | 1.30× faster |
| integer operator.not equal | 1,024 elements, int64 | 833.8 | 641.9 | 1.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,655.0 | 3,560.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,900.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,750.0 | 16,600.0 | 1.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,155.0 | 4,695.0 | 1.31× faster |
| integer operator.greater | 1,024 elements, int64 | 857.9 | 654.0 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 824.0 | 627.9 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 7,300.0 | 1.32× faster |
| integer operator.greater equal | 1,024 elements, int64 | 935.7 | 708.3 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,500.0 | 16,250.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,700.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 7,550.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,200.0 | 16,750.0 | 1.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 4,300.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.0 | 1,055.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 7,450.0 | 1.33× faster |
| integer operator.less | 1,024 elements, int64 | 941.2 | 707.1 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,600.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,900.0 | 7,400.0 | 1.34× faster |
| fmin.different | 1,024 elements | 847.0 | 633.0 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,289.1 | 2,454.4 | 1.34× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,965.0 | 4,450.0 | 1.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,650.0 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,900.0 | 16,300.0 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,550.0 | 4,870.0 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,500.0 | 18,200.0 | 1.35× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,510.0 | 1,120.0 | 1.35× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,510.0 | 1,120.0 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 9,020.0 | 6,690.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,300.0 | 1.35× faster |
| fmin | 1,024 elements | 947.5 | 696.5 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,600.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,550.0 | 7,000.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| fmax | 1,024 elements | 934.0 | 680.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,100.0 | 6,600.0 | 1.38× faster |
| Output reuse: sin | 512 × 3, float64 | 5,010.0 | 3,610.0 | 1.39× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,880.0 | 2,070.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,800.0 | 1.39× faster |
| minimum | 1,024 elements | 886.7 | 635.3 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| copysign | 1,024 elements | 2,866.0 | 2,043.0 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,265.0 | 900.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,600.0 | 17,500.0 | 1.41× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 2,700.0 | 1.41× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,710.0 | 1,920.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,600.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,950.0 | 3,500.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,950.0 | 4,200.0 | 1.42× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 600.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 12,750.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,600.0 | 1.42× faster |
| float64 | scalar 3 | 139.0 | 97.5 | 1.43× faster |
| Array method: reshape | 1,024 elements | 212.1 | 148.5 | 1.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,000.0 | 1.43× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,650.0 | 1,150.0 | 1.43× faster |
| count nonzero | 1,024 elements | 1,134.0 | 789.0 | 1.44× faster |
| iterable | 1,024 elements | 134.0 | 93.0 | 1.44× faster |
| Output reuse: tan | 512 × 3, float64 | 6,630.0 | 4,595.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 4,500.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 8,720.0 | 6,030.0 | 1.45× faster |
| float64 | scalar 1,024 | 139.0 | 96.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,000.0 | 1.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,630.0 | 18,340.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,750.0 | 13,600.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,500.0 | 14,100.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 4,400.0 | 1.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,300.0 | 1.45× faster |
| iterable | 3 elements | 134.5 | 92.0 | 1.46× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 12,100.0 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,250.0 | 11,700.0 | 1.47× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,500.0 | 4,400.0 | 1.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,550.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,350.0 | 14,350.0 | 1.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 4,300.0 | 1.49× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 2,800.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| random.randint | 1,024 elements | 12,339.0 | 8,220.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,450.0 | 1.51× faster |
| atleast 1d | 3 elements | 315.5 | 209.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,900.0 | 14,500.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 13,300.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,500.0 | 12,900.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,300.0 | 1.51× faster |
| sqrt | 1,024 elements | 1,142.6 | 755.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 316.5 | 209.0 | 1.51× faster |
| integer minimum | 1,024 elements, int64 | 781.2 | 515.4 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,700.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D vector addition | pre-existing rows | 484.5 | 318.6 | 1.52× faster |
| log2 | 1,024 elements | 10,116.5 | 6,638.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 320.0 | 1.53× faster |
| sinh | 1,024 elements | 9,001.0 | 5,875.5 | 1.53× faster |
| pow | 3 elements | 471.5 | 307.7 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,800.0 | 1.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 1,450.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,550.0 | 12,700.0 | 1.54× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,830.0 | 19,280.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,650.0 | 3,000.0 | 1.55× faster |
| floor | 1,024 elements | 651.6 | 420.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 470.0 | 1.55× faster |
| integer operator.less equal | 1,024 elements, int64 | 996.7 | 641.4 | 1.55× faster |
| right shift | 1,024 elements | 1,867.7 | 1,200.9 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 3,500.0 | 1.56× faster |
| sqrt out | 512 elements | 810.0 | 520.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,450.0 | 11,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,950.0 | 3,800.0 | 1.57× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 10,600.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| Output reuse: round | 512 × 3, float64 | 1,620.0 | 1,030.0 | 1.57× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,000.0 | 10,800.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| trunc | 1,024 elements | 816.0 | 517.5 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 3,800.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| around.decimals | 1,024 elements | 3,993.5 | 2,526.5 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,869.5 | 1,182.5 | 1.58× faster |
| random.seed | seed value | 1,499.0 | 948.0 | 1.58× faster |
| maximum | 1,024 elements | 1,013.5 | 640.1 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| integer maximum | 1,024 elements, int64 | 808.9 | 507.1 | 1.60× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,680.0 | 1,680.0 | 1.60× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,245.0 | 780.0 | 1.60× faster |
| fromiter | 1,024 elements | 18,087.5 | 11,324.0 | 1.60× faster |
| Array method: ravel | 1,024 elements | 147.1 | 91.9 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,250.0 | 3,900.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 2,900.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.0 | 960.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 3,800.0 | 1.61× faster |
| Array method: reshape | 3 elements | 213.5 | 132.8 | 1.61× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,800.0 | 2,985.0 | 1.61× faster |
| isinf | 1,024 elements | 1,082.0 | 672.5 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 2,200.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,675.0 | 8,470.0 | 1.61× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,515.0 | 7,735.0 | 1.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 760.0 | 1.62× faster |
| power | 3 elements | 481.8 | 297.5 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,700.0 | 1.62× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,100.0 | 9,300.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| bitwise or | 1,024 elements | 1,043.5 | 640.2 | 1.63× faster |
| Array method: ravel | 3 elements | 149.0 | 91.4 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 4,100.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,450.0 | 12,500.0 | 1.64× faster |
| bitwise invert | 1,024 elements | 1,054.3 | 644.4 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| operator.right shift | 1,024 elements | 1,945.1 | 1,187.5 | 1.64× faster |
| arange | 1,024 elements | 779.7 | 475.5 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,500.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| flip | 1,024 elements | 485.5 | 294.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,100.0 | 13,400.0 | 1.65× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,485.0 | 7,570.0 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 825.0 | 500.0 | 1.65× faster |
| round.decimals | 1,024 elements | 4,066.5 | 2,464.5 | 1.65× faster |
| flip | 3 elements | 487.0 | 295.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,450.0 | 1.65× faster |
| invert | 1,024 elements | 1,015.6 | 614.3 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,800.0 | 15,000.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| logical xor | 1,024 elements | 2,507.3 | 1,514.7 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,260.0 | 760.0 | 1.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,475.0 | 15,365.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,550.0 | 15,400.0 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 9,100.0 | 1.66× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 560.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 13,300.0 | 1.66× faster |
| ceil | 1,024 elements | 743.7 | 447.0 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 268.0 | 160.5 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 3,800.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,000.0 | 14,950.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,100.0 | 14,400.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,850.0 | 2,300.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 3,700.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,400.0 | 1.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,025.0 | 2,400.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,082.4 | 2,432.6 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,905.0 | 1,730.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 315.0 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,400.0 | 12,700.0 | 1.69× faster |
| logical or | 1,024 elements | 1,617.9 | 960.1 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,080.0 | 7,760.0 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 487.3 | 288.9 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,200.0 | 16,700.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,250.0 | 3,700.0 | 1.69× faster |
| var | 1,024 elements | 11,167.5 | 6,599.0 | 1.69× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,040.0 | 15,385.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,900.0 | 15,300.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,660.0 | 980.0 | 1.69× faster |
| rint | 1,024 elements | 798.0 | 471.0 | 1.69× faster |
| bitwise not | 1,024 elements | 1,067.1 | 629.1 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,300.0 | 14,900.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,200.0 | 16,600.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,900.0 | 11,100.0 | 1.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 275.5 | 161.5 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,250.0 | 14,800.0 | 1.71× faster |
| add | 3 elements | 423.7 | 248.3 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,800.0 | 11,000.0 | 1.71× faster |
| subtract | 3 elements | 420.1 | 245.7 | 1.71× faster |
| multiply | 3 elements | 415.7 | 243.1 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 4,550.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 10,700.0 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 1,036.8 | 602.1 | 1.72× faster |
| mod | 3 elements | 457.2 | 265.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 4,400.0 | 1.73× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,500.0 | 1.73× faster |
| multiply | 1,024 elements | 775.5 | 447.4 | 1.73× faster |
| remainder | 3 elements | 467.3 | 269.4 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,900.0 | 12,600.0 | 1.74× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,700.0 | 11,900.0 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 430.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,450.0 | 14,000.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| diagonal | 32 × 32 | 788.5 | 450.5 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 610.0 | 1.75× faster |
| abs | 1,024 elements | 689.9 | 392.9 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,700.0 | 12,900.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,005.0 | 570.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,700.0 | 12,300.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 3,400.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| frombuffer | 1,024 elements | 283.5 | 160.5 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,813.9 | 3,847.5 | 1.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,600.0 | 14,450.0 | 1.77× faster |
| 3D vector addition | pre-existing rows | 484.9 | 273.3 | 1.77× faster |
| frombuffer | 3 elements | 286.0 | 161.0 | 1.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 450.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 445.0 | 250.0 | 1.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,090.0 | 15,175.0 | 1.79× faster |
| linalg.norm | 1,024 elements | 1,602.5 | 896.1 | 1.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,515.0 | 4,190.0 | 1.79× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 690.0 | 1.80× faster |
| interp.periodic | 1,024 elements | 51,346.5 | 28,527.5 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 3,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| negative | 1,024 elements | 688.4 | 382.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 3,200.0 | 1.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,740.0 | 960.0 | 1.81× faster |
| fmin | 3 elements | 489.5 | 270.0 | 1.81× faster |
| zeros | 3 elements | 191.3 | 105.5 | 1.81× faster |
| copysign | 3 elements | 461.5 | 254.5 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,250.0 | 1.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,900.0 | 3,800.0 | 1.82× faster |
| add | 1,024 elements | 787.7 | 433.5 | 1.82× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,588.8 | 1,419.1 | 1.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 2,600.0 | 1.83× faster |
| unique | 1,024 elements | 12,976.0 | 7,095.2 | 1.83× faster |
| diagonal | 1 × 3 | 818.5 | 447.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,300.0 | 1.83× faster |
| nvarray | 3 elements | 200.8 | 109.7 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,950.0 | 2,700.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,200.0 | 1.83× faster |
| subtract | 1,024 elements | 776.5 | 423.4 | 1.83× faster |
| sign | 1,024 elements | 1,501.8 | 818.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| cos | 1,024 elements | 4,355.7 | 2,367.4 | 1.84× faster |
| fabs | 3 elements | 443.5 | 241.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,000.0 | 3,800.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| integer absolute | 1,024 elements, int64 | 1,017.3 | 551.1 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| integer true divide | 1,024 elements, int64 | 2,614.5 | 1,414.9 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 620.0 | 1.85× faster |
| absolute | 1,024 elements | 727.8 | 392.3 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 770.0 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,618.2 | 1,409.3 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,671.4 | 1,975.8 | 1.86× faster |
| normalize | 1,024 elements | 3,111.0 | 1,672.3 | 1.86× faster |
| size | 3 elements | 257.0 | 138.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,700.0 | 1.86× faster |
| sin | 1,024 elements | 4,173.0 | 2,237.3 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| empty | 3 elements | 190.4 | 102.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 6,450.0 | 3,450.0 | 1.87× faster |
| where(condition): 1d | 8 elements | 430.0 | 230.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| true divide | 3 elements | 411.9 | 219.3 | 1.88× faster |
| integer abs | 1,024 elements, int64 | 1,012.5 | 538.7 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| trunc | 3 elements | 450.0 | 239.0 | 1.88× faster |
| ndim | 1,024 elements | 218.5 | 116.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,050.0 | 2,150.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,600.0 | 1.88× faster |
| zeros | 1,024 elements | 330.6 | 175.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| ndim | 3 elements | 219.0 | 116.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| squeeze | 1 × 3 | 398.0 | 210.5 | 1.89× faster |
| var | 3 elements | 9,338.0 | 4,933.5 | 1.89× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,000.0 | 14,250.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,800.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| fmax | 3 elements | 490.5 | 258.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 487.5 | 256.5 | 1.90× faster |
| size | 1,024 elements | 259.5 | 136.5 | 1.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 2,100.0 | 1.90× faster |
| expm1 | 3 elements | 467.0 | 245.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| bitwise and | 1,024 elements | 1,096.8 | 575.1 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| square | 3 elements | 454.0 | 237.0 | 1.92× faster |
| divide | 3 elements | 409.0 | 213.5 | 1.92× faster |
| isscalar | 1,024 elements | 656.0 | 342.0 | 1.92× faster |
| atleast 2d | 3 elements | 587.0 | 306.0 | 1.92× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,815.0 | 2,510.0 | 1.92× faster |
| floor divide | 3 elements | 471.0 | 245.3 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,800.0 | 1.92× faster |
| isscalar | 3 elements | 656.5 | 341.5 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 587.5 | 305.5 | 1.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,560.0 | 2,890.0 | 1.92× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 491.3 | 254.9 | 1.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,700.0 | 1.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,740.0 | 900.0 | 1.93× faster |
| Array method: min | 1,024 elements | 894.6 | 462.3 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,300.0 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 487.6 | 250.6 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 950.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,044.8 | 536.4 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 2,097.8 | 1,075.0 | 1.95× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| empty like | 3 elements | 353.5 | 181.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,430.0 | 730.0 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 2,112.5 | 1,075.9 | 1.96× faster |
| fromiter | 3 elements | 654.0 | 332.5 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,250.0 | 1.97× faster |
| sinh | 3 elements | 447.5 | 227.0 | 1.97× faster |
| Array method: max | 1,024 elements | 880.4 | 445.3 | 1.98× faster |
| fmin.different | 3 elements | 447.5 | 226.0 | 1.98× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,670.0 | 11,940.0 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,170.0 | 590.0 | 1.98× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,750.0 | 1,890.0 | 1.98× faster |
| remainder | 1,024 elements | 14,286.0 | 7,167.4 | 1.99× faster |
| integer remainder | 1,024 elements, int64 | 8,544.5 | 4,285.7 | 1.99× faster |
| log1p | 3 elements | 468.5 | 234.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 2,650.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 750.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| mod | 1,024 elements | 14,341.0 | 7,157.3 | 2.00× faster |
| arcsin | 3 elements | 463.0 | 231.0 | 2.00× faster |
| log | 3 elements | 464.0 | 231.0 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,550.0 | 770.0 | 2.01× faster |
| sin out | 512 elements | 3,000.0 | 1,490.0 | 2.01× faster |
| arctan | 3 elements | 462.0 | 229.0 | 2.02× faster |
| log2 | 3 elements | 476.0 | 235.5 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,450.0 | 2,200.0 | 2.02× faster |
| isnan | 1,024 elements | 1,013.0 | 500.5 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,400.0 | 7,600.0 | 2.03× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 370.0 | 2.03× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,470.0 | 725.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| bitwise xor | 1,024 elements | 1,094.0 | 538.2 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,900.0 | 2.03× faster |
| rint | 3 elements | 411.0 | 202.0 | 2.03× faster |
| integer mod | 1,024 elements, int64 | 7,956.6 | 3,905.2 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,500.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 250.0 | 2.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,475.0 | 13,945.0 | 2.04× faster |
| exp | 3 elements | 456.5 | 223.0 | 2.05× faster |
| left shift | 1,024 elements | 1,582.4 | 772.4 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 205.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 2,189.8 | 1,068.4 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,050.0 | 1,470.0 | 2.07× faster |
| nvarray | 1,024 elements | 344.9 | 166.2 | 2.08× faster |
| array | 3 elements | 375.2 | 180.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,100.0 | 8,700.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,360.0 | 1,130.0 | 2.09× faster |
| square | 1,024 elements | 836.5 | 400.0 | 2.09× faster |
| concatenate | 3 elements | 880.0 | 420.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,530.0 | 2,635.0 | 2.10× faster |
| bincount | 3 elements | 462.0 | 220.0 | 2.10× faster |
| empty | 1,024 elements | 236.2 | 112.4 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,950.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 950.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,950.0 | 8,500.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,500.0 | 1,180.0 | 2.12× faster |
| sin out | 8 elements | 445.0 | 210.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,950.0 | 2,800.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,300.0 | 8,100.0 | 2.14× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,516.7 | 709.8 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 2,800.0 | 2.14× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,600.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,600.0 | 2.15× faster |
| degrees | 3 elements | 403.3 | 187.1 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| array equal | 1,024 elements | 2,239.5 | 1,038.0 | 2.16× faster |
| sqrt out | 8 elements | 410.0 | 190.0 | 2.16× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| operator.left shift | 1,024 elements | 1,652.9 | 764.7 | 2.16× faster |
| rad2deg | 3 elements | 383.7 | 177.5 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,850.0 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,850.0 | 2,700.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,750.0 | 2.17× faster |
| Array method: copy | 3 elements | 278.4 | 128.1 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,065.0 | 490.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,800.0 | 9,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| prod | 1,024 elements | 2,709.0 | 1,241.0 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 600.0 | 2.18× faster |
| concatenate | 1,024 elements | 1,360.5 | 622.0 | 2.19× faster |
| integer multiply | 1,024 elements, int64 | 1,107.2 | 506.1 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 6,083.3 | 2,774.2 | 2.19× faster |
| logical xor | 3 elements | 482.0 | 219.8 | 2.19× faster |
| logical or | 3 elements | 452.5 | 206.2 | 2.19× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,562.3 | 3,893.9 | 2.20× faster |
| arcsinh | 3 elements | 499.0 | 226.5 | 2.20× faster |
| operator.xor | 1,024 elements | 1,149.4 | 521.6 | 2.20× faster |
| deg2rad | 3 elements | 402.6 | 182.6 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,700.0 | 11,200.0 | 2.21× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 680.0 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 2,100.0 | 2.21× faster |
| isinf | 3 elements | 464.0 | 209.5 | 2.21× faster |
| radians | 3 elements | 386.8 | 174.3 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,600.0 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.0 | 740.0 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 441.7 | 197.7 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| in-place mod | 1,024 elements | 8,500.0 | 3,800.0 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 500.0 | 2.24× faster |
| dot | 1,024 elements | 795.7 | 355.2 | 2.24× faster |
| bitwise and | 3 elements | 416.3 | 185.7 | 2.24× faster |
| signbit | 1,024 elements | 1,038.0 | 463.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,170.0 | 520.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,600.0 | 11,350.0 | 2.26× faster |
| Output reuse: remainder | 8 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 480.9 | 212.7 | 2.26× faster |
| tan | 1,024 elements | 6,237.7 | 2,758.6 | 2.26× faster |
| argmax | 1,024 elements | 1,397.0 | 617.5 | 2.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,850.0 | 11,400.0 | 2.27× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,520.0 | 670.0 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 463.8 | 204.1 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| matmul | 1,024 elements | 1,087.4 | 477.6 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,050.0 | 900.0 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| cumprod | 1,024 elements | 4,945.5 | 2,170.7 | 2.28× faster |
| Array method: flatten | 3 elements | 291.0 | 127.7 | 2.28× faster |
| integer remainder | 3 elements, int64 | 441.0 | 193.5 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 11,400.0 | 2.28× faster |
| log10 | 3 elements | 575.5 | 252.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| where(condition): 1d | 512 elements | 2,000.0 | 875.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| empty like | 1,024 elements | 401.5 | 175.5 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,150.0 | 12,300.0 | 2.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,060.0 | 1,335.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 340.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 8,200.0 | 2.30× faster |
| not equal | 3 elements | 450.5 | 194.9 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 800.0 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 481.4 | 208.1 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,320.0 | 570.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 440.8 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,100.0 | 12,100.0 | 2.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,725.0 | 13,660.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,950.0 | 1,700.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,050.0 | 2,600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,050.0 | 2,600.0 | 2.33× faster |
| array split | 1,024 elements | 7,544.0 | 3,234.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 3,300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 330.0 | 2.33× faster |
| isfinite | 3 elements | 460.0 | 197.0 | 2.34× faster |
| logical and | 3 elements | 442.4 | 189.2 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 424.4 | 181.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,300.0 | 12,100.0 | 2.34× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 8,900.0 | 3,800.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,750.0 | 2.34× faster |
| split | 1,024 elements | 8,139.0 | 3,473.0 | 2.34× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 640.0 | 2.34× faster |
| nanmax | 1,024 elements, finite/NaN | 3,358.0 | 1,431.5 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 7,800.0 | 2.35× faster |
| integer not equal | 3 elements, int64 | 425.0 | 181.1 | 2.35× faster |
| integer pow | 3 elements, int64 | 421.3 | 179.3 | 2.35× faster |
| left shift | 3 elements | 419.2 | 178.4 | 2.35× faster |
| isnan | 3 elements | 461.0 | 196.0 | 2.35× faster |
| equal | 3 elements | 427.7 | 181.8 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 850.0 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| right shift | 3 elements | 421.1 | 178.9 | 2.35× faster |
| greater equal | 3 elements | 428.3 | 181.4 | 2.36× faster |
| arctan2 | 3 elements | 459.0 | 194.4 | 2.36× faster |
| signbit | 3 elements | 466.0 | 197.0 | 2.37× faster |
| Array method: astype | 1,024 elements | 1,030.7 | 435.0 | 2.37× faster |
| integer less | 3 elements, int64 | 426.2 | 179.7 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 7,800.0 | 2.37× faster |
| greater | 3 elements | 429.8 | 181.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| operator.matmul | 1,024 elements | 1,051.5 | 442.5 | 2.38× faster |
| Arguments: interp period | 512 elements | 20,530.0 | 8,630.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 1,700.0 | 2.38× faster |
| less equal | 3 elements | 427.4 | 179.3 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 260.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,000.0 | 7,100.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: concatenate | 8 × 3, float64 | 960.0 | 400.0 | 2.40× faster |
| array equiv | 1,024 elements | 2,789.5 | 1,161.0 | 2.40× faster |
| less | 3 elements | 442.5 | 183.8 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| round.decimals | 3 elements | 2,587.0 | 1,070.5 | 2.42× faster |
| integer equal | 3 elements, int64 | 439.2 | 181.6 | 2.42× faster |
| copy | 3 elements | 539.5 | 223.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| bitwise xor | 3 elements | 421.4 | 174.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,600.0 | 5,200.0 | 2.42× faster |
| integer add | 3 elements, int64 | 417.3 | 172.2 | 2.42× faster |
| integer subtract | 3 elements, int64 | 411.2 | 169.6 | 2.42× faster |
| Array method: astype | 3 elements | 364.9 | 150.4 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,205.2 | 495.9 | 2.43× faster |
| integer power | 3 elements, int64 | 424.4 | 174.6 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| operator.divmod | 3 elements | 1,087.1 | 446.3 | 2.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| around.decimals | 3 elements | 2,622.0 | 1,072.5 | 2.44× faster |
| minimum | 3 elements | 475.3 | 194.4 | 2.44× faster |
| nanmin | 1,024 elements, finite/NaN | 3,221.5 | 1,316.0 | 2.45× faster |
| integer less equal | 3 elements, int64 | 438.5 | 179.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| integer greater | 3 elements, int64 | 442.0 | 180.3 | 2.45× faster |
| column stack | 1,024 elements | 3,686.5 | 1,501.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,750.0 | 2.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,720.0 | 700.0 | 2.46× faster |
| indices | 32 × 32 | 4,101.0 | 1,668.0 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,690.0 | 1,500.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,950.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 7,100.0 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| hypot | 3 elements | 420.0 | 169.8 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| ceil | 3 elements | 414.2 | 166.8 | 2.48× faster |
| sin | 3 elements | 390.1 | 156.5 | 2.49× faster |
| tan | 3 elements | 396.7 | 159.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| integer multiply | 3 elements, int64 | 425.7 | 169.9 | 2.51× faster |
| Output reuse: amax | 512 × 3, float64 | 15,985.0 | 6,370.0 | 2.51× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 450.0 | 2.51× faster |
| floor | 3 elements | 420.5 | 167.3 | 2.51× faster |
| split | 3 elements | 6,816.0 | 2,705.5 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,800.0 | 2.53× faster |
| where(condition): 2d | 512 × 2 | 6,600.0 | 2,610.0 | 2.53× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 980.9 | 387.8 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 300.0 | 2.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,250.0 | 7,200.0 | 2.53× faster |
| Output reuse: amin | 512 × 3, float64 | 15,935.0 | 6,270.0 | 2.54× faster |
| integer divmod | 3 elements, int64 | 1,077.2 | 423.7 | 2.54× faster |
| arange | 3 elements | 441.3 | 173.5 | 2.54× faster |
| cos | 3 elements | 406.2 | 159.7 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| inner | 1,024 elements | 1,074.0 | 419.5 | 2.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| squeeze | 1 × 16 × 64 | 389.5 | 152.0 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 5,000.0 | 2.58× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,670.0 | 1,810.0 | 2.58× faster |
| squared length | 1,024 elements | 898.1 | 348.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| arccos | 3 elements | 429.5 | 165.7 | 2.59× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,531.3 | 589.4 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 250.0 | 2.60× faster |
| result type | 1,024 elements | 218.8 | 84.1 | 2.60× faster |
| bitwise or | 3 elements | 448.4 | 172.3 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,770.0 | 1,060.0 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,950.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,100.0 | 2.62× faster |
| transpose | 1 × 3 | 427.0 | 163.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 2,900.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,750.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| result type | 3 elements | 218.8 | 83.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| shape | 3 elements | 244.5 | 92.5 | 2.64× faster |
| shape | 1,024 elements | 244.5 | 92.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| Array method: copy | 1,024 elements | 523.2 | 195.9 | 2.67× faster |
| transpose | 16 × 64 | 428.0 | 160.0 | 2.68× faster |
| squared distance | 1,024 elements | 1,976.7 | 737.6 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 9,400.0 | 2.68× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| nonzero | 1,024 elements | 5,012.0 | 1,867.0 | 2.68× faster |
| integer operator.bitwise and | 3 elements, int64 | 556.5 | 207.1 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 9,100.0 | 2.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 390.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 14,050.0 | 5,200.0 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,700.0 | 4,700.0 | 2.70× faster |
| array split | 3 elements | 6,920.5 | 2,560.5 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 453.0 | 167.5 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 3D vector absolute value | pre-existing rows | 419.5 | 154.8 | 2.71× faster |
| Array method: flatten | 1,024 elements | 528.0 | 194.7 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| maximum | 3 elements | 571.4 | 210.5 | 2.71× faster |
| nonzero | 3 elements | 650.5 | 239.5 | 2.72× faster |
| interp.unordered | 1,024 elements | 38,731.0 | 14,249.5 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 1,650.0 | 2.73× faster |
| operator.floordiv | 3 elements | 491.3 | 179.9 | 2.73× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,066.0 | 12,102.0 | 2.73× faster |
| bitwise invert | 3 elements | 400.0 | 146.2 | 2.74× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 350.0 | 2.74× faster |
| count nonzero | 3 elements | 333.5 | 121.5 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| Array protocol: iter | 1,024 int64 elements | 32,827.0 | 11,900.0 | 2.76× faster |
| 2D vector absolute value | pre-existing rows | 418.4 | 151.6 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 650.0 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| bitwise not | 3 elements | 400.2 | 143.8 | 2.78× faster |
| invert | 3 elements | 384.5 | 137.8 | 2.79× faster |
| integer negative | 3 elements, int64 | 388.2 | 139.1 | 2.79× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,750.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,700.0 | 2.81× faster |
| reshape | 1,024 elements | 746.0 | 265.0 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 428.5 | 151.9 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,200.0 | 2,900.0 | 2.83× faster |
| operator.right shift | 3 elements | 469.1 | 165.6 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| unravel index | 3 elements | 934.0 | 329.5 | 2.83× faster |
| integer positive | 3 elements, int64 | 402.5 | 141.9 | 2.84× faster |
| operator.left shift | 3 elements | 469.6 | 165.4 | 2.84× faster |
| positive | 3 elements | 393.0 | 138.4 | 2.84× faster |
| flatnonzero | 1,024 elements | 5,519.5 | 1,941.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 479.0 | 168.4 | 2.84× faster |
| integer operator.power | 3 elements, int64 | 453.0 | 158.9 | 2.85× faster |
| integer operator.remainder | 3 elements, int64 | 501.2 | 175.6 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,900.0 | 4,500.0 | 2.87× faster |
| integer absolute | 3 elements, int64 | 380.0 | 132.4 | 2.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 979.9 | 341.3 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 400.0 | 2.88× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 519.8 | 180.5 | 2.88× faster |
| sign | 3 elements | 399.0 | 138.5 | 2.88× faster |
| operator.xor | 3 elements | 470.0 | 163.1 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 466.9 | 162.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| logical not | 3 elements | 391.9 | 135.3 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,040.0 | 1,045.0 | 2.91× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 520.0 | 178.3 | 2.92× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,398.7 | 479.0 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 534.2 | 182.4 | 2.93× faster |
| integer minimum | 3 elements, int64 | 430.1 | 146.5 | 2.94× faster |
| linspace: dtype=float64 | 512 samples | 6,200.0 | 2,110.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 434.7 | 147.0 | 2.96× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,895.0 | 1,315.0 | 2.96× faster |
| integer maximum | 3 elements, int64 | 437.8 | 146.9 | 2.98× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,300.0 | 3,110.0 | 2.99× faster |
| argmin | 1,024 elements | 1,421.0 | 475.0 | 2.99× faster |
| integer operator.bitwise or | 3 elements, int64 | 536.9 | 179.2 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 485.7 | 161.7 | 3.00× faster |
| integer add | 1,024 elements, int64 | 1,082.7 | 360.1 | 3.01× faster |
| integer operator.add | 3 elements, int64 | 466.0 | 154.6 | 3.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,860.0 | 4,580.0 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 320.0 | 3.03× faster |
| integer operator.subtract | 3 elements, int64 | 465.9 | 153.2 | 3.04× faster |
| where | 1,024 elements | 2,160.4 | 709.5 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 5,400.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| absolute | 3 elements | 414.0 | 135.3 | 3.06× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| Array method: all | 1,024 elements | 2,436.0 | 794.1 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,350.0 | 5,000.0 | 3.07× faster |
| integer subtract | 1,024 elements, int64 | 1,095.9 | 356.8 | 3.07× faster |
| unique: return counts | 512 elements | 12,840.0 | 4,180.0 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 670.0 | 3.07× faster |
| Array method: prod | 3 elements | 698.0 | 227.0 | 3.07× faster |
| isneginf | 1,024 elements | 2,833.0 | 920.0 | 3.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| integer operator.multiply | 3 elements, int64 | 480.4 | 154.9 | 3.10× faster |
| sqrt | 3 elements | 388.3 | 124.9 | 3.11× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,420.0 | 1,100.0 | 3.11× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,560.0 | 1,140.0 | 3.12× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| reshape | 3 elements | 783.0 | 250.0 | 3.13× faster |
| 2D vector negation | pre-existing rows | 446.8 | 142.6 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| cumsum | 1,024 elements | 4,905.5 | 1,565.0 | 3.13× faster |
| eye | 32 × 32 | 1,725.5 | 547.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,400.0 | 760.0 | 3.16× faster |
| broadcast arrays | 1,024 elements | 1,351.0 | 427.5 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,550.0 | 3.16× faster |
| take | 1,024 elements | 4,469.0 | 1,413.0 | 3.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,880.0 | 910.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| copy | 1,024 elements | 920.0 | 290.5 | 3.17× faster |
| negative | 3 elements | 409.9 | 129.0 | 3.18× faster |
| broadcast arrays | 3 elements | 1,349.0 | 424.5 | 3.18× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,850.0 | 5,300.0 | 3.18× faster |
| linspace: dtype=bool | 512 samples | 7,250.0 | 2,280.0 | 3.18× faster |
| bool | scalar 1,024 | 291.5 | 91.5 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| arcsinh | 1,024 elements | 20,789.0 | 6,498.5 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,450.0 | 4,200.0 | 3.20× faster |
| bool | scalar 3 | 291.5 | 91.0 | 3.20× faster |
| diag | 3 elements | 1,279.0 | 398.5 | 3.21× faster |
| sort | 3 elements, non-monotonic | 951.0 | 295.5 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,250.0 | 3,800.0 | 3.22× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,800.0 | 4,900.0 | 3.22× faster |
| Arguments: take clip | 512 × 3, float64 | 6,095.0 | 1,890.0 | 3.22× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| rollaxis | 1 × 3 | 983.5 | 303.5 | 3.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,750.0 | 540.0 | 3.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| arccos | 1,024 elements | 6,694.2 | 2,053.8 | 3.26× faster |
| integer operator.positive | 3 elements, int64 | 407.8 | 125.1 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 2,090.0 | 640.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,450.0 | 3,800.0 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,450.0 | 4,100.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,330.0 | 710.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,012.5 | 307.8 | 3.29× faster |
| linspace: retstep=True | 512 samples | 5,830.0 | 1,770.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 593.0 | 180.0 | 3.29× faster |
| integer operator.negative | 3 elements, int64 | 415.8 | 126.1 | 3.30× faster |
| integer abs | 3 elements, int64 | 405.7 | 123.0 | 3.30× faster |
| array equal | 3 elements | 1,600.5 | 485.0 | 3.30× faster |
| vstack | 1,024 elements | 3,234.0 | 979.5 | 3.30× faster |
| integer operator.invert | 3 elements, int64 | 412.4 | 124.5 | 3.31× faster |
| linspace: dtype=int64 | 512 samples | 7,970.0 | 2,405.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,100.0 | 3.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,200.0 | 1,865.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,000.0 | 3,600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 602.5 | 180.0 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,100.0 | 4,500.0 | 3.36× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.5 | 109.5 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 1,500.0 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,310.0 | 685.0 | 3.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 210.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,017.2 | 300.7 | 3.38× faster |
| fliplr | 1,024 elements | 423.5 | 125.0 | 3.39× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,800.0 | 7,600.0 | 3.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| fliplr | 3 elements | 425.0 | 125.0 | 3.40× faster |
| moveaxis | 1 × 3 | 2,594.0 | 762.5 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 412.1 | 119.7 | 3.44× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,075.0 | 8,150.0 | 3.44× faster |
| 3D vector negation | pre-existing rows | 445.7 | 128.8 | 3.46× faster |
| distance | 1,024 elements | 2,630.6 | 759.9 | 3.46× faster |
| Array method: sum | 1,024 elements | 924.8 | 266.8 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 4,150.0 | 3.47× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,169.0 | 336.7 | 3.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,500.0 | 720.0 | 3.47× faster |
| Output reuse: stack | 8 × 3, float64 | 2,570.0 | 740.0 | 3.47× faster |
| array equiv | 3 elements | 2,132.5 | 614.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| abs | 3 elements | 424.3 | 122.1 | 3.48× faster |
| isposinf | 1,024 elements | 3,455.5 | 992.0 | 3.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,550.0 | 7,600.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,350.0 | 4,100.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| linspace: endpoint=False | 512 samples | 5,130.0 | 1,465.0 | 3.50× faster |
| Arguments: index range | 512 × 3, float64 | 28,810.0 | 8,215.0 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 2,280.0 | 650.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,350.0 | 3,800.0 | 3.51× faster |
| around | 1,024 elements | 1,467.0 | 417.5 | 3.51× faster |
| diag | 32 elements | 1,807.5 | 513.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,010.0 | 570.0 | 3.53× faster |
| integer operator.add | 1,024 elements, int64 | 1,174.5 | 332.1 | 3.54× faster |
| column stack | 3 elements | 2,354.0 | 664.0 | 3.55× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,188.3 | 334.4 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,550.0 | 3,250.0 | 3.55× faster |
| random.rand | 3 elements | 709.0 | 199.5 | 3.55× faster |
| Array method: min | 3 elements | 681.9 | 191.8 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,170.0 | 610.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,900.0 | 3,900.0 | 3.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.0 | 345.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Array method: max | 3 elements | 679.4 | 190.2 | 3.57× faster |
| vstack | 3 elements | 2,483.0 | 693.5 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,455.0 | 950.0 | 3.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,880.0 | 1,890.0 | 3.64× faster |
| ptp | 1,024 elements | 3,100.0 | 850.5 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,171.0 | 320.4 | 3.65× faster |
| isclose | 1,024 elements | 22,437.0 | 6,127.5 | 3.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,100.0 | 3,300.0 | 3.67× faster |
| unique: return index | 512 elements | 16,110.0 | 4,375.0 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,087.9 | 294.7 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| divmod | 3 elements | 1,131.6 | 305.8 | 3.70× faster |
| int64 | scalar 1,024 | 329.5 | 89.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,136.6 | 306.3 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 740.0 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,250.0 | 4,100.0 | 3.72× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,660.0 | 2,055.0 | 3.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,610.0 | 700.0 | 3.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,975.0 | 1,865.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 612.6 | 163.7 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 3,200.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,700.0 | 5,250.0 | 3.75× faster |
| stack | 1,024 elements | 3,033.6 | 808.3 | 3.75× faster |
| int64 | scalar 3 | 334.5 | 89.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,098.9 | 292.3 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,450.0 | 4,100.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| intp | scalar 1,024 | 336.5 | 89.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,200.0 | 3.78× faster |
| flatnonzero | 3 elements | 1,233.0 | 325.5 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 5,300.0 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,400.0 | 3.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 550.0 | 3.82× faster |
| clip | 1,024 elements | 2,681.8 | 701.5 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,500.0 | 5,100.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,500.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| intp | scalar 3 | 339.0 | 88.0 | 3.85× faster |
| Output reuse: sum | 512 × 3, float64 | 7,285.0 | 1,890.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,269.9 | 329.0 | 3.86× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,600.0 | 930.0 | 3.87× faster |
| ix  | 1,024 elements | 2,090.3 | 539.9 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| round | 1,024 elements | 1,578.8 | 407.1 | 3.88× faster |
| diff | 3 elements | 2,342.5 | 604.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,650.0 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,000.0 | 5,150.0 | 3.88× faster |
| trace | 32 × 32 | 1,356.0 | 349.0 | 3.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 910.0 | 3.89× faster |
| rollaxis | 16 × 64 | 751.5 | 193.0 | 3.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,245.0 | 1,860.0 | 3.90× faster |
| eye | 2 × 2 | 1,496.5 | 383.0 | 3.91× faster |
| allclose | 1,024 elements | 23,970.5 | 6,126.0 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,305.0 | 1,100.0 | 3.91× faster |
| amin | 1,024 elements | 1,569.9 | 401.1 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,146.9 | 293.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,049.5 | 267.8 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,400.0 | 5,200.0 | 3.92× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,315.0 | 590.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| ravel multi index | 3 elements | 1,103.0 | 280.0 | 3.94× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,082.9 | 273.4 | 3.96× faster |
| Array method: any | 3 elements | 1,472.5 | 370.0 | 3.98× faster |
| diff | 1,024 elements | 3,180.0 | 798.5 | 3.98× faster |
| positive | 1,024 elements | 818.6 | 205.4 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,183.1 | 295.9 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,200.0 | 4,050.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| moveaxis | 16 × 64 | 3,672.5 | 913.5 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,150.0 | 4,000.0 | 4.04× faster |
| cross | 1,024 × 3 | 25,833.5 | 6,384.3 | 4.05× faster |
| take | 3 elements | 1,035.0 | 255.5 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| amax | 1,024 elements | 1,589.6 | 390.0 | 4.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,600.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 3,500.0 | 4.09× faster |
| Array protocol: contains | 1,024 int64 elements | 2,276.8 | 557.0 | 4.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,725.0 | 1,150.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,070.0 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 265.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,244.8 | 298.7 | 4.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 903.5 | 216.3 | 4.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 320.0 | 4.19× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,045.0 | 3,115.0 | 4.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,390.0 | 2,235.0 | 4.20× faster |
| Output reuse: take | 512 × 3, float64 | 6,200.0 | 1,470.0 | 4.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,685.0 | 1,110.0 | 4.22× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,355.0 | 1,740.0 | 4.23× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,800.0 | 6,100.0 | 4.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 540.0 | 4.24× faster |
| meshgrid | two 32-element vectors | 13,905.5 | 3,279.0 | 4.24× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,740.0 | 410.0 | 4.24× faster |
| identity | 2 × 2 | 1,799.0 | 423.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,700.0 | 400.0 | 4.25× faster |
| trace | 1 × 3 | 1,355.0 | 317.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| full | 3 elements | 868.5 | 202.5 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 3,100.0 | 4.29× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,020.0 | 1,635.0 | 4.29× faster |
| ix  | 3 elements | 2,146.1 | 497.7 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,279.2 | 296.2 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| broadcast to | 1,024 elements | 2,434.0 | 561.0 | 4.34× faster |
| expand dims | 1,024 elements | 1,521.0 | 350.0 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 797.3 | 183.3 | 4.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,150.0 | 1,400.0 | 4.39× faster |
| integer positive | 1,024 elements, int64 | 914.5 | 207.9 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| rad2deg | 1,024 elements | 2,003.6 | 455.3 | 4.40× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,895.0 | 6,320.0 | 4.41× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,050.0 | 690.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| full like | 3 elements | 1,229.0 | 277.0 | 4.44× faster |
| broadcast to | 3 elements | 2,431.5 | 547.5 | 4.44× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,490.0 | 2,585.0 | 4.44× faster |
| degrees | 1,024 elements | 2,061.0 | 463.5 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 4,600.0 | 4.46× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,720.0 | 6,220.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,050.0 | 2,700.0 | 4.46× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 400.0 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 4,500.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,650.0 | 5,700.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 829.9 | 184.4 | 4.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 837.5 | 185.6 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 834.5 | 184.8 | 4.52× faster |
| interp.unordered | 3 elements | 933.0 | 206.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,680.0 | 1,690.0 | 4.54× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,410.0 | 310.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| full | 1,024 elements | 1,265.5 | 274.0 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 846.9 | 183.3 | 4.62× faster |
| searchsorted | 1,024 elements | 16,213.5 | 3,508.5 | 4.62× faster |
| stack | 3 elements | 2,362.7 | 508.9 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,090.0 | 450.0 | 4.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| determinant | 32 × 32 | 10,665.0 | 2,294.3 | 4.65× faster |
| 2D vector addition | existing row, tuple as left operand | 845.3 | 181.6 | 4.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,590.0 | 2,060.0 | 4.66× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,890.0 | 6,200.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,600.0 | 5,050.0 | 4.67× faster |
| linalg.det | 32 × 32 | 10,767.0 | 2,303.4 | 4.67× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,705.0 | 6,140.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,550.0 | 1,400.0 | 4.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 5,400.0 | 4.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,100.0 | 660.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| interp | 3 elements | 1,033.0 | 219.0 | 4.72× faster |
| Output reuse: var | 512 × 3, float64 | 28,530.0 | 6,040.0 | 4.72× faster |
| integer divide | 3 elements, int64 | 992.6 | 210.0 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,080.0 | 440.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,300.0 | 4.73× faster |
| broadcast shapes | 3 elements | 1,385.0 | 292.0 | 4.74× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: radians | 512 × 3, float64 | 2,710.0 | 570.0 | 4.75× faster |
| integer true divide | 3 elements, int64 | 1,002.1 | 210.1 | 4.77× faster |
| Output reuse: std | 512 × 3, float64 | 29,610.0 | 6,200.0 | 4.78× faster |
| 3D vector addition | existing row, tuple as left operand | 878.2 | 183.7 | 4.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,915.0 | 400.0 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| broadcast shapes | 1,024 elements | 1,405.5 | 291.5 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| outer | 1,024 elements | 17,974.5 | 3,698.0 | 4.86× faster |
| Arguments: unique equal nan | 512 elements | 13,630.0 | 2,800.0 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 925.0 | 189.8 | 4.87× faster |
| full like | 1,024 elements | 1,569.5 | 321.0 | 4.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 883.5 | 180.5 | 4.89× faster |
| all | 1,024 elements | 3,366.8 | 685.7 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,050.0 | 4.95× faster |
| Arguments: var correction | 512 × 3, float64 | 27,755.0 | 5,590.0 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 921.5 | 185.1 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,505.0 | 700.0 | 5.01× faster |
| Arguments: std correction | 512 × 3, float64 | 28,600.0 | 5,690.0 | 5.03× faster |
| searchsorted | 3 elements | 1,058.5 | 210.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,700.0 | 4,100.0 | 5.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,300.0 | 5.07× faster |
| matmul | 3 elements | 965.4 | 190.2 | 5.08× faster |
| expand dims | 3 elements | 1,776.5 | 349.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,430.0 | 670.0 | 5.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,290.0 | 640.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,620.0 | 1,860.0 | 5.17× faster |
| Array method: mean | 1,024 elements | 2,715.5 | 525.0 | 5.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,415.0 | 2,400.0 | 5.17× faster |
| repeat | 3 elements | 1,085.5 | 209.5 | 5.18× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 210.0 | 5.19× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,300.0 | 3,900.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,100.0 | 5.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,900.0 | 1,130.0 | 5.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 929.6 | 177.3 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 4,050.0 | 5.26× faster |
| vecdot | 3 elements | 894.5 | 170.0 | 5.26× faster |
| 2D vector subtraction | existing row, tuple as right operand | 956.1 | 181.2 | 5.28× faster |
| Array protocol: repr | 1,024 int64 elements | 33,193.5 | 6,279.4 | 5.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,150.0 | 4,000.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 919.3 | 172.1 | 5.34× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,460.0 | 460.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,900.0 | 3,900.0 | 5.36× faster |
| where | 3 elements | 950.2 | 176.5 | 5.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| hstack | 1,024 elements | 2,318.6 | 427.8 | 5.42× faster |
| fabs | 1,024 elements | 2,832.0 | 522.5 | 5.42× faster |
| std | 1,024 elements | 12,084.0 | 2,219.5 | 5.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,360.0 | 800.0 | 5.45× faster |
| 2D vector cross product | pre-existing rows | 482.3 | 88.4 | 5.46× faster |
| 2D vector addition | existing row, tuple as right operand | 984.3 | 179.9 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 3,900.0 | 5.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,035.0 | 13,490.0 | 5.49× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 981.7 | 178.7 | 5.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| argmin | 3 elements | 1,139.0 | 206.5 | 5.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,310.0 | 780.0 | 5.53× faster |
| argmax | 3 elements | 1,154.0 | 208.5 | 5.53× faster |
| identity | 32 × 32 | 3,086.0 | 557.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,650.0 | 1,200.0 | 5.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,880.0 | 700.0 | 5.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,830.0 | 510.0 | 5.55× faster |
| integer operator.true divide | 3 elements, int64 | 1,047.2 | 188.7 | 5.55× faster |
| Output reuse: mean | 512 × 3, float64 | 10,460.0 | 1,880.0 | 5.56× faster |
| array | 1,024 elements | 34,772.0 | 6,246.4 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,030.0 | 1,260.0 | 5.58× faster |
| integer operator.matmul | 3 elements, int64 | 895.7 | 160.4 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| meshgrid | two 3-element vectors | 12,347.5 | 2,198.5 | 5.62× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,460.0 | 970.0 | 5.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,470.0 | 260.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,275.0 | 13,220.0 | 5.69× faster |
| argsort | 3 elements, non-monotonic | 1,274.0 | 222.5 | 5.73× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,180.0 | 11,350.0 | 5.74× faster |
| repeat | 1,024 elements | 7,102.0 | 1,235.0 | 5.75× faster |
| Output reuse: prod | 512 × 3, float64 | 6,600.0 | 1,145.0 | 5.76× faster |
| 3D vector subtraction | existing row, tuple as right operand | 1,080.7 | 184.6 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| sum | 1,024 elements | 1,742.8 | 295.1 | 5.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,610.0 | 3,300.0 | 5.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,410.0 | 740.0 | 5.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 715.0 | 6.00× faster |
| around | 3 elements | 1,086.5 | 180.0 | 6.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,770.0 | 1,120.0 | 6.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,900.0 | 1,800.0 | 6.06× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,205.0 | 11,510.0 | 6.10× faster |
| Array method: mean | 3 elements | 2,210.0 | 361.5 | 6.11× faster |
| zeros like: dtype=bool | 8 elements | 1,260.0 | 205.0 | 6.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: amax | 8 × 3, float64 | 2,170.0 | 350.0 | 6.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,740.0 | 280.0 | 6.21× faster |
| 3D vector addition | existing row, tuple as right operand | 1,132.4 | 181.6 | 6.24× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,100.0 | 8,800.0 | 6.26× faster |
| Output reuse: amin | 8 × 3, float64 | 2,135.0 | 340.0 | 6.28× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 210.0 | 6.33× faster |
| deg2rad | 1,024 elements | 2,054.1 | 322.0 | 6.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 57,200.0 | 8,900.0 | 6.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,100.0 | 3,900.0 | 6.44× faster |
| Array method: any | 1,024 elements | 2,395.0 | 370.5 | 6.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=float | 8 elements | 1,235.0 | 190.0 | 6.50× faster |
| radians | 1,024 elements | 2,005.9 | 307.2 | 6.53× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,225.0 | 3,090.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,970.0 | 450.0 | 6.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,790.0 | 270.0 | 6.63× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 600.0 | 6.67× faster |
| operator.matmul | 3 elements | 974.0 | 146.0 | 6.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,280.0 | 490.0 | 6.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,775.0 | 710.0 | 6.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,820.0 | 270.0 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,840.0 | 270.0 | 6.81× faster |
| Arguments: unique options | 512 elements | 32,850.0 | 4,820.0 | 6.82× faster |
| zeros like: dtype=float | 512 elements | 1,500.0 | 220.0 | 6.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,070.0 | 450.0 | 6.82× faster |
| zeros like: dtype=int | 8 elements | 1,300.0 | 190.0 | 6.84× faster |
| ones | 1,024 elements | 1,280.4 | 186.3 | 6.87× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,440.0 | 350.0 | 6.97× faster |
| zeros like: dtype=int | 512 elements | 1,470.0 | 210.0 | 7.00× faster |
| ones like | 1,024 elements | 1,737.5 | 248.0 | 7.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,875.0 | 410.0 | 7.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,575.0 | 4,760.0 | 7.05× faster |
| Array method: all | 3 elements | 1,445.5 | 203.7 | 7.10× faster |
| ravel multi index | 1,024 elements | 6,285.5 | 884.0 | 7.11× faster |
| argwhere | 1,024 elements | 7,281.7 | 1,023.7 | 7.11× faster |
| nansum | 1,024 elements, finite/NaN | 11,184.0 | 1,569.0 | 7.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,715.0 | 660.0 | 7.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,115.0 | 855.0 | 7.15× faster |
| ones like | 3 elements | 1,385.5 | 193.5 | 7.16× faster |
| prod | 3 elements | 1,435.0 | 198.5 | 7.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 650.0 | 7.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,540.0 | 1,040.0 | 7.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,800.0 | 1,900.0 | 7.26× faster |
| indices | 2 × 2 | 2,593.5 | 355.5 | 7.30× faster |
| inner | 3 elements | 949.5 | 129.5 | 7.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,650.0 | 1,450.0 | 7.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 240.0 | 7.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,400.0 | 450.0 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,645.0 | 610.0 | 7.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,510.0 | 195.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,015.0 | 260.0 | 7.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,420.0 | 570.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,300.0 | 3,600.0 | 7.86× faster |
| mean | 1,024 elements | 3,242.5 | 411.5 | 7.88× faster |
| round | 3 elements | 1,093.0 | 138.7 | 7.88× faster |
| zeros like | 1,024 elements | 1,416.7 | 179.7 | 7.88× faster |
| Arguments: interp period | 8 elements | 10,780.0 | 1,360.0 | 7.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,350.0 | 1,800.0 | 7.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 334,635.0 | 41,695.0 | 8.03× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,610.0 | 200.0 | 8.05× faster |
| cumsum | 3 elements | 1,657.0 | 205.5 | 8.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,020.0 | 250.0 | 8.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,905.0 | 600.0 | 8.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,435.0 | 660.0 | 8.23× faster |
| ones | 3 elements | 990.3 | 119.5 | 8.29× faster |
| isneginf | 3 elements | 1,572.5 | 189.0 | 8.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| diagflat | 32 elements | 5,186.5 | 619.5 | 8.37× faster |
| Output reuse: any | 8 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: all | 8 × 3, float64 | 2,090.0 | 245.0 | 8.53× faster |
| outer | 3 elements | 2,356.5 | 274.0 | 8.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| hstack | 3 elements | 1,624.7 | 187.4 | 8.67× faster |
| unique: return index | 8 elements | 5,610.0 | 640.0 | 8.77× faster |
| random.uniform | 3 elements | 2,121.5 | 242.0 | 8.77× faster |
| linspace | 1,024 elements | 6,443.9 | 728.8 | 8.84× faster |
| clip | 3 elements | 2,059.6 | 232.6 | 8.85× faster |
| dot | 3 elements | 713.7 | 80.6 | 8.85× faster |
| tile | 1,024 elements | 3,377.0 | 377.0 | 8.96× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,560.0 | 6,605.0 | 9.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,450.0 | 600.0 | 9.08× faster |
| interp.periodic | 3 elements | 11,256.5 | 1,236.5 | 9.10× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,285.0 | 6,720.0 | 9.12× faster |
| any | 3 elements | 2,294.5 | 251.0 | 9.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,130.0 | 6,210.0 | 9.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 400.0 | 9.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,105.0 | 6,170.0 | 9.26× faster |
| linspace: dtype=int64 | 8 samples | 6,485.0 | 700.0 | 9.26× faster |
| zeros like | 3 elements | 1,125.0 | 120.0 | 9.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,805.0 | 6,360.0 | 9.40× faster |
| linspace: dtype=float64 | 8 samples | 5,680.0 | 600.0 | 9.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,895.0 | 200.0 | 9.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,085.0 | 220.0 | 9.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,100.0 | 1,800.0 | 9.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,280.0 | 6,345.0 | 9.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 170.0 | 9.53× faster |
| ptp | 3 elements | 2,540.5 | 266.0 | 9.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,800.0 | 9.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,075.0 | 6,250.0 | 9.61× faster |
| diagflat | 3 elements | 4,671.5 | 485.5 | 9.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,750.0 | 9.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,420.0 | 560.0 | 9.68× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,825.0 | 6,145.0 | 9.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,370.0 | 540.0 | 9.94× faster |
| Array method: sum | 3 elements | 1,236.4 | 124.1 | 9.96× faster |
| 2D vector dot product | pre-existing rows | 792.4 | 79.1 | 10.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,700.0 | 10.06× faster |
| amax | 3 elements | 1,327.3 | 130.8 | 10.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,695.0 | 2,095.0 | 10.36× faster |
| amin | 3 elements | 1,355.4 | 130.7 | 10.37× faster |
| cumprod | 3 elements | 1,445.5 | 139.0 | 10.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,170.0 | 400.0 | 10.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,540.0 | 1,960.0 | 10.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,035.0 | 1,980.0 | 10.62× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,130.0 | 200.0 | 10.65× faster |
| Output reuse: all | 512 × 3, float64 | 9,910.0 | 930.0 | 10.66× faster |
| isposinf | 3 elements | 2,090.5 | 193.5 | 10.80× faster |
| squared length | 3 elements | 811.3 | 74.9 | 10.83× faster |
| sum | 3 elements | 1,451.9 | 132.7 | 10.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,385.0 | 400.0 | 10.96× faster |
| linspace: dtype=bool | 8 samples | 5,970.0 | 540.0 | 11.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,985.0 | 1,590.0 | 11.31× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,330.0 | 290.0 | 11.48× faster |
| 3D vector dot product | pre-existing rows | 930.1 | 80.0 | 11.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,560.0 | 220.0 | 11.64× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,410.0 | 290.0 | 11.76× faster |
| unique: axis=0, return counts | 512 × 2 | 265,515.0 | 22,455.0 | 11.82× faster |
| mean | 3 elements | 2,761.5 | 233.0 | 11.85× faster |
| linspace: endpoint=False | 8 samples | 4,650.0 | 390.0 | 11.92× faster |
| linspace: retstep=True | 8 samples | 5,050.0 | 420.0 | 12.02× faster |
| nansum | 3 elements, finite/NaN | 4,494.0 | 370.0 | 12.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 1,050.0 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,150.0 | 1,000.0 | 13.15× faster |
| tile | 3 elements | 2,786.0 | 209.5 | 13.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 302,150.0 | 22,495.0 | 13.43× faster |
| unique: axis=0, return index | 512 × 2 | 289,365.0 | 21,455.0 | 13.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 1,000.0 | 13.60× faster |
| 2D vector squared length | pre-existing rows | 931.3 | 68.3 | 13.64× faster |
| unravel index | 1,024 elements | 15,435.0 | 1,122.5 | 13.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,270.0 | 4,340.0 | 13.89× faster |
| 3D vector squared length | pre-existing rows | 964.6 | 69.4 | 13.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,710.0 | 4,300.0 | 14.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 400.0 | 14.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,150.0 | 1,000.0 | 14.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,150.0 | 1,000.0 | 14.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,550.0 | 250.0 | 14.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,920.0 | 4,280.0 | 14.23× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,530.0 | 4,230.0 | 14.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,350.0 | 1,000.0 | 14.35× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,930.0 | 200.0 | 14.65× faster |
| distance | 3 elements | 1,955.1 | 132.0 | 14.81× faster |
| Output reuse: mean | 8 × 3, float64 | 4,175.0 | 280.0 | 14.91× faster |
| linalg.norm | 3 elements | 1,438.6 | 95.4 | 15.08× faster |
| squared distance | 3 elements | 1,349.1 | 89.0 | 15.16× faster |
| argwhere | 3 elements | 2,273.7 | 149.9 | 15.17× faster |
| all | 3 elements | 2,113.8 | 137.2 | 15.41× faster |
| any | 1,024 elements | 3,965.0 | 250.5 | 15.83× faster |
| random.randint | 3 elements | 4,753.0 | 299.5 | 15.87× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,540.0 | 220.0 | 16.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,270.0 | 3,450.0 | 16.60× faster |
| determinant | 3 × 3 | 2,896.7 | 173.9 | 16.66× faster |
| roll | 1,024 elements | 9,665.5 | 579.5 | 16.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,150.0 | 900.0 | 16.83× faster |
| 2D vector distance | pre-existing rows | 2,412.5 | 143.0 | 16.87× faster |
| linalg.det | 3 × 3 | 2,927.8 | 173.1 | 16.91× faster |
| 3D vector distance | pre-existing rows | 2,467.2 | 145.5 | 16.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,785.0 | 980.0 | 17.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,150.0 | 300.0 | 17.17× faster |
| normalize | 3 elements | 2,233.6 | 129.2 | 17.29× faster |
| nanmax | 3 elements, finite/NaN | 2,760.0 | 159.0 | 17.36× faster |
| Output reuse: var | 8 × 3, float64 | 10,415.0 | 595.0 | 17.50× faster |
| Output reuse: any | 512 × 3, float64 | 9,690.0 | 550.0 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,100.0 | 850.0 | 17.76× faster |
| nanmin | 3 elements, finite/NaN | 3,000.5 | 168.0 | 17.86× faster |
| 3D vector length (norm) | pre-existing rows | 1,656.7 | 92.7 | 17.87× faster |
| Output reuse: std | 8 × 3, float64 | 11,125.0 | 620.0 | 17.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,550.0 | 800.0 | 18.19× faster |
| unique: return counts | 8 elements | 9,875.0 | 530.0 | 18.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,100.0 | 700.0 | 18.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,150.0 | 700.0 | 18.79× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,320.0 | 280.0 | 19.00× faster |
| roll | 3 elements | 8,225.5 | 430.5 | 19.11× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,640.0 | 240.0 | 19.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,550.0 | 800.0 | 19.44× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,755.0 | 2,800.0 | 19.91× faster |
| 3D vector squared distance | pre-existing rows | 1,740.5 | 87.3 | 19.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 700.0 | 20.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,200.0 | 800.0 | 20.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,015.0 | 2,790.0 | 20.44× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,815.0 | 850.0 | 20.96× faster |
| linspace | 3 elements | 5,238.9 | 249.3 | 21.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,750.0 | 600.0 | 21.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,110.0 | 2,730.0 | 21.29× faster |
| 2D vector squared distance | pre-existing rows | 1,834.3 | 85.4 | 21.48× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,000.0 | 600.0 | 21.67× faster |
| Arguments: unique equal nan | 8 elements | 9,465.0 | 430.0 | 22.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,400.0 | 600.0 | 22.33× faster |
| 2D vector length (norm) | pre-existing rows | 2,043.2 | 91.2 | 22.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,600.0 | 500.0 | 23.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,490.0 | 450.0 | 23.31× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,000.0 | 600.0 | 23.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,850.0 | 500.0 | 23.70× faster |
| 3D vector normalization | pre-existing rows | 2,977.4 | 125.0 | 23.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,400.0 | 600.0 | 24.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: unique options | 8 elements | 18,255.0 | 760.0 | 24.02× faster |
| Arguments: var correction | 8 × 3, float64 | 10,465.0 | 430.0 | 24.34× faster |
| Array protocol: contains | 3 int64 elements | 1,759.8 | 71.1 | 24.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,225.0 | 410.0 | 24.94× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,180.0 | 440.0 | 25.41× faster |
| 2D vector normalization | pre-existing rows | 3,207.8 | 123.0 | 26.08× faster |
| Arguments: std correction | 8 × 3, float64 | 11,095.0 | 410.0 | 27.06× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,140.0 | 400.0 | 27.85× faster |
| unique | 3 elements | 7,400.0 | 251.7 | 29.40× faster |
| isclose | 3 elements | 16,618.0 | 544.5 | 30.52× faster |
| std | 3 elements | 9,857.5 | 294.0 | 33.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,235.0 | 950.0 | 44.46× faster |
| unique: axis=0, return index | 8 × 2 | 32,540.0 | 660.0 | 49.30× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 54,745.0 | 1,010.0 | 54.20× faster |
| unique: axis=0, return counts | 8 × 2 | 39,940.0 | 660.0 | 60.52× faster |
| allclose | 3 elements | 18,865.0 | 290.0 | 65.05× faster |
| cross | 3 elements | 17,034.0 | 131.5 | 129.54× faster |
| 3D vector cross product | pre-existing rows | 19,940.0 | 146.2 | 136.39× faster |
| Array protocol: repr | 3 int64 elements | 22,120.5 | 105.0 | 210.67× faster |
| coplanar | 4 points | 22,922.0 | 72.5 | 316.17× faster |
| coplanar | 1,024 points | 1,525,026.5 | 2,073.0 | 735.66× faster |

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
