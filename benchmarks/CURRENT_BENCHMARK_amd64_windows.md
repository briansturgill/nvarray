# nvarray full benchmark (amd64, windows)

**2026-12-16 01:17 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **4.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,900.0 | 1.05× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 26,160.0 | 27,535.0 | 1.05× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,260.0 | 6,560.0 | 1.05× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,080.0 | 10,380.0 | 1.03× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,020.0 | 13,340.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 92.0 | 94.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 94.5 | 1.02× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 27,305.0 | 27,625.0 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,400.0 | 13,500.0 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 52.8 | 52.8 | same speed |
| Output reuse: arctan | 512 × 3, float64 | 7,965.0 | 7,900.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.3 | 52.7 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,795.0 | 9,670.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 12,330.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,730.0 | 72,495.0 | 1.02× faster |
| arcsin | 1,024 elements | 6,681.5 | 6,567.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,800.0 | 13,500.0 | 1.02× faster |
| divmod | 1,024 elements | 14,088.0 | 13,747.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,900.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 99.2 | 96.5 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 7,970.0 | 7,750.0 | 1.03× faster |
| log2 | 1,024 elements | 8,948.5 | 8,687.5 | 1.03× faster |
| arctan2 | 1,024 elements | 13,609.0 | 13,202.5 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,570.0 | 8,310.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 9,100.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 254.9 | 246.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,400.0 | 1.04× faster |
| pow | 1,024 elements | 17,807.0 | 17,104.5 | 1.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,550.0 | 72,370.0 | 1.04× faster |
| log10 | 1,024 elements | 5,926.5 | 5,657.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,600.0 | 10,100.0 | 1.05× faster |
| power | 1,024 elements | 17,949.5 | 17,076.0 | 1.05× faster |
| expm1 | 1,024 elements | 6,301.5 | 5,990.5 | 1.05× faster |
| tan | 1,024 elements | 6,276.2 | 5,944.4 | 1.06× faster |
| arcsinh | 1,024 elements | 18,512.0 | 17,525.0 | 1.06× faster |
| sin out | 512 elements | 2,950.0 | 2,790.0 | 1.06× faster |
| cos | 1,024 elements | 4,271.4 | 4,031.9 | 1.06× faster |
| Output reuse: exp | 512 × 3, float64 | 7,580.0 | 7,130.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,800.0 | 18,600.0 | 1.06× faster |
| log1p | 1,024 elements | 7,723.5 | 7,249.0 | 1.07× faster |
| sinh | 1,024 elements | 8,608.0 | 8,053.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 3,600.0 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,350.0 | 1.07× faster |
| log | 1,024 elements | 5,833.0 | 5,445.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,350.0 | 8,700.0 | 1.07× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 1,200.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,380.0 | 18,930.0 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 9,100.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,685.0 | 8,985.0 | 1.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,780.0 | 21,815.0 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| arccos | 1,024 elements | 6,588.0 | 6,004.2 | 1.10× faster |
| exp | 1,024 elements | 5,336.0 | 4,861.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 900.6 | 815.0 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,900.0 | 1.11× faster |
| arctan | 1,024 elements | 5,985.0 | 5,414.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 337.9 | 304.1 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,500.0 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,260.0 | 8,310.0 | 1.11× faster |
| Array method: tolist | 3 elements | 135.4 | 121.4 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,764.5 | 78,677.0 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,360.0 | 72,475.0 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| bincount | 1,024 elements | 1,660.0 | 1,462.0 | 1.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,220.0 | 72,185.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 198.0 | 173.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| operator.divmod | 1,024 elements | 9,158.8 | 8,002.0 | 1.14× faster |
| integer divmod | 1,024 elements, int64 | 9,117.1 | 7,943.7 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,115.5 | 66,126.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 8,500.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,605.4 | 2,255.5 | 1.16× faster |
| integer equal | 1,024 elements, int64 | 764.2 | 660.8 | 1.16× faster |
| hypot | 1,024 elements | 5,462.2 | 4,693.5 | 1.16× faster |
| floor divide | 1,024 elements | 14,938.0 | 12,819.5 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,901.0 | 14,490.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 590.0 | 1.17× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,600.0 | 6,490.0 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,250.0 | 2,770.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,900.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,273.0 | 57,767.0 | 1.18× faster |
| integer not equal | 1,024 elements, int64 | 781.3 | 660.6 | 1.18× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 700.0 | 1.19× faster |
| Output reuse: sin | 512 × 3, float64 | 4,995.0 | 4,205.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,290.5 | 45,637.5 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 12,500.0 | 1.19× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 1,280.0 | 1.20× faster |
| vecdot | 1,024 elements | 998.5 | 835.0 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 794.1 | 659.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 844.5 | 694.6 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 804.5 | 661.1 | 1.22× faster |
| integer less | 1,024 elements, int64 | 804.0 | 660.3 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| sin | 1,024 elements | 4,241.4 | 3,466.7 | 1.22× faster |
| logical and | 1,024 elements | 1,541.4 | 1,254.9 | 1.23× faster |
| Array method: transpose | 1,024 elements | 242.0 | 197.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,635.0 | 3,770.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 640.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,500.0 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,845.0 | 11,120.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 13,100.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,630.0 | 1,300.0 | 1.25× faster |
| Array method: transpose | 3 elements | 246.0 | 196.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,900.0 | 1.26× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,200.0 | 8,900.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 4,000.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,050.0 | 4,000.0 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,100.0 | 4,800.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,800.0 | 17,050.0 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 12,800.0 | 1.29× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,020.0 | 4,670.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,250.0 | 17,200.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,400.0 | 17,950.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,600.0 | 18,100.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,200.0 | 10,870.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,650.0 | 17,300.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 17,400.0 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,455.0 | 1,110.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,955.0 | 2,250.0 | 1.31× faster |
| invert | 1,024 elements | 1,042.7 | 793.7 | 1.31× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,050.0 | 12,200.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,900.0 | 17,400.0 | 1.32× faster |
| integer operator.greater equal | 1,024 elements, int64 | 855.3 | 646.4 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 7,100.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,300.0 | 16,800.0 | 1.33× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,320.0 | 3,250.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,300.0 | 1.33× faster |
| fmax | 1,024 elements | 925.5 | 691.5 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.5 | 131.0 | 1.34× faster |
| bitwise invert | 1,024 elements | 1,042.5 | 777.7 | 1.34× faster |
| integer operator.less | 1,024 elements, int64 | 858.7 | 640.0 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 11,100.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 7,150.0 | 1.34× faster |
| integer operator.equal | 1,024 elements, int64 | 903.2 | 671.3 | 1.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 520.0 | 1.35× faster |
| bitwise not | 1,024 elements | 1,049.9 | 778.1 | 1.35× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,440.0 | 4,760.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 650.0 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 420.0 | 1.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,700.0 | 14,400.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 605.0 | 1.37× faster |
| minimum | 1,024 elements | 808.9 | 589.4 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| maximum | 1,024 elements | 816.0 | 592.8 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,050.0 | 7,300.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 883.0 | 640.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,350.0 | 4,600.0 | 1.38× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 420.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,400.0 | 6,800.0 | 1.38× faster |
| fmin.different | 1,024 elements | 881.5 | 636.5 | 1.38× faster |
| integer operator.not equal | 1,024 elements, int64 | 872.5 | 625.1 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,050.0 | 7,200.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,275.0 | 2,346.1 | 1.40× faster |
| copysign | 1,024 elements | 2,902.0 | 2,075.0 | 1.40× faster |
| logical not | 1,024 elements | 1,219.5 | 870.5 | 1.40× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,780.0 | 1,270.0 | 1.40× faster |
| ceil | 1,024 elements | 740.3 | 527.6 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,200.0 | 855.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,200.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,150.0 | 7,200.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 6,800.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,400.0 | 12,300.0 | 1.41× faster |
| integer operator.invert | 1,024 elements, int64 | 1,078.3 | 761.3 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 7,200.0 | 1.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,400.0 | 14,400.0 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 600.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,100.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,745.0 | 4,750.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 380.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| fmin | 1,024 elements | 982.5 | 686.0 | 1.43× faster |
| float64 | scalar 3 | 139.0 | 97.0 | 1.43× faster |
| float64 | scalar 1,024 | 139.0 | 97.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 10,850.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 4,300.0 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,380.0 | 4,410.0 | 1.45× faster |
| iterable | 1,024 elements | 129.0 | 89.0 | 1.45× faster |
| divide | 1,024 elements | 1,021.6 | 704.4 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,600.0 | 1.46× faster |
| true divide | 1,024 elements | 1,028.6 | 702.7 | 1.46× faster |
| iterable | 3 elements | 130.5 | 89.0 | 1.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,450.0 | 11,200.0 | 1.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,605.0 | 18,745.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 12,900.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 12,900.0 | 1.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 13,000.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| Array method: reshape | 1,024 elements | 226.1 | 151.8 | 1.49× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,000.0 | 15,400.0 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 4,000.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,650.0 | 11,100.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 13,400.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,400.0 | 13,400.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 4,000.0 | 1.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 1,880.0 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,710.0 | 1,120.0 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 7,951.2 | 5,191.8 | 1.53× faster |
| fromiter | 1,024 elements | 17,799.0 | 11,622.0 | 1.53× faster |
| trunc | 1,024 elements | 778.0 | 508.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 12,600.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 14,100.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 4,500.0 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 804.8 | 524.6 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 1,070.0 | 1.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,880.0 | 19,375.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,730.0 | 1,120.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,710.0 | 1,105.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 13,500.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| sqrt | 1,024 elements | 1,167.1 | 753.6 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,100.0 | 2,000.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 8,056.0 | 5,196.9 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| add | 3 elements | 423.3 | 272.1 | 1.56× faster |
| multiply | 3 elements | 419.1 | 269.4 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,850.0 | 12,100.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 4,300.0 | 1.56× faster |
| Arguments: fromiter count | 512 Python integers | 9,200.0 | 5,900.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,000.0 | 14,100.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,520.0 | 4,165.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,000.0 | 1.57× faster |
| power | 3 elements | 497.3 | 317.0 | 1.57× faster |
| subtract | 3 elements | 420.5 | 268.0 | 1.57× faster |
| atleast 1d | 3 elements | 301.5 | 192.0 | 1.57× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,400.0 | 1.57× faster |
| Array method: ravel | 1,024 elements | 148.0 | 93.9 | 1.58× faster |
| pow | 3 elements | 492.2 | 312.0 | 1.58× faster |
| Array method: ravel | 3 elements | 148.5 | 94.1 | 1.58× faster |
| atleast 1d | 1,024 elements | 301.5 | 191.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,900.0 | 1.59× faster |
| logical xor | 1,024 elements | 1,971.1 | 1,240.2 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,500.0 | 1.60× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 780.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,850.0 | 13,000.0 | 1.60× faster |
| sqrt out | 512 elements | 820.0 | 510.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,550.0 | 1.61× faster |
| Array method: reshape | 3 elements | 216.6 | 134.7 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| bitwise and | 1,024 elements | 1,083.8 | 669.3 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| around.decimals | 1,024 elements | 4,084.0 | 2,516.5 | 1.62× faster |
| Array method: prod | 1,024 elements | 1,850.0 | 1,138.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,250.0 | 1.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,200.0 | 3,800.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 425.0 | 260.0 | 1.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 15,100.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| round.decimals | 1,024 elements | 4,106.0 | 2,508.5 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 15,800.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,050.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,300.0 | 16,000.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| Output reuse: arccos | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 13,850.0 | 1.65× faster |
| floor | 1,024 elements | 744.1 | 451.9 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 249.5 | 151.5 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 940.0 | 1.65× faster |
| integer maximum | 1,024 elements, int64 | 853.1 | 516.9 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: tan | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,500.0 | 1.66× faster |
| remainder | 3 elements | 465.4 | 280.6 | 1.66× faster |
| arange | 1,024 elements | 806.6 | 485.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,100.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,950.0 | 2,370.0 | 1.67× faster |
| rint | 1,024 elements | 782.0 | 468.0 | 1.67× faster |
| mod | 3 elements | 467.8 | 279.9 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,750.0 | 15,400.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 249.5 | 148.5 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 15,800.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,450.0 | 15,700.0 | 1.68× faster |
| negative | 1,024 elements | 688.5 | 408.3 | 1.69× faster |
| bitwise xor | 1,024 elements | 1,130.1 | 669.8 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,050.0 | 2,400.0 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,385.0 | 1,410.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,500.0 | 13,300.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,600.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,900.0 | 15,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,550.0 | 13,300.0 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,840.0 | 2,850.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,845.0 | 1,670.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,700.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 980.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,300.0 | 13,600.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 13,050.0 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,870.0 | 1,670.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,400.0 | 13,600.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 15,600.0 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.0 | 15,800.0 | 1.73× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 480.0 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,850.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 1,090.0 | 630.0 | 1.73× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| logical or | 1,024 elements | 1,541.7 | 882.3 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,245.2 | 2,404.7 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 1,069.7 | 604.2 | 1.77× faster |
| zeros | 3 elements | 187.4 | 105.5 | 1.78× faster |
| flip | 1,024 elements | 496.5 | 279.5 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| nvarray | 3 elements | 191.7 | 107.8 | 1.78× faster |
| add | 1,024 elements | 785.4 | 441.5 | 1.78× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| frombuffer | 1,024 elements | 273.5 | 153.5 | 1.78× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| integer true divide | 1,024 elements, int64 | 2,585.7 | 1,449.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| flip | 3 elements | 496.0 | 277.5 | 1.79× faster |
| frombuffer | 3 elements | 270.0 | 151.0 | 1.79× faster |
| where(condition): 1d | 8 elements | 430.0 | 240.0 | 1.79× faster |
| var | 1,024 elements | 11,821.5 | 6,598.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| subtract | 1,024 elements | 784.0 | 437.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 790.0 | 440.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,170.0 | 7,320.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,578.4 | 1,432.1 | 1.80× faster |
| empty | 3 elements | 188.1 | 104.4 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,330.0 | 15,155.0 | 1.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,445.0 | 4,120.0 | 1.81× faster |
| true divide | 3 elements | 415.3 | 229.8 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| interp.periodic | 1,024 elements | 49,488.5 | 27,345.5 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 580.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,150.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,595.0 | 15,170.0 | 1.82× faster |
| trunc | 3 elements | 440.5 | 242.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,500.0 | 1.82× faster |
| copysign | 3 elements | 462.0 | 253.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| zeros | 1,024 elements | 327.4 | 178.8 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| sign | 1,024 elements | 1,566.5 | 851.8 | 1.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,230.0 | 15,335.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 4,400.0 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 440.0 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| squeeze | 1 × 3 | 367.0 | 199.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,600.0 | 1.85× faster |
| absolute | 1,024 elements | 722.5 | 390.7 | 1.85× faster |
| fabs | 3 elements | 395.5 | 213.5 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| ndim | 1,024 elements | 209.5 | 113.0 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 3,734.4 | 2,012.9 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| abs | 1,024 elements | 723.9 | 389.4 | 1.86× faster |
| integer absolute | 1,024 elements, int64 | 1,049.9 | 564.1 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 465.9 | 250.3 | 1.86× faster |
| ndim | 3 elements | 209.5 | 112.5 | 1.86× faster |
| floor divide | 3 elements | 469.1 | 251.8 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,150.0 | 3,300.0 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,061.7 | 569.2 | 1.87× faster |
| arcsinh | 3 elements | 439.5 | 235.0 | 1.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,240.0 | 662.8 | 1.87× faster |
| divide | 3 elements | 417.8 | 223.1 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| unique | 1,024 elements | 14,130.5 | 7,531.2 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,092.7 | 3,778.0 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 486.3 | 258.8 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| fmax | 3 elements | 491.5 | 261.0 | 1.88× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,790.0 | 950.0 | 1.88× faster |
| multiply | 1,024 elements | 814.1 | 431.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| operator.xor | 1,024 elements | 1,215.3 | 643.3 | 1.89× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,700.7 | 1,428.9 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| not equal | 1,024 elements | 714.1 | 377.2 | 1.89× faster |
| square | 3 elements | 408.0 | 215.5 | 1.89× faster |
| fmin | 3 elements | 492.5 | 260.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| empty like | 3 elements | 333.0 | 175.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| 3D vector addition | pre-existing rows | 497.2 | 261.1 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,150.0 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| sin out | 8 elements | 420.0 | 220.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,200.0 | 1.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,670.0 | 5,065.0 | 1.91× faster |
| greater equal | 1,024 elements | 690.8 | 361.5 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 487.7 | 255.0 | 1.91× faster |
| fromiter | 3 elements | 650.5 | 340.0 | 1.91× faster |
| less equal | 1,024 elements | 723.2 | 377.9 | 1.91× faster |
| Array method: min | 1,024 elements | 924.4 | 482.6 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,110.0 | 12,055.0 | 1.92× faster |
| size | 1,024 elements | 250.5 | 130.5 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| diagonal | 1 × 3 | 692.0 | 360.0 | 1.92× faster |
| linalg.norm | 1,024 elements | 1,642.0 | 851.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,250.0 | 2,720.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,900.0 | 1.93× faster |
| diagonal | 32 × 32 | 715.5 | 370.0 | 1.93× faster |
| 2D vector addition | pre-existing rows | 499.1 | 257.9 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 900.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 365.0 | 1.95× faster |
| size | 3 elements | 252.0 | 129.5 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,050.0 | 1.95× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,150.0 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,780.0 | 7,050.0 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,050.0 | 1,560.0 | 1.96× faster |
| isscalar | 3 elements | 607.0 | 309.5 | 1.96× faster |
| greater | 1,024 elements | 723.9 | 368.5 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,500.0 | 1,270.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 12,950.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,250.0 | 5,200.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,500.0 | 3,800.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 505.0 | 255.0 | 1.98× faster |
| Arguments: take clip | 8 × 3, float64 | 1,290.0 | 650.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,150.0 | 3,600.0 | 1.99× faster |
| isscalar | 1,024 elements | 580.5 | 291.5 | 1.99× faster |
| nvarray | 1,024 elements | 328.7 | 164.6 | 2.00× faster |
| concatenate | 3 elements | 793.5 | 397.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,200.0 | 12,600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 490.0 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,520.0 | 14,745.0 | 2.00× faster |
| mod | 1,024 elements | 14,831.0 | 7,398.6 | 2.00× faster |
| equal | 1,024 elements | 719.7 | 358.5 | 2.01× faster |
| remainder | 1,024 elements | 14,854.0 | 7,397.5 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 2,250.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,250.0 | 2,100.0 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 2,000.0 | 2.02× faster |
| arcsin | 3 elements | 421.5 | 208.0 | 2.03× faster |
| sinh | 3 elements | 441.0 | 217.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| Array method: max | 1,024 elements | 929.5 | 457.4 | 2.03× faster |
| empty | 1,024 elements | 232.9 | 114.4 | 2.04× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 730.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,400.0 | 2.04× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 410.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: positive | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,150.0 | 2,500.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,200.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,735.0 | 2,780.0 | 2.06× faster |
| rint | 3 elements | 407.5 | 197.5 | 2.06× faster |
| arctan | 3 elements | 400.0 | 193.5 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 2,950.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 511.3 | 246.4 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,890.0 | 1,870.0 | 2.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,280.0 | 615.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,400.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| less | 1,024 elements | 721.7 | 345.9 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| log1p | 3 elements | 405.0 | 194.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 462.8 | 221.5 | 2.09× faster |
| expm1 | 3 elements | 427.5 | 204.5 | 2.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,650.0 | 2,700.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,430.0 | 2,590.0 | 2.10× faster |
| bitwise or | 1,024 elements | 1,141.1 | 544.1 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 12,300.0 | 2.10× faster |
| normalize | 1,024 elements | 3,391.8 | 1,615.3 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| Array method: copy | 3 elements | 274.5 | 130.6 | 2.10× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,245.0 | 590.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| exp | 3 elements | 431.0 | 204.0 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 460.3 | 217.7 | 2.11× faster |
| var | 3 elements | 10,407.5 | 4,919.5 | 2.12× faster |
| isnan | 1,024 elements | 872.0 | 412.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 850.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,535.0 | 720.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| logical xor | 3 elements | 423.6 | 198.5 | 2.13× faster |
| log2 | 3 elements | 421.5 | 197.5 | 2.13× faster |
| Array method: flatten | 3 elements | 276.4 | 129.4 | 2.14× faster |
| rad2deg | 3 elements | 383.2 | 179.3 | 2.14× faster |
| degrees | 3 elements | 386.0 | 180.6 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,146.2 | 535.1 | 2.14× faster |
| logical or | 3 elements | 426.4 | 199.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,800.0 | 2.15× faster |
| log | 3 elements | 421.0 | 196.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| array | 3 elements | 400.2 | 186.0 | 2.15× faster |
| log10 | 3 elements | 429.5 | 199.5 | 2.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| fmin.different | 3 elements | 466.5 | 216.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 438.4 | 203.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,800.0 | 2.17× faster |
| in-place power | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 1,132.6 | 522.1 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 3,500.0 | 2.17× faster |
| prod | 1,024 elements | 2,582.5 | 1,188.5 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,350.0 | 620.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,050.0 | 9,200.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,650.0 | 2.18× faster |
| radians | 3 elements | 381.8 | 174.9 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,700.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,700.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 417.3 | 190.6 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,555.0 | 710.0 | 2.19× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,490.0 | 680.0 | 2.19× faster |
| Array method: astype | 1,024 elements | 994.2 | 452.9 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,120.0 | 510.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.0 | 440.0 | 2.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,655.0 | 750.0 | 2.21× faster |
| deg2rad | 3 elements | 386.2 | 174.9 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,350.0 | 11,900.0 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 433.5 | 195.6 | 2.22× faster |
| Output reuse: add | 512 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,450.0 | 11,900.0 | 2.22× faster |
| atleast 2d | 1,024 elements | 612.5 | 275.5 | 2.22× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,580.0 | 710.0 | 2.23× faster |
| isinf | 3 elements | 393.0 | 176.5 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,500.0 | 8,300.0 | 2.23× faster |
| matmul | 1,024 elements | 1,083.5 | 486.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,000.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,990.0 | 890.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,550.0 | 11,850.0 | 2.24× faster |
| square | 1,024 elements | 786.5 | 351.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,000.0 | 11,600.0 | 2.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,660.0 | 740.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 3,000.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: take | 8 × 3, float64 | 1,960.0 | 870.0 | 2.25× faster |
| integer remainder | 1,024 elements, int64 | 7,926.6 | 3,517.2 | 2.25× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,315.0 | 13,890.0 | 2.25× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| atleast 2d | 3 elements | 618.5 | 274.0 | 2.26× faster |
| where(condition): 2d | 512 × 2 | 6,390.0 | 2,825.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer less | 3 elements, int64 | 414.4 | 183.1 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| cumprod | 1,024 elements | 4,948.4 | 2,172.9 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| integer remainder | 3 elements, int64 | 429.7 | 188.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| integer mod | 1,024 elements, int64 | 7,993.3 | 3,504.2 | 2.28× faster |
| Arguments: index range | 512 × 3, float64 | 29,555.0 | 12,935.0 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,120.0 | 490.0 | 2.29× faster |
| arctan2 | 3 elements | 461.8 | 202.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 8,300.0 | 2.29× faster |
| argmax | 1,024 elements | 1,348.5 | 589.0 | 2.29× faster |
| isfinite | 1,024 elements | 960.0 | 419.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,250.0 | 8,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,029.0 | 3,496.2 | 2.30× faster |
| right shift | 3 elements | 419.3 | 182.3 | 2.30× faster |
| isfinite | 3 elements | 408.5 | 177.5 | 2.30× faster |
| Output reuse: less equal | 512 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| integer equal | 3 elements, int64 | 415.6 | 180.5 | 2.30× faster |
| integer power | 3 elements, int64 | 413.1 | 179.1 | 2.31× faster |
| in-place mod | 1,024 elements | 9,000.0 | 3,900.0 | 2.31× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 650.0 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 422.8 | 182.9 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 11,200.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| signbit | 3 elements | 402.0 | 173.5 | 2.32× faster |
| integer pow | 3 elements, int64 | 413.9 | 178.6 | 2.32× faster |
| integer not equal | 3 elements, int64 | 421.2 | 181.6 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 11,500.0 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 8,200.0 | 2.33× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,189.3 | 510.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| bitwise xor | 3 elements | 417.0 | 178.1 | 2.34× faster |
| empty like | 1,024 elements | 392.5 | 167.5 | 2.34× faster |
| greater equal | 3 elements | 423.6 | 180.7 | 2.34× faster |
| not equal | 3 elements | 439.1 | 187.1 | 2.35× faster |
| bitwise and | 3 elements | 420.6 | 179.2 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 2,000.0 | 2.35× faster |
| integer mod | 3 elements, int64 | 432.9 | 184.2 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| less | 3 elements | 434.5 | 184.5 | 2.36× faster |
| integer add | 3 elements, int64 | 414.7 | 175.8 | 2.36× faster |
| Output reuse: amax | 512 × 3, float64 | 15,905.0 | 6,740.0 | 2.36× faster |
| less equal | 3 elements | 433.8 | 183.8 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| isnan | 3 elements | 385.0 | 162.5 | 2.37× faster |
| hypot | 3 elements | 432.4 | 182.4 | 2.37× faster |
| concatenate | 1,024 elements | 1,499.5 | 632.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| equal | 3 elements | 438.7 | 184.6 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,144.7 | 902.2 | 2.38× faster |
| dot | 1,024 elements | 875.0 | 367.7 | 2.38× faster |
| left shift | 3 elements | 426.4 | 178.6 | 2.39× faster |
| greater | 3 elements | 438.8 | 183.7 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 180.0 | 2.39× faster |
| squeeze | 1 × 16 × 64 | 373.0 | 156.0 | 2.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 330.0 | 2.39× faster |
| floor | 3 elements | 393.4 | 164.1 | 2.40× faster |
| integer pow | 1,024 elements, int64 | 2,132.0 | 889.2 | 2.40× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,935.0 | 4,140.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| bitwise or | 3 elements | 432.4 | 179.1 | 2.41× faster |
| operator.matmul | 1,024 elements | 1,083.5 | 448.5 | 2.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 810.0 | 335.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 696.6 | 287.6 | 2.42× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,355.0 | 5,510.0 | 2.42× faster |
| ceil | 3 elements | 393.4 | 162.3 | 2.42× faster |
| signbit | 1,024 elements | 957.5 | 395.0 | 2.42× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 400.0 | 2.43× faster |
| Array method: astype | 3 elements | 372.1 | 153.4 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,000.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| integer greater | 3 elements, int64 | 431.2 | 177.5 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 8,750.0 | 3,600.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 2,200.0 | 2.43× faster |
| minimum | 3 elements | 436.6 | 179.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,500.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 390.0 | 2.44× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,560.0 | 640.0 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| copy | 3 elements | 497.0 | 203.5 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,400.0 | 21,800.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| maximum | 3 elements | 431.5 | 175.8 | 2.45× faster |
| integer subtract | 3 elements, int64 | 418.0 | 169.8 | 2.46× faster |
| logical and | 3 elements | 425.3 | 172.7 | 2.46× faster |
| column stack | 1,024 elements | 3,552.5 | 1,440.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| Output reuse: amin | 512 × 3, float64 | 15,675.0 | 6,335.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,600.0 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 3,444.5 | 1,389.0 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 270.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,850.0 | 8,800.0 | 2.48× faster |
| nanmin | 1,024 elements, finite/NaN | 3,431.5 | 1,379.0 | 2.49× faster |
| integer multiply | 3 elements, int64 | 430.0 | 172.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 800.0 | 2.50× faster |
| bincount | 3 elements | 529.0 | 210.5 | 2.51× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,700.0 | 1,470.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,056.7 | 417.9 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| around.decimals | 3 elements | 2,692.0 | 1,064.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| round.decimals | 3 elements | 2,698.0 | 1,059.0 | 2.55× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,650.0 | 21,400.0 | 2.55× faster |
| Array method: copy | 1,024 elements | 525.6 | 205.7 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| Array method: flatten | 1,024 elements | 523.6 | 204.1 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| integer operator.power | 1,024 elements, int64 | 2,262.2 | 879.7 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| operator.divmod | 3 elements | 1,144.9 | 441.7 | 2.59× faster |
| arange | 3 elements | 471.1 | 181.7 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| inner | 1,024 elements | 1,118.5 | 429.5 | 2.60× faster |
| squared length | 1,024 elements | 907.0 | 347.6 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,050.0 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| interp.unordered | 1,024 elements | 37,786.5 | 14,218.5 | 2.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 425.0 | 2.66× faster |
| indices | 32 × 32 | 4,388.0 | 1,647.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| operator.floordiv | 3 elements | 486.7 | 182.4 | 2.67× faster |
| arccos | 3 elements | 398.8 | 148.8 | 2.68× faster |
| transpose | 1 × 3 | 410.0 | 152.5 | 2.69× faster |
| integer operator.negative | 1,024 elements, int64 | 731.7 | 272.1 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,650.0 | 2.70× faster |
| integer negative | 3 elements, int64 | 387.5 | 143.6 | 2.70× faster |
| logical not | 3 elements | 397.2 | 147.1 | 2.70× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,860.0 | 1,795.0 | 2.71× faster |
| integer positive | 3 elements, int64 | 381.7 | 140.8 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| nonzero | 3 elements | 597.0 | 219.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 4,300.0 | 2.72× faster |
| Arguments: searchsorted right | 512 elements | 1,170.0 | 430.0 | 2.72× faster |
| squared distance | 1,024 elements | 1,930.4 | 708.4 | 2.73× faster |
| tan | 3 elements | 393.2 | 144.1 | 2.73× faster |
| result type | 1,024 elements | 216.4 | 79.3 | 2.73× faster |
| shape | 3 elements | 240.5 | 88.0 | 2.73× faster |
| bitwise not | 3 elements | 394.9 | 144.1 | 2.74× faster |
| shape | 1,024 elements | 240.0 | 87.5 | 2.74× faster |
| unravel index | 3 elements | 869.5 | 317.0 | 2.74× faster |
| sin | 3 elements | 386.9 | 141.0 | 2.74× faster |
| invert | 3 elements | 394.6 | 143.8 | 2.74× faster |
| transpose | 16 × 64 | 425.5 | 155.0 | 2.75× faster |
| positive | 3 elements | 387.7 | 141.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| sign | 3 elements | 395.8 | 143.7 | 2.75× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 450.0 | 2.76× faster |
| bitwise invert | 3 elements | 397.5 | 144.2 | 2.76× faster |
| result type | 3 elements | 219.6 | 79.6 | 2.76× faster |
| integer operator.add | 3 elements, int64 | 423.1 | 153.2 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,404.9 | 507.7 | 2.77× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 434.5 | 157.0 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 478.3 | 172.5 | 2.77× faster |
| operator.xor | 3 elements | 465.9 | 168.0 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 1,600.0 | 2.78× faster |
| integer abs | 3 elements, int64 | 386.0 | 138.6 | 2.78× faster |
| cos | 3 elements | 388.3 | 139.3 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.bitwise and | 3 elements, int64 | 470.1 | 168.4 | 2.79× faster |
| operator.left shift | 3 elements | 462.9 | 165.6 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: add | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| operator.right shift | 3 elements | 461.1 | 164.0 | 2.81× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,090.0 | 2,875.0 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 464.0 | 164.7 | 2.82× faster |
| integer maximum | 3 elements, int64 | 424.0 | 150.5 | 2.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,911.0 | 11,650.5 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 466.9 | 165.2 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| count nonzero | 3 elements | 316.5 | 111.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| integer operator.power | 3 elements, int64 | 475.4 | 167.2 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 468.0 | 164.3 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 479.0 | 168.1 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 481.2 | 168.6 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 482.7 | 168.9 | 2.86× faster |
| reshape | 1,024 elements | 705.0 | 246.5 | 2.86× faster |
| Arguments: interp period | 512 elements | 21,995.0 | 7,690.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,850.0 | 2.86× faster |
| integer minimum | 3 elements, int64 | 425.5 | 148.4 | 2.87× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,640.0 | 920.0 | 2.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 470.0 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,150.0 | 4,200.0 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 482.4 | 165.8 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,950.0 | 1,700.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: divide | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| Array protocol: iter | 1,024 int64 elements | 33,452.5 | 11,438.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 370.0 | 2.95× faster |
| integer operator.subtract | 3 elements, int64 | 466.9 | 158.3 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 465.5 | 157.5 | 2.96× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| integer absolute | 3 elements, int64 | 392.1 | 132.1 | 2.97× faster |
| isinf | 1,024 elements | 988.5 | 333.0 | 2.97× faster |
| random.rand | 1,024 elements | 7,080.5 | 2,368.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| integer add | 1,024 elements, int64 | 1,101.4 | 367.0 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,386.2 | 787.0 | 3.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,750.0 | 4,200.0 | 3.04× faster |
| array equal | 3 elements | 1,499.0 | 493.5 | 3.04× faster |
| argmin | 1,024 elements | 1,317.5 | 433.5 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 4,300.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 4,100.0 | 3.05× faster |
| negative | 3 elements | 396.8 | 130.0 | 3.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| sqrt | 3 elements | 382.4 | 124.8 | 3.06× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,650.0 | 4,100.0 | 3.09× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,535.0 | 820.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 320.0 | 3.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 5,200.0 | 3.12× faster |
| integer subtract | 1,024 elements, int64 | 1,134.0 | 363.7 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,550.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,400.0 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| reshape | 3 elements | 718.5 | 229.5 | 3.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,500.0 | 3.13× faster |
| absolute | 3 elements | 408.8 | 130.3 | 3.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,110.0 | 1,310.0 | 3.14× faster |
| where | 1,024 elements | 2,217.7 | 706.5 | 3.14× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,350.0 | 5,200.0 | 3.14× faster |
| abs | 3 elements | 410.1 | 130.2 | 3.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,185.0 | 1,010.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 4,500.0 | 3.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,950.0 | 4,100.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| Array method: prod | 3 elements | 731.0 | 229.5 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| array equiv | 3 elements | 1,909.0 | 595.5 | 3.21× faster |
| copy | 1,024 elements | 872.5 | 272.0 | 3.21× faster |
| integer operator.negative | 3 elements, int64 | 419.9 | 130.8 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,120.0 | 660.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 4,600.0 | 3.22× faster |
| bool | scalar 3 | 294.5 | 91.5 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,680.0 | 1,140.0 | 3.23× faster |
| bool | scalar 1,024 | 294.0 | 91.0 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,300.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 4,100.0 | 3.24× faster |
| unique: return counts | 512 elements | 14,320.0 | 4,410.0 | 3.25× faster |
| integer operator.positive | 3 elements, int64 | 416.7 | 128.3 | 3.25× faster |
| array equal | 1,024 elements | 2,132.5 | 656.5 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 715.0 | 220.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 953.0 | 292.5 | 3.26× faster |
| integer operator.invert | 3 elements, int64 | 421.9 | 129.4 | 3.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 7,095.0 | 2,175.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 4,400.0 | 3.27× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: equal | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| 3D vector absolute value | pre-existing rows | 435.1 | 132.9 | 3.27× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,050.0 | 4,900.0 | 3.28× faster |
| take | 1,024 elements | 4,448.5 | 1,358.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 1,600.0 | 3.28× faster |
| Array method: all | 1,024 elements | 2,539.9 | 770.7 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,250.0 | 4,600.0 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 220.0 | 3.32× faster |
| integer operator.add | 1,024 elements, int64 | 1,163.0 | 349.8 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 565.0 | 169.5 | 3.33× faster |
| 2D vector unary plus | pre-existing rows | 425.4 | 127.3 | 3.34× faster |
| random.rand | 3 elements | 642.0 | 192.0 | 3.34× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,265.0 | 4,565.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 3D vector unary plus | pre-existing rows | 431.5 | 127.2 | 3.39× faster |
| 2D vector absolute value | pre-existing rows | 448.8 | 132.1 | 3.40× faster |
| eye | 32 × 32 | 1,633.0 | 480.5 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,865.0 | 2,900.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 4,550.0 | 3.41× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,550.0 | 1,040.0 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 416.8 | 122.1 | 3.41× faster |
| Array method: min | 3 elements | 685.3 | 200.5 | 3.42× faster |
| fliplr | 3 elements | 431.0 | 126.0 | 3.42× faster |
| Output reuse: clip | 8 × 3, float64 | 2,190.0 | 640.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,500.0 | 3.42× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| frombuffer.offset | 3 elements | 561.5 | 163.5 | 3.43× faster |
| linspace: dtype=bool | 512 samples | 7,855.0 | 2,285.0 | 3.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| count nonzero | 1,024 elements | 1,041.0 | 302.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 4,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,900.0 | 4,600.0 | 3.46× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,010.0 | 870.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.0 | 3,800.0 | 3.46× faster |
| linspace: retstep=True | 512 samples | 6,440.0 | 1,860.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,600.0 | 3.47× faster |
| fliplr | 1,024 elements | 436.0 | 125.5 | 3.47× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,400.0 | 690.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 4,050.0 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 999.1 | 286.3 | 3.49× faster |
| random.uniform | 1,024 elements | 9,082.5 | 2,595.5 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 4,000.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,243.1 | 354.7 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,650.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,100.0 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 990.9 | 280.5 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 8,550.0 | 2,420.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,805.0 | 510.0 | 3.54× faster |
| moveaxis | 16 × 64 | 2,442.5 | 690.0 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,033.0 | 291.6 | 3.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,770.0 | 1,910.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 999.5 | 279.6 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| Array method: max | 3 elements | 707.0 | 197.4 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,026.0 | 286.3 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 4,300.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,160.0 | 600.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: sum | 512 × 3, float64 | 7,270.0 | 2,015.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,510.0 | 695.0 | 3.61× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 210.0 | 3.62× faster |
| linspace: endpoint=False | 512 samples | 5,540.0 | 1,530.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,050.0 | 3,600.0 | 3.62× faster |
| column stack | 3 elements | 2,289.5 | 630.5 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| Array method: any | 3 elements | 1,365.0 | 375.5 | 3.64× faster |
| vstack | 1,024 elements | 3,515.0 | 966.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,034.5 | 284.3 | 3.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,550.0 | 700.0 | 3.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,065.0 | 840.0 | 3.65× faster |
| divmod | 3 elements | 1,137.6 | 311.7 | 3.65× faster |
| ptp | 1,024 elements | 3,003.5 | 821.5 | 3.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| array equiv | 1,024 elements | 2,614.5 | 711.5 | 3.67× faster |
| Array method: sum | 1,024 elements | 1,043.8 | 283.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,900.0 | 3,500.0 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,019.4 | 276.1 | 3.69× faster |
| diag | 3 elements | 1,330.5 | 360.0 | 3.70× faster |
| moveaxis | 1 × 3 | 2,481.0 | 668.0 | 3.71× faster |
| trace | 32 × 32 | 1,292.5 | 346.5 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,010.9 | 270.8 | 3.73× faster |
| around | 1,024 elements | 1,648.5 | 441.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 3,400.0 | 3.74× faster |
| 2D vector negation | pre-existing rows | 431.2 | 115.3 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,500.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 997.6 | 265.1 | 3.76× faster |
| Arguments: index range | 8 × 3, float64 | 2,410.0 | 640.0 | 3.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,300.0 | 3.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 386.5 | 102.5 | 3.77× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,680.0 | 710.0 | 3.77× faster |
| 3D vector negation | pre-existing rows | 437.2 | 115.8 | 3.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,685.0 | 710.0 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 617.8 | 163.3 | 3.78× faster |
| vstack | 3 elements | 2,534.0 | 669.5 | 3.78× faster |
| unique: return index | 512 elements | 16,625.0 | 4,390.0 | 3.79× faster |
| clip | 1,024 elements | 2,912.6 | 767.6 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,550.0 | 935.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,050.0 | 3.80× faster |
| flatnonzero | 3 elements | 1,133.5 | 298.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,900.0 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,037.4 | 271.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.0 | 3,900.0 | 3.83× faster |
| amin | 1,024 elements | 1,594.1 | 413.8 | 3.85× faster |
| diff | 3 elements | 2,215.5 | 575.0 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,051.5 | 272.9 | 3.85× faster |
| isclose | 1,024 elements | 20,012.5 | 5,192.0 | 3.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,625.0 | 940.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| positive | 1,024 elements | 837.1 | 217.0 | 3.86× faster |
| distance | 1,024 elements | 3,024.5 | 783.5 | 3.86× faster |
| diag | 32 elements | 1,734.0 | 449.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,018.0 | 263.3 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,058.3 | 273.1 | 3.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,870.0 | 740.0 | 3.88× faster |
| Array protocol: pickle | 3 int64 elements | 11,609.0 | 2,991.4 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 804.4 | 206.3 | 3.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 777.8 | 199.4 | 3.90× faster |
| cumsum | 1,024 elements | 4,027.5 | 1,028.0 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,090.1 | 278.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,011.8 | 258.0 | 3.92× faster |
| round | 1,024 elements | 1,644.5 | 418.8 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,084.8 | 275.0 | 3.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,900.0 | 7,050.0 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 835.0 | 209.7 | 3.98× faster |
| allclose | 1,024 elements | 21,984.5 | 5,516.5 | 3.99× faster |
| stack | 1,024 elements | 3,298.6 | 827.5 | 3.99× faster |
| eye | 2 × 2 | 1,455.0 | 365.0 | 3.99× faster |
| int64 | scalar 1,024 | 355.0 | 89.0 | 3.99× faster |
| trace | 1 × 3 | 1,212.5 | 303.5 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| intp | scalar 3 | 360.5 | 90.0 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 809.7 | 201.2 | 4.02× faster |
| intp | scalar 1,024 | 360.5 | 89.5 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.0 | 3,800.0 | 4.04× faster |
| int64 | scalar 3 | 355.5 | 88.0 | 4.04× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,450.0 | 1,100.0 | 4.05× faster |
| Output reuse: take | 512 × 3, float64 | 6,040.0 | 1,490.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,575.0 | 1,120.0 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,950.0 | 1,700.0 | 4.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,620.0 | 1,130.0 | 4.09× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,470.0 | 1,820.0 | 4.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 866.2 | 210.7 | 4.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,710.0 | 1,145.0 | 4.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D vector addition | existing row, tuple as right operand | 771.9 | 187.2 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,550.0 | 5,700.0 | 4.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,110.0 | 1,720.0 | 4.13× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,730.0 | 2,595.0 | 4.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 1,160.0 | 280.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| identity | 2 × 2 | 1,680.5 | 403.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,380.0 | 330.0 | 4.18× faster |
| Arguments: take clip | 512 × 3, float64 | 6,315.0 | 1,510.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| identity | 32 × 32 | 2,221.5 | 529.5 | 4.20× faster |
| amax | 1,024 elements | 1,660.1 | 395.6 | 4.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,980.0 | 710.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,850.0 | 6,600.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 650.0 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 783.2 | 184.4 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 810.5 | 190.8 | 4.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,415.0 | 1,510.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| integer positive | 1,024 elements, int64 | 910.9 | 213.7 | 4.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,450.0 | 5,500.0 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,365.0 | 320.0 | 4.27× faster |
| broadcast arrays | 3 elements | 1,446.5 | 339.0 | 4.27× faster |
| degrees | 1,024 elements | 2,040.1 | 478.1 | 4.27× faster |
| cross | 1,024 × 3 | 27,537.0 | 6,438.5 | 4.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,670.0 | 390.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,900.0 | 4.29× faster |
| Output reuse: stack | 8 × 3, float64 | 2,960.0 | 690.0 | 4.29× faster |
| rollaxis | 1 × 3 | 791.5 | 184.5 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 787.5 | 183.4 | 4.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 4,800.0 | 4.30× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 775.8 | 180.2 | 4.31× faster |
| isneginf | 1,024 elements | 2,544.5 | 589.5 | 4.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,360.0 | 315.0 | 4.32× faster |
| rad2deg | 1,024 elements | 2,029.5 | 469.3 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| take | 3 elements | 1,102.0 | 253.0 | 4.36× faster |
| ix  | 1,024 elements | 2,243.9 | 515.1 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 760.5 | 174.5 | 4.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,750.0 | 860.0 | 4.36× faster |
| rollaxis | 16 × 64 | 808.0 | 185.0 | 4.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,750.0 | 1,085.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 2,900.0 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 5,000.0 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,700.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 813.2 | 185.3 | 4.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,800.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,700.0 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,975.0 | 1,810.0 | 4.41× faster |
| ravel multi index | 3 elements | 1,133.5 | 257.0 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 813.3 | 184.3 | 4.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 530.0 | 4.43× faster |
| full | 3 elements | 869.5 | 195.5 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,900.0 | 4.45× faster |
| broadcast arrays | 1,024 elements | 1,444.5 | 324.0 | 4.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,400.0 | 3,000.0 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 802.8 | 179.4 | 4.47× faster |
| 3D vector addition | existing row, tuple as left operand | 833.1 | 186.0 | 4.48× faster |
| ix  | 3 elements | 2,243.0 | 500.6 | 4.48× faster |
| Arguments: var correction | 512 × 3, float64 | 29,075.0 | 6,470.0 | 4.49× faster |
| diff | 1,024 elements | 3,141.0 | 698.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,500.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 4,600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| searchsorted | 1,024 elements | 16,191.0 | 3,571.0 | 4.53× faster |
| integer true divide | 3 elements, int64 | 968.6 | 213.4 | 4.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,580.0 | 1,665.0 | 4.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,950.0 | 4,600.0 | 4.55× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.8 | 168.2 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 1,450.0 | 4.59× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,180.0 | 1,560.0 | 4.60× faster |
| full like | 3 elements | 1,191.0 | 258.5 | 4.61× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: std correction | 512 × 3, float64 | 30,170.0 | 6,515.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 1,500.0 | 4.63× faster |
| expand dims | 3 elements | 1,529.5 | 330.0 | 4.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,550.0 | 550.0 | 4.64× faster |
| integer divide | 3 elements, int64 | 975.3 | 210.3 | 4.64× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| broadcast shapes | 3 elements | 1,343.0 | 289.0 | 4.65× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.0 | 400.0 | 4.65× faster |
| determinant | 32 × 32 | 10,888.0 | 2,341.4 | 4.65× faster |
| all | 1,024 elements | 3,289.4 | 707.3 | 4.65× faster |
| left shift | 1,024 elements | 1,582.5 | 339.7 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| outer | 1,024 elements | 16,704.5 | 3,573.0 | 4.68× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 809.9 | 173.0 | 4.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,500.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| expand dims | 1,024 elements | 1,559.5 | 330.0 | 4.73× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,500.0 | 5,600.0 | 4.73× faster |
| integer operator.positive | 1,024 elements, int64 | 952.8 | 200.8 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 400.0 | 4.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 4,500.0 | 4.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,600.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,300.0 | 4.79× faster |
| linalg.det | 32 × 32 | 11,244.0 | 2,346.5 | 4.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,150.0 | 4,600.0 | 4.82× faster |
| stack | 3 elements | 2,508.0 | 520.6 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 550.0 | 4.82× faster |
| broadcast to | 3 elements | 2,475.5 | 513.5 | 4.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,380.0 | 700.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| vecdot | 3 elements | 899.0 | 186.0 | 4.83× faster |
| right shift | 1,024 elements | 1,931.6 | 399.3 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 540.0 | 4.87× faster |
| meshgrid | two 32-element vectors | 15,197.0 | 3,118.5 | 4.87× faster |
| Output reuse: var | 512 × 3, float64 | 28,845.0 | 5,900.0 | 4.89× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,910.0 | 390.0 | 4.90× faster |
| matmul | 3 elements | 930.1 | 189.6 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 550.0 | 4.91× faster |
| interp | 3 elements | 1,034.0 | 210.5 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| where | 3 elements | 939.6 | 190.4 | 4.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,580.0 | 320.0 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,250.0 | 4,300.0 | 4.94× faster |
| nonzero | 1,024 elements | 4,605.0 | 930.5 | 4.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,270.0 | 660.0 | 4.95× faster |
| Output reuse: std | 512 × 3, float64 | 29,960.0 | 6,040.0 | 4.96× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,100.0 | 5,050.0 | 4.97× faster |
| flatnonzero | 1,024 elements | 5,042.5 | 1,013.5 | 4.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,040.0 | 410.0 | 4.98× faster |
| full | 1,024 elements | 1,202.5 | 241.0 | 4.99× faster |
| broadcast shapes | 1,024 elements | 1,416.5 | 283.5 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| full like | 1,024 elements | 1,528.0 | 305.0 | 5.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,580.0 | 710.0 | 5.04× faster |
| broadcast to | 1,024 elements | 2,420.0 | 478.0 | 5.06× faster |
| interp.unordered | 3 elements | 1,017.0 | 200.5 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,360.0 | 5,930.0 | 5.12× faster |
| isposinf | 1,024 elements | 3,192.5 | 623.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,650.0 | 1,100.0 | 5.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 430.0 | 5.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,315.0 | 5,700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,175.0 | 5,820.0 | 5.18× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,620.0 | 1,850.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,280.0 | 630.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| integer operator.true divide | 3 elements, int64 | 1,032.8 | 197.4 | 5.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,250.0 | 430.0 | 5.23× faster |
| operator.right shift | 1,024 elements | 1,991.0 | 379.3 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| operator.left shift | 1,024 elements | 1,705.6 | 324.1 | 5.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,680.0 | 5,610.0 | 5.29× faster |
| Array protocol: repr | 1,024 int64 elements | 33,202.0 | 6,258.5 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| fabs | 1,024 elements | 2,516.5 | 468.5 | 5.37× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,440.0 | 640.0 | 5.38× faster |
| integer operator.matmul | 3 elements, int64 | 907.9 | 168.7 | 5.38× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,010.0 | 3,890.0 | 5.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,520.0 | 650.0 | 5.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| argmax | 3 elements | 1,008.0 | 184.0 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 200.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 17,700.0 | 3,200.0 | 5.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,690.0 | 2,290.0 | 5.54× faster |
| searchsorted | 3 elements | 1,169.5 | 210.0 | 5.57× faster |
| Array method: mean | 1,024 elements | 2,843.5 | 510.5 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,020.0 | 13,265.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| hstack | 1,024 elements | 2,520.2 | 450.4 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,585.0 | 460.0 | 5.62× faster |
| array | 1,024 elements | 36,222.0 | 6,434.7 | 5.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,350.0 | 13,385.0 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,800.0 | 4,400.0 | 5.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,340.0 | 770.0 | 5.64× faster |
| Arguments: unique equal nan | 512 elements | 14,750.0 | 2,605.0 | 5.66× faster |
| repeat | 3 elements | 1,096.0 | 193.5 | 5.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,660.0 | 11,735.0 | 5.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 270.0 | 5.70× faster |
| Output reuse: prod | 512 × 3, float64 | 6,560.0 | 1,150.0 | 5.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,973.0 | 3,662.0 | 5.73× faster |
| Output reuse: mean | 512 × 3, float64 | 10,680.0 | 1,860.0 | 5.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,550.0 | 790.0 | 5.76× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,950.0 | 510.0 | 5.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 740.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 1,200.0 | 5.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,390.0 | 11,795.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D vector cross product | pre-existing rows | 478.2 | 82.4 | 5.80× faster |
| Array method: sum | 3 elements | 672.0 | 115.4 | 5.82× faster |
| interp | 1,024 elements | 8,051.0 | 1,376.0 | 5.85× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,370.0 | 3,125.0 | 5.88× faster |
| repeat | 1,024 elements | 6,913.5 | 1,172.0 | 5.90× faster |
| sum | 1,024 elements | 1,712.9 | 289.3 | 5.92× faster |
| random.randint | 1,024 elements | 12,305.5 | 2,072.5 | 5.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,916.5 | 4,179.0 | 5.96× faster |
| argmin | 3 elements | 1,153.5 | 192.5 | 5.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 205.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,400.0 | 1,700.0 | 6.12× faster |
| deg2rad | 1,024 elements | 2,025.2 | 329.5 | 6.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,540.0 | 1,060.0 | 6.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,560.0 | 1,060.0 | 6.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,330.0 | 1,180.0 | 6.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,515.0 | 720.0 | 6.27× faster |
| argsort | 3 elements, non-monotonic | 1,351.5 | 214.5 | 6.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| around | 3 elements | 1,134.0 | 179.0 | 6.34× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,685.0 | 3,100.0 | 6.35× faster |
| meshgrid | two 3-element vectors | 13,562.5 | 2,134.5 | 6.35× faster |
| radians | 1,024 elements | 2,039.8 | 320.2 | 6.37× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 195.0 | 6.41× faster |
| Array method: all | 3 elements | 1,315.9 | 204.8 | 6.43× faster |
| zeros like: dtype=float | 8 elements | 1,225.0 | 190.0 | 6.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 200.0 | 6.50× faster |
| split | 1,024 elements | 7,961.0 | 1,222.0 | 6.51× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,705.0 | 3,010.0 | 6.55× faster |
| split | 3 elements | 6,996.0 | 1,067.5 | 6.55× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 340.0 | 6.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,880.0 | 1,040.0 | 6.62× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| Output reuse: amax | 8 × 3, float64 | 2,260.0 | 340.0 | 6.65× faster |
| array split | 3 elements | 6,504.5 | 978.0 | 6.65× faster |
| argwhere | 1,024 elements | 7,551.1 | 1,129.3 | 6.69× faster |
| operator.matmul | 3 elements | 1,008.0 | 149.5 | 6.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,110.0 | 460.0 | 6.76× faster |
| array split | 1,024 elements | 7,538.5 | 1,111.5 | 6.78× faster |
| ones | 1,024 elements | 1,267.3 | 185.7 | 6.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,160.0 | 460.0 | 6.87× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 215.0 | 6.88× faster |
| ravel multi index | 1,024 elements | 6,292.0 | 904.5 | 6.96× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,350.0 | 480.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,245.0 | 4,890.0 | 7.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 2,100.0 | 7.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 2,100.0 | 7.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,540.0 | 640.0 | 7.09× faster |
| prod | 3 elements | 1,419.5 | 200.0 | 7.10× faster |
| std | 1,024 elements | 12,574.0 | 1,766.0 | 7.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,750.0 | 3,600.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,940.0 | 270.0 | 7.19× faster |
| Array method: mean | 3 elements | 2,444.5 | 340.0 | 7.19× faster |
| nansum | 1,024 elements, finite/NaN | 10,575.0 | 1,469.5 | 7.20× faster |
| Array method: any | 1,024 elements | 2,628.0 | 364.0 | 7.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: unique options | 512 elements | 34,900.0 | 4,765.0 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,640.0 | 360.0 | 7.33× faster |
| zeros like | 1,024 elements | 1,385.8 | 186.9 | 7.41× faster |
| Output reuse: sum | 8 × 3, float64 | 2,020.0 | 270.0 | 7.48× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,435.0 | 860.0 | 7.48× faster |
| ones like | 3 elements | 1,411.0 | 188.5 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,960.0 | 260.0 | 7.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,305.0 | 42,465.0 | 7.54× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,320.0 | 440.0 | 7.55× faster |
| ones like | 1,024 elements | 1,759.5 | 233.0 | 7.55× faster |
| Output reuse: prod | 8 × 3, float64 | 1,970.0 | 260.0 | 7.58× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,010.0 | 660.0 | 7.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 400.0 | 7.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,260.0 | 420.0 | 7.76× faster |
| round | 3 elements | 1,099.1 | 141.3 | 7.78× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,415.0 | 950.0 | 7.81× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 230.0 | 7.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,500.0 | 3,500.0 | 7.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 180.0 | 7.94× faster |
| cumsum | 3 elements | 1,406.0 | 175.0 | 8.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,910.0 | 600.0 | 8.18× faster |
| ones | 3 elements | 964.4 | 117.6 | 8.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,220.0 | 270.0 | 8.22× faster |
| inner | 3 elements | 1,042.0 | 126.0 | 8.27× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,005.0 | 600.0 | 8.34× faster |
| random.uniform | 3 elements | 1,974.0 | 235.0 | 8.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,960.0 | 590.0 | 8.41× faster |
| isneginf | 3 elements | 1,419.5 | 167.5 | 8.47× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,950.0 | 230.0 | 8.48× faster |
| indices | 2 × 2 | 3,002.0 | 353.5 | 8.49× faster |
| Arguments: interp period | 8 elements | 11,435.0 | 1,340.0 | 8.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,150.0 | 250.0 | 8.60× faster |
| any | 3 elements | 2,193.0 | 255.0 | 8.60× faster |
| Output reuse: all | 8 × 3, float64 | 2,160.0 | 250.0 | 8.64× faster |
| clip | 3 elements | 2,132.5 | 245.2 | 8.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,590.0 | 640.0 | 8.73× faster |
| hstack | 3 elements | 1,799.5 | 205.2 | 8.77× faster |
| zeros like | 3 elements | 1,097.9 | 124.2 | 8.84× faster |
| mean | 1,024 elements | 3,488.0 | 394.0 | 8.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 195.0 | 8.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,735.0 | 6,190.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,720.0 | 190.0 | 9.05× faster |
| unique: return index | 8 elements | 5,885.0 | 650.0 | 9.05× faster |
| outer | 3 elements | 2,198.0 | 242.5 | 9.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,915.0 | 6,050.0 | 9.24× faster |
| interp.periodic | 3 elements | 10,738.0 | 1,158.5 | 9.27× faster |
| linspace | 1,024 elements | 6,723.0 | 724.4 | 9.28× faster |
| Output reuse: any | 8 × 3, float64 | 2,230.0 | 240.0 | 9.29× faster |
| dot | 3 elements | 762.7 | 81.7 | 9.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,380.0 | 6,550.0 | 9.37× faster |
| ptp | 3 elements | 2,514.0 | 267.5 | 9.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,405.0 | 6,270.0 | 9.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| 3D vector dot product | pre-existing rows | 761.7 | 79.4 | 9.59× faster |
| diagflat | 32 elements | 5,016.5 | 517.5 | 9.69× faster |
| linspace: dtype=int64 | 8 samples | 7,180.0 | 740.0 | 9.70× faster |
| 2D vector dot product | pre-existing rows | 765.6 | 78.8 | 9.72× faster |
| amin | 3 elements | 1,313.5 | 134.9 | 9.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 400.0 | 9.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,715.0 | 580.0 | 9.85× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,725.0 | 6,150.0 | 9.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,520.0 | 6,040.0 | 10.02× faster |
| amax | 3 elements | 1,350.2 | 133.3 | 10.13× faster |
| tile | 1,024 elements | 3,626.5 | 358.0 | 10.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,730.0 | 5,860.0 | 10.19× faster |
| cumprod | 3 elements | 1,475.6 | 143.6 | 10.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,395.0 | 1,980.0 | 10.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,860.0 | 180.0 | 10.33× faster |
| sum | 3 elements | 1,332.5 | 128.9 | 10.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,430.0 | 2,070.0 | 10.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,990.0 | 5,680.0 | 10.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,715.0 | 550.0 | 10.39× faster |
| linspace: dtype=float64 | 8 samples | 6,295.0 | 600.0 | 10.49× faster |
| isposinf | 3 elements | 1,848.5 | 175.5 | 10.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,790.0 | 1,970.0 | 10.55× faster |
| Output reuse: all | 512 × 3, float64 | 9,825.0 | 920.0 | 10.68× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,210.0 | 205.0 | 10.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,275.0 | 210.0 | 10.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,730.0 | 520.0 | 11.02× faster |
| linspace: dtype=bool | 8 samples | 6,500.0 | 580.0 | 11.21× faster |
| diagflat | 3 elements | 4,807.5 | 424.5 | 11.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,500.0 | 11.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,245.0 | 1,580.0 | 11.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,200.0 | 11.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,800.0 | 2,200.0 | 11.73× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,000.0 | 2,300.0 | 11.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,420.0 | 290.0 | 11.79× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,610.0 | 390.0 | 11.82× faster |
| unique: axis=0, return counts | 512 × 2 | 231,305.0 | 19,475.0 | 11.88× faster |
| squared length | 3 elements | 827.0 | 69.1 | 11.97× faster |
| nansum | 3 elements, finite/NaN | 4,516.0 | 376.5 | 11.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,550.0 | 1,200.0 | 12.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,635.0 | 380.0 | 12.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,700.0 | 220.0 | 12.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,200.0 | 1,400.0 | 12.29× faster |
| 2D vector squared length | pre-existing rows | 865.6 | 70.1 | 12.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,470.0 | 280.0 | 12.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,400.0 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 1,100.0 | 12.55× faster |
| unique: axis=0, return index | 512 × 2 | 254,015.0 | 19,720.0 | 12.88× faster |
| 3D vector squared length | pre-existing rows | 913.1 | 69.3 | 13.18× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,680.0 | 20,455.0 | 13.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 1,100.0 | 13.27× faster |
| mean | 3 elements | 3,023.5 | 226.5 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 1,100.0 | 13.55× faster |
| linspace: endpoint=False | 8 samples | 5,215.0 | 380.0 | 13.72× faster |
| unravel index | 1,024 elements | 15,142.0 | 1,096.5 | 13.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,360.0 | 4,320.0 | 13.97× faster |
| any | 1,024 elements | 3,606.5 | 254.5 | 14.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| tile | 3 elements | 2,898.0 | 203.5 | 14.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| linspace: retstep=True | 8 samples | 5,760.0 | 400.0 | 14.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,770.0 | 260.0 | 14.50× faster |
| all | 3 elements | 2,117.0 | 145.0 | 14.60× faster |
| random.seed | seed value | 1,431.5 | 97.5 | 14.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,860.0 | 4,000.0 | 14.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,650.0 | 1,000.0 | 15.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,505.0 | 3,910.0 | 15.73× faster |
| distance | 3 elements | 2,202.4 | 139.2 | 15.82× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,265.0 | 3,840.0 | 15.95× faster |
| 3D vector distance | pre-existing rows | 2,195.4 | 136.9 | 16.04× faster |
| linalg.norm | 3 elements | 1,487.9 | 91.7 | 16.23× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,090.0 | 190.0 | 16.26× faster |
| 3D vector length (norm) | pre-existing rows | 1,495.0 | 91.1 | 16.41× faster |
| squared distance | 3 elements | 1,443.7 | 87.6 | 16.48× faster |
| 2D vector length (norm) | pre-existing rows | 1,493.3 | 89.6 | 16.67× faster |
| argwhere | 3 elements | 2,571.4 | 153.4 | 16.76× faster |
| 3D vector squared distance | pre-existing rows | 1,481.4 | 86.9 | 17.05× faster |
| 2D vector distance | pre-existing rows | 2,295.8 | 134.0 | 17.13× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,795.0 | 980.0 | 17.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| determinant | 3 × 3 | 3,077.9 | 177.9 | 17.30× faster |
| Output reuse: mean | 8 × 3, float64 | 4,690.0 | 270.0 | 17.37× faster |
| random.randint | 3 elements | 5,014.0 | 288.5 | 17.38× faster |
| Output reuse: any | 512 × 3, float64 | 9,400.0 | 540.0 | 17.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,950.0 | 800.0 | 17.44× faster |
| linalg.det | 3 × 3 | 3,102.2 | 177.3 | 17.50× faster |
| 2D vector squared distance | pre-existing rows | 1,458.5 | 83.3 | 17.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| roll | 1,024 elements | 8,375.0 | 473.0 | 17.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,740.0 | 210.0 | 17.81× faster |
| Output reuse: var | 8 × 3, float64 | 11,090.0 | 620.0 | 17.89× faster |
| nanmin | 3 elements, finite/NaN | 2,779.5 | 153.0 | 18.17× faster |
| nanmax | 3 elements, finite/NaN | 2,858.5 | 156.5 | 18.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| Output reuse: std | 8 × 3, float64 | 11,600.0 | 630.0 | 18.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 800.0 | 19.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 800.0 | 19.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,720.0 | 240.0 | 19.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 700.0 | 19.71× faster |
| unique: return counts | 8 elements | 10,760.0 | 540.0 | 19.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,405.0 | 2,800.0 | 20.14× faster |
| normalize | 3 elements | 2,520.6 | 124.1 | 20.31× faster |
| 3D vector normalization | pre-existing rows | 2,556.6 | 123.8 | 20.65× faster |
| 2D vector normalization | pre-existing rows | 2,528.7 | 122.0 | 20.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,885.0 | 280.0 | 21.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 700.0 | 21.43× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,000.0 | 600.0 | 21.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 300.0 | 22.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,730.0 | 2,520.0 | 22.12× faster |
| linspace | 3 elements | 5,418.7 | 244.1 | 22.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,400.0 | 600.0 | 22.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,080.0 | 890.0 | 22.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,560.0 | 2,440.0 | 22.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 550.0 | 23.09× faster |
| roll | 3 elements | 8,415.0 | 359.0 | 23.44× faster |
| Arguments: unique equal nan | 8 elements | 10,560.0 | 440.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,450.0 | 600.0 | 24.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,785.0 | 2,370.0 | 24.38× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,545.0 | 470.0 | 24.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,800.0 | 600.0 | 24.67× faster |
| Arguments: unique options | 8 elements | 19,810.0 | 800.0 | 24.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,798.4 | 71.3 | 25.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 500.0 | 25.40× faster |
| Arguments: var correction | 8 × 3, float64 | 11,400.0 | 445.0 | 25.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,880.0 | 450.0 | 26.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,285.0 | 420.0 | 26.87× faster |
| Arguments: std correction | 8 × 3, float64 | 11,960.0 | 430.0 | 27.81× faster |
| unique | 3 elements | 7,900.0 | 278.0 | 28.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,960.0 | 420.0 | 28.48× faster |
| std | 3 elements | 10,691.0 | 308.5 | 34.65× faster |
| isclose | 3 elements | 15,361.5 | 421.5 | 36.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 45,180.0 | 960.0 | 47.06× faster |
| unique: axis=0, return index | 8 × 2 | 34,895.0 | 650.0 | 53.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,300.0 | 900.0 | 58.11× faster |
| unique: axis=0, return counts | 8 × 2 | 41,520.0 | 660.0 | 62.91× faster |
| allclose | 3 elements | 17,444.5 | 259.0 | 67.35× faster |
| cross | 3 elements | 17,786.0 | 134.8 | 131.94× faster |
| 3D vector cross product | pre-existing rows | 18,379.0 | 133.4 | 137.77× faster |
| Array protocol: repr | 3 int64 elements | 22,110.0 | 104.2 | 212.19× faster |
| coplanar | 4 points | 23,670.5 | 71.5 | 331.06× faster |
| coplanar | 1,024 points | 1,553,363.0 | 2,053.5 | 756.45× faster |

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
