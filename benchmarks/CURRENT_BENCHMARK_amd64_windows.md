# nvarray full benchmark (amd64, windows)

**2026-12-15 17:56 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1954/1997**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,590.0 | 14,260.0 | 1.49× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,300.0 | 1,915.0 | 1.47× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,710.0 | 14,220.0 | 1.46× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 7,495.0 | 9,815.0 | 1.31× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,925.0 | 30,880.0 | 1.15× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 800.0 | 1.14× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 4,300.0 | 1.13× slower |
| Output reuse: subtract **NumPy wins** | 512 × 3, float64 | 1,080.0 | 1,220.0 | 1.13× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 930.0 | 1,020.0 | 1.10× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,970.0 | 15,300.0 | 1.10× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,170.0 | 24,180.0 | 1.09× slower |
| true divide **NumPy wins** | 1,024 elements | 1,029.0 | 1,108.9 | 1.08× slower |
| hypot **NumPy wins** | 1,024 elements | 5,501.9 | 5,902.7 | 1.07× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,310.0 | 19,615.0 | 1.07× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 930.0 | 995.0 | 1.07× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 4,000.0 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 1,046.7 | 1,108.9 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,400.0 | 13,100.0 | 1.06× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,790.0 | 8,190.0 | 1.05× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 930.0 | 970.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 29,200.0 | 30,430.0 | 1.04× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 7,945.3 | 8,268.7 | 1.04× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,065.0 | 20,830.0 | 1.04× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,950.0 | 7,195.0 | 1.04× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 950.0 | 980.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,400.0 | 3,500.0 | 1.03× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,145.0 | 77,330.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 4,100.0 | 1.02× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,100.0 | 12,400.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 9,300.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 93.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 13,095.0 | 13,320.0 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,180.0 | 8,305.0 | 1.02× slower |
| 2D prod reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,750.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 93.5 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 9,400.0 | 1.01× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 80,470.0 | 81,175.0 | 1.01× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,185.0 | 7,245.0 | 1.01× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,965.0 | 4,970.0 | 1.00× slower |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 4,500.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 18,400.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| ascontiguousarray | 1,024 elements | 94.0 | 93.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.7 | 52.2 | 1.01× faster |
| Output reuse: less equal | 512 × 3, float64 | 890.0 | 880.0 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,690.0 | 8,590.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 246.2 | 242.6 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,180.0 | 9,985.0 | 1.02× faster |
| arcsinh | 1,024 elements | 18,502.0 | 18,102.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 53.3 | 52.0 | 1.02× faster |
| divmod | 1,024 elements | 14,495.0 | 14,129.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 3,800.0 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,700.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,700.0 | 1.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,600.0 | 1.03× faster |
| arcsin | 1,024 elements | 6,642.0 | 6,459.5 | 1.03× faster |
| Output reuse: sign | 512 × 3, float64 | 1,430.0 | 1,390.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 16,800.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 102.3 | 99.2 | 1.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 640.0 | 1.03× faster |
| Output reuse: sin | 512 × 3, float64 | 5,325.0 | 5,145.0 | 1.03× faster |
| log2 | 1,024 elements | 9,068.5 | 8,715.5 | 1.04× faster |
| sin out | 512 elements | 3,390.0 | 3,255.0 | 1.04× faster |
| exp | 1,024 elements | 5,586.0 | 5,363.5 | 1.04× faster |
| equal | 1,024 elements | 721.6 | 691.2 | 1.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 4,500.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,422.5 | 88,429.0 | 1.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 880.0 | 1.05× faster |
| sinh | 1,024 elements | 8,613.0 | 8,232.5 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,320.0 | 10,810.0 | 1.05× faster |
| pow | 1,024 elements | 17,927.5 | 17,112.0 | 1.05× faster |
| log | 1,024 elements | 5,596.5 | 5,340.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 10,900.0 | 1.06× faster |
| log1p | 1,024 elements | 7,700.5 | 7,297.5 | 1.06× faster |
| arctan2 | 1,024 elements | 13,900.0 | 13,172.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,100.0 | 10,500.0 | 1.06× faster |
| not equal | 1,024 elements | 699.8 | 661.4 | 1.06× faster |
| tan | 1,024 elements | 6,954.2 | 6,570.9 | 1.06× faster |
| less equal | 1,024 elements | 723.2 | 683.1 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 9,150.0 | 1.06× faster |
| log10 | 1,024 elements | 6,036.5 | 5,687.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,357.5 | 5,988.5 | 1.06× faster |
| greater | 1,024 elements | 787.2 | 740.0 | 1.06× faster |
| Output reuse: signbit | 512 × 3, float64 | 650.0 | 610.0 | 1.07× faster |
| greater equal | 1,024 elements | 750.8 | 704.1 | 1.07× faster |
| logical not | 1,024 elements | 1,222.3 | 1,141.4 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 4,100.0 | 1.07× faster |
| power | 1,024 elements | 18,358.0 | 17,088.0 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 8,800.0 | 1.08× faster |
| less | 1,024 elements | 726.0 | 671.8 | 1.08× faster |
| Array method: tolist | 3 elements | 138.5 | 128.1 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,177.7 | 8,468.6 | 1.08× faster |
| arccos | 1,024 elements | 6,559.4 | 6,034.7 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,853.0 | 65,875.5 | 1.09× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,690.0 | 21,590.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 331.4 | 302.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,655.0 | 73,730.0 | 1.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,905.0 | 73,595.0 | 1.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,920.0 | 8,000.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,891.0 | 70,686.5 | 1.12× faster |
| interp | 1,024 elements | 7,952.0 | 7,073.0 | 1.12× faster |
| Array method: tolist | 1,024 elements | 17,639.5 | 15,498.0 | 1.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,535.0 | 3,100.0 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 12,750.0 | 1.15× faster |
| sin | 1,024 elements | 4,420.1 | 3,853.4 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 12,100.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 3,800.0 | 1.16× faster |
| cos | 1,024 elements | 4,254.7 | 3,670.3 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.5 | 202.5 | 1.16× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,325.0 | 5,395.0 | 1.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,100.0 | 5,200.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,071.0 | 47,755.5 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 882.0 | 749.6 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,076.4 | 2,600.2 | 1.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 3,700.0 | 1.19× faster |
| integer less equal | 1,024 elements, int64 | 816.3 | 685.4 | 1.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 13,100.0 | 1.20× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 1,310.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: rint | 512 × 3, float64 | 780.0 | 650.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,670.9 | 3,056.9 | 1.20× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 680.0 | 1.21× faster |
| logical and | 1,024 elements | 1,620.5 | 1,343.4 | 1.21× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,960.0 | 2,450.0 | 1.21× faster |
| integer greater | 1,024 elements, int64 | 837.2 | 691.2 | 1.21× faster |
| vecdot | 1,024 elements | 966.0 | 795.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 842.9 | 690.8 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,270.0 | 10,870.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 3,600.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 4,400.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: ceil | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| integer less | 1,024 elements, int64 | 895.4 | 726.5 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,400.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 13,250.0 | 1.24× faster |
| arctan | 1,024 elements | 6,394.0 | 5,159.5 | 1.24× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,000.0 | 13,700.0 | 1.24× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,590.0 | 1,280.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 4,500.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,800.0 | 18,300.0 | 1.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,880.0 | 5,510.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| floor divide | 1,024 elements | 14,949.0 | 11,922.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 3,500.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,150.0 | 17,600.0 | 1.26× faster |
| integer equal | 1,024 elements, int64 | 920.3 | 730.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,550.0 | 10,715.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 18,100.0 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,710.0 | 1,350.0 | 1.27× faster |
| Array method: transpose | 3 elements | 266.0 | 209.5 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 7,300.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,700.0 | 1.28× faster |
| Output reuse: trunc | 512 × 3, float64 | 895.0 | 700.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 17,200.0 | 1.28× faster |
| isfinite | 1,024 elements | 958.0 | 748.5 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| copysign | 1,024 elements | 2,877.0 | 2,232.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 17,600.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,400.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,700.0 | 1.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 890.0 | 685.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 3,000.0 | 1.30× faster |
| integer operator.not equal | 1,024 elements, int64 | 859.8 | 659.9 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,800.0 | 16,700.0 | 1.31× faster |
| bincount | 1,024 elements | 1,528.5 | 1,170.5 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,400.0 | 4,900.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 17,100.0 | 1.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,690.0 | 1,290.0 | 1.31× faster |
| fmax | 1,024 elements | 880.5 | 671.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,650.0 | 7,350.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 17,400.0 | 1.31× faster |
| Array method: transpose | 1,024 elements | 266.0 | 201.5 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 870.5 | 659.3 | 1.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 13,100.0 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 874.5 | 661.3 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,700.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 181.5 | 136.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| random.uniform | 1,024 elements | 9,459.5 | 7,046.5 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,200.0 | 1.34× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,730.0 | 4,975.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 3,100.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 7,500.0 | 1.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,850.0 | 13,100.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 7,400.0 | 1.36× faster |
| operator.floordiv | 1,024 elements | 8,123.0 | 5,940.7 | 1.37× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 585.0 | 1.37× faster |
| maximum | 1,024 elements | 821.6 | 600.4 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,350.0 | 6,800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,700.0 | 5,600.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 7,450.0 | 1.38× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,625.0 | 3,360.0 | 1.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 12,900.0 | 1.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 909.9 | 657.9 | 1.38× faster |
| integer operator.greater | 1,024 elements, int64 | 889.3 | 643.0 | 1.38× faster |
| fmin | 1,024 elements | 901.0 | 651.0 | 1.38× faster |
| float64 | scalar 1,024 | 131.0 | 94.5 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,600.0 | 1.39× faster |
| ceil | 1,024 elements | 731.2 | 525.7 | 1.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 893.5 | 642.0 | 1.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,150.0 | 12,300.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 7,100.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 1,060.0 | 1.41× faster |
| integer divmod | 1,024 elements, int64 | 15,931.0 | 11,332.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 736.6 | 523.5 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,700.0 | 1.41× faster |
| fmin.different | 1,024 elements | 858.5 | 609.5 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,400.0 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 650.0 | 460.0 | 1.41× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,310.0 | 3,045.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,800.0 | 4,800.0 | 1.42× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 22,400.0 | 15,800.0 | 1.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,150.0 | 12,800.0 | 1.42× faster |
| float64 | scalar 3 | 131.0 | 92.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 6,800.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 13,100.0 | 1.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,215.0 | 18,360.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,800.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| minimum | 1,024 elements | 858.3 | 599.5 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,150.0 | 1,500.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 780.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 13,000.0 | 1.44× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 330.0 | 1.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 10,900.0 | 1.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,920.0 | 2,720.0 | 1.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 12,550.0 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 2,030.0 | 1.44× faster |
| Array method: reshape | 1,024 elements | 214.6 | 148.6 | 1.44× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 10,800.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 13,900.0 | 1.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,100.0 | 4,900.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,725.0 | 4,635.0 | 1.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 840.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 11,050.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,800.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,000.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 4,500.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 4,500.0 | 1.47× faster |
| iterable | 3 elements | 130.0 | 88.5 | 1.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 445.0 | 302.8 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,235.0 | 840.0 | 1.47× faster |
| iterable | 1,024 elements | 129.5 | 88.0 | 1.47× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 970.0 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 605.0 | 410.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 4,200.0 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 620.0 | 420.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,950.0 | 13,400.0 | 1.49× faster |
| Output reuse: log | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 11,050.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,950.0 | 13,900.0 | 1.51× faster |
| sqrt out | 512 elements | 920.0 | 610.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 590.0 | 390.0 | 1.51× faster |
| power | 3 elements | 477.5 | 315.5 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,750.0 | 13,700.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 13,400.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,600.0 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,470.0 | 1,620.0 | 1.52× faster |
| Output reuse: log10 | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| sqrt | 1,024 elements | 1,489.9 | 975.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,600.0 | 1.53× faster |
| right shift | 1,024 elements | 1,940.2 | 1,269.5 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 813.0 | 531.7 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,335.0 | 870.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,800.0 | 1.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,300.0 | 2,800.0 | 1.54× faster |
| count nonzero | 1,024 elements | 1,048.5 | 681.5 | 1.54× faster |
| fromiter | 1,024 elements | 17,634.5 | 11,451.0 | 1.54× faster |
| Output reuse: clip | 512 × 3, float64 | 3,045.0 | 1,970.0 | 1.55× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,830.0 | 1,180.0 | 1.55× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,160.0 | 1,390.0 | 1.55× faster |
| nvarray | 3 elements | 192.7 | 124.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,700.0 | 13,300.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,550.0 | 4,200.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| trunc | 1,024 elements | 757.5 | 485.5 | 1.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 15,700.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,820.0 | 1,165.0 | 1.56× faster |
| pow | 3 elements | 493.5 | 314.9 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,600.0 | 4,200.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,650.0 | 13,750.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| integer operator.negative | 1,024 elements, int64 | 743.5 | 471.8 | 1.58× faster |
| random.seed | seed value | 1,461.0 | 926.0 | 1.58× faster |
| random.randint | 1,024 elements | 12,410.0 | 7,859.0 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,430.0 | 4,065.0 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 755.0 | 475.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,939.5 | 1,220.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 3,700.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,200.0 | 1.60× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,340.0 | 840.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,250.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 3,500.0 | 1.60× faster |
| around.decimals | 1,024 elements | 4,245.5 | 2,647.5 | 1.60× faster |
| Array method: ravel | 1,024 elements | 147.9 | 92.2 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 855.2 | 532.7 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 15,300.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Array method: ravel | 3 elements | 147.7 | 91.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,100.0 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,300.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| round.decimals | 1,024 elements | 4,372.5 | 2,702.5 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 600.0 | 370.0 | 1.62× faster |
| Array method: reshape | 3 elements | 217.6 | 133.9 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,700.0 | 1.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,910.0 | 17,735.0 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| add | 3 elements | 454.3 | 277.8 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| floor | 1,024 elements | 723.0 | 441.0 | 1.64× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,525.0 | 13,680.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 3,700.0 | 1.65× faster |
| atleast 1d | 3 elements | 306.5 | 185.5 | 1.65× faster |
| atleast 1d | 1,024 elements | 306.5 | 185.5 | 1.65× faster |
| Arguments: fromiter count | 512 Python integers | 9,135.0 | 5,520.0 | 1.65× faster |
| multiply | 3 elements | 428.2 | 258.4 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 3,500.0 | 1.66× faster |
| mod | 3 elements | 468.1 | 282.4 | 1.66× faster |
| Output reuse: power | 8 × 3, float64 | 1,180.0 | 710.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 16,000.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,000.0 | 15,600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,700.0 | 16,000.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,450.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,450.0 | 15,800.0 | 1.67× faster |
| subtract | 3 elements | 429.7 | 256.5 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 13,600.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 3,400.0 | 1.68× faster |
| remainder | 3 elements | 483.0 | 288.0 | 1.68× faster |
| logical xor | 1,024 elements | 2,151.6 | 1,282.9 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,200.0 | 15,600.0 | 1.68× faster |
| negative | 1,024 elements | 733.2 | 436.5 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,951.0 | 2,349.5 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,900.0 | 15,400.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 13,500.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,650.0 | 14,000.0 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 272.0 | 161.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,050.0 | 15,400.0 | 1.69× faster |
| integer pow | 1,024 elements, int64 | 2,476.8 | 1,463.5 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 13,050.0 | 1.69× faster |
| flip | 3 elements | 467.5 | 276.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| where(condition): 1d | 8 elements | 390.0 | 230.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| flip | 1,024 elements | 469.5 | 276.5 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.0 | 15,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 11,400.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.0 | 13,500.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,700.0 | 1.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,400.0 | 1.71× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,450.0 | 850.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 272.5 | 159.5 | 1.71× faster |
| Output reuse: add | 512 × 3, float64 | 1,010.0 | 590.0 | 1.71× faster |
| operator.right shift | 1,024 elements | 2,089.5 | 1,219.6 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 1,320.0 | 770.0 | 1.71× faster |
| sign | 1,024 elements | 1,691.3 | 986.4 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,550.0 | 11,400.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,600.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 11,000.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,850.0 | 1.72× faster |
| bitwise or | 1,024 elements | 1,184.9 | 688.8 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 3,400.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,200.0 | 12,900.0 | 1.72× faster |
| rint | 1,024 elements | 790.0 | 459.0 | 1.72× faster |
| arange | 1,024 elements | 843.8 | 489.9 | 1.72× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,800.0 | 1,045.0 | 1.72× faster |
| var | 1,024 elements | 11,382.5 | 6,596.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,950.0 | 1.73× faster |
| 2D vector subtraction | pre-existing rows | 487.8 | 281.7 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,350.0 | 12,900.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| isinf | 1,024 elements | 935.5 | 538.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,652.1 | 948.6 | 1.74× faster |
| trunc | 3 elements | 418.0 | 239.5 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,109.8 | 635.4 | 1.75× faster |
| logical or | 1,024 elements | 1,572.2 | 898.5 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,600.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| frombuffer | 3 elements | 283.5 | 162.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,650.0 | 10,650.0 | 1.75× faster |
| isscalar | 1,024 elements | 646.0 | 365.5 | 1.77× faster |
| diagonal | 32 × 32 | 720.5 | 407.5 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 650.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,550.0 | 2,000.0 | 1.77× faster |
| interp.periodic | 1,024 elements | 50,608.0 | 28,489.5 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 1,136.8 | 639.3 | 1.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,060.0 | 15,210.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,260.0 | 7,430.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,843.8 | 3,833.4 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 950.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,130.0 | 630.0 | 1.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,785.0 | 4,340.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,950.0 | 2,200.0 | 1.80× faster |
| diagonal | 1 × 3 | 730.5 | 406.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,500.0 | 1.80× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| frombuffer | 1,024 elements | 287.5 | 159.5 | 1.80× faster |
| fmax | 3 elements | 468.0 | 259.5 | 1.80× faster |
| multiply | 1,024 elements | 798.5 | 442.3 | 1.81× faster |
| abs | 1,024 elements | 724.5 | 400.2 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 870.0 | 480.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 870.0 | 480.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 4,400.0 | 1.82× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,055.0 | 580.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,628.5 | 1,440.1 | 1.83× faster |
| subtract | 1,024 elements | 818.1 | 448.1 | 1.83× faster |
| var | 3 elements | 9,256.0 | 5,065.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| copysign | 3 elements | 454.5 | 248.5 | 1.83× faster |
| squeeze | 1 × 3 | 367.0 | 200.5 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,643.0 | 1,442.8 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| where(condition): 2d | 8 × 2 | 660.0 | 360.0 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,995.0 | 15,265.0 | 1.83× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 970.0 | 1.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,250.0 | 7,220.0 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,470.0 | 800.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 2,800.0 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| divide | 3 elements | 422.6 | 229.6 | 1.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,160.0 | 630.0 | 1.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,490.0 | 14,910.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,500.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| floor divide | 3 elements | 474.9 | 255.4 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,650.0 | 1.86× faster |
| fabs | 3 elements | 405.0 | 217.0 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,726.0 | 1,460.5 | 1.87× faster |
| ndim | 3 elements | 210.0 | 112.5 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| absolute | 1,024 elements | 726.2 | 386.5 | 1.88× faster |
| ndim | 1,024 elements | 210.5 | 112.0 | 1.88× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,430.0 | 760.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,750.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,150.0 | 2,200.0 | 1.89× faster |
| normalize | 1,024 elements | 3,081.2 | 1,632.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| zeros | 1,024 elements | 368.7 | 195.1 | 1.89× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 870.0 | 460.0 | 1.89× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,090.0 | 2,690.0 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,361.1 | 1,247.2 | 1.89× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,050.0 | 5,300.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| square | 3 elements | 410.0 | 215.5 | 1.90× faster |
| empty | 3 elements | 199.6 | 104.9 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,267.0 | 664.7 | 1.91× faster |
| isnan | 1,024 elements | 865.0 | 453.5 | 1.91× faster |
| fromiter | 3 elements | 638.5 | 334.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,300.0 | 1.91× faster |
| Array method: min | 1,024 elements | 911.4 | 477.2 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,400.0 | 2,300.0 | 1.91× faster |
| empty like | 3 elements | 331.5 | 173.0 | 1.92× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 502.1 | 261.7 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,700.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 3,691.3 | 1,923.3 | 1.92× faster |
| fmin | 3 elements | 477.0 | 248.5 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,200.0 | 2,700.0 | 1.93× faster |
| size | 1,024 elements | 251.5 | 130.5 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 2,200.0 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 870.0 | 450.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,450.0 | 2,300.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,860.0 | 960.0 | 1.94× faster |
| size | 3 elements | 254.0 | 131.0 | 1.94× faster |
| true divide | 3 elements | 435.8 | 223.9 | 1.95× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.0 | 750.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,450.0 | 3,300.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,040.0 | 530.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,950.0 | 1,500.0 | 1.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 3,300.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 6,600.0 | 1.97× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,720.0 | 2,900.0 | 1.97× faster |
| arcsinh | 3 elements | 464.5 | 235.0 | 1.98× faster |
| unique | 1,024 elements | 15,824.0 | 7,988.6 | 1.98× faster |
| zeros | 3 elements | 233.0 | 117.4 | 1.98× faster |
| remainder | 1,024 elements | 14,918.0 | 7,511.3 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,490.0 | 750.0 | 1.99× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,115.1 | 561.2 | 1.99× faster |
| nvarray | 1,024 elements | 333.5 | 167.8 | 1.99× faster |
| add | 1,024 elements | 885.1 | 445.0 | 1.99× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,110.0 | 1,560.0 | 1.99× faster |
| left shift | 1,024 elements | 1,757.4 | 881.5 | 1.99× faster |
| Array method: max | 1,024 elements | 916.8 | 459.7 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| isscalar | 3 elements | 650.5 | 325.0 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 2,296.6 | 1,144.7 | 2.01× faster |
| concatenate | 3 elements | 796.0 | 396.5 | 2.01× faster |
| array | 3 elements | 380.2 | 189.1 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,630.0 | 14,225.0 | 2.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 485.9 | 241.3 | 2.01× faster |
| atleast 2d | 1,024 elements | 554.0 | 275.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,650.0 | 2,800.0 | 2.02× faster |
| expm1 | 3 elements | 428.0 | 212.0 | 2.02× faster |
| arctan | 3 elements | 400.0 | 198.0 | 2.02× faster |
| dot | 1,024 elements | 832.0 | 410.3 | 2.03× faster |
| mod | 1,024 elements | 14,913.0 | 7,353.6 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| atleast 2d | 3 elements | 555.5 | 273.5 | 2.03× faster |
| empty | 1,024 elements | 239.0 | 117.2 | 2.04× faster |
| sin out | 8 elements | 510.0 | 250.0 | 2.04× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,370.0 | 1,160.0 | 2.04× faster |
| 2D vector addition | pre-existing rows | 479.1 | 234.4 | 2.04× faster |
| Output reuse: isinf | 8 × 3, float64 | 460.0 | 225.0 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,685.0 | 2,780.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,150.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 12,800.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| arcsin | 3 elements | 432.0 | 210.0 | 2.06× faster |
| bitwise xor | 1,024 elements | 1,181.5 | 574.1 | 2.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 484.8 | 235.5 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| sinh | 3 elements | 437.5 | 212.5 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| log10 | 3 elements | 428.0 | 207.0 | 2.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| rint | 3 elements | 411.5 | 198.5 | 2.07× faster |
| 3D vector addition | pre-existing rows | 487.1 | 234.9 | 2.07× faster |
| integer remainder | 1,024 elements, int64 | 8,421.0 | 4,055.3 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| fmin.different | 3 elements | 428.0 | 205.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| Array method: flatten | 3 elements | 279.8 | 134.2 | 2.08× faster |
| logical xor | 3 elements | 428.8 | 205.4 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| Output reuse: isfinite | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,640.0 | 1,260.0 | 2.10× faster |
| bitwise and | 1,024 elements | 1,172.2 | 559.3 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,410.0 | 2,095.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,800.0 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 5,719.8 | 2,710.5 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,290.0 | 610.0 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| exp | 3 elements | 421.5 | 199.0 | 2.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,570.0 | 740.0 | 2.12× faster |
| log1p | 3 elements | 417.0 | 196.5 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 8,800.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,950.0 | 5,150.0 | 2.13× faster |
| matmul | 1,024 elements | 1,016.3 | 477.8 | 2.13× faster |
| integer multiply | 1,024 elements, int64 | 1,110.1 | 521.8 | 2.13× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,166.5 | 548.3 | 2.13× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,790.0 | 840.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| integer remainder | 3 elements, int64 | 474.9 | 222.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| Array method: copy | 3 elements | 276.7 | 129.3 | 2.14× faster |
| degrees | 3 elements | 388.1 | 181.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,115.0 | 520.0 | 2.14× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 515.0 | 240.0 | 2.15× faster |
| operator.left shift | 1,024 elements | 1,695.5 | 789.9 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| Arguments: bincount weights | 8 elements | 580.0 | 270.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,500.0 | 12,300.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| square | 1,024 elements | 765.5 | 354.5 | 2.16× faster |
| log2 | 3 elements | 440.0 | 203.5 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,950.0 | 8,300.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,000.0 | 12,000.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| array equal | 1,024 elements | 2,057.5 | 948.5 | 2.17× faster |
| bincount | 3 elements | 427.5 | 197.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,600.0 | 3,500.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,100.0 | 8,300.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| bitwise not | 1,024 elements | 1,033.3 | 472.6 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| integer not equal | 3 elements, int64 | 463.6 | 211.9 | 2.19× faster |
| invert | 1,024 elements | 1,040.8 | 475.6 | 2.19× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: amin | 512 × 3, float64 | 15,600.0 | 7,105.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 476.1 | 216.3 | 2.20× faster |
| bitwise invert | 1,024 elements | 1,042.4 | 473.3 | 2.20× faster |
| operator.xor | 1,024 elements | 1,193.5 | 541.4 | 2.20× faster |
| log | 3 elements | 414.5 | 188.0 | 2.20× faster |
| integer power | 3 elements, int64 | 438.2 | 198.6 | 2.21× faster |
| prod | 1,024 elements | 2,594.5 | 1,175.5 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 450.5 | 204.0 | 2.21× faster |
| concatenate | 1,024 elements | 1,353.5 | 612.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,900.0 | 8,500.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,450.0 | 2,900.0 | 2.22× faster |
| isinf | 3 elements | 409.5 | 184.0 | 2.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,147.8 | 514.9 | 2.23× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| integer mod | 1,024 elements, int64 | 9,024.1 | 4,039.9 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,100.0 | 11,650.0 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 476.1 | 212.3 | 2.24× faster |
| sqrt out | 8 elements | 460.0 | 205.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,600.0 | 710.0 | 2.25× faster |
| Array method: astype | 1,024 elements | 1,014.8 | 449.5 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,000.0 | 3,100.0 | 2.26× faster |
| rad2deg | 3 elements | 422.3 | 186.9 | 2.26× faster |
| Output reuse: amax | 512 × 3, float64 | 16,440.0 | 7,275.0 | 2.26× faster |
| signbit | 1,024 elements | 943.0 | 417.0 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 650.0 | 2.26× faster |
| integer pow | 3 elements, int64 | 508.8 | 224.9 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| logical or | 3 elements | 457.4 | 201.8 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,800.0 | 3,000.0 | 2.27× faster |
| Output reuse: ceil | 8 × 3, float64 | 455.0 | 200.0 | 2.27× faster |
| radians | 3 elements | 408.8 | 179.5 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.0 | 11,800.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| empty like | 1,024 elements | 383.5 | 168.0 | 2.28× faster |
| deg2rad | 3 elements | 396.7 | 173.6 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| left shift | 3 elements | 428.0 | 187.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 437.7 | 190.8 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,400.0 | 2.29× faster |
| integer less equal | 3 elements, int64 | 427.5 | 186.3 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,750.0 | 11,650.0 | 2.30× faster |
| right shift | 3 elements | 427.6 | 186.0 | 2.30× faster |
| arctan2 | 3 elements | 467.9 | 203.5 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,150.0 | 1,800.0 | 2.31× faster |
| cumprod | 1,024 elements | 5,002.1 | 2,169.2 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer less | 3 elements, int64 | 458.3 | 198.2 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| isnan | 3 elements | 401.5 | 173.5 | 2.31× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,279.0 | 3,576.8 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,855.0 | 800.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| integer negative | 3 elements, int64 | 404.7 | 174.0 | 2.33× faster |
| argmax | 1,024 elements | 1,281.5 | 550.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,900.0 | 11,100.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,150.0 | 11,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,600.0 | 10,950.0 | 2.34× faster |
| array split | 1,024 elements | 6,721.5 | 2,871.5 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,600.0 | 4,950.0 | 2.34× faster |
| isfinite | 3 elements | 419.5 | 179.0 | 2.34× faster |
| signbit | 3 elements | 409.0 | 174.5 | 2.34× faster |
| integer greater | 3 elements, int64 | 451.7 | 192.0 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| integer operator.invert | 1,024 elements, int64 | 1,070.9 | 455.1 | 2.35× faster |
| less equal | 3 elements | 440.9 | 187.3 | 2.35× faster |
| Array method: astype | 3 elements | 375.6 | 159.2 | 2.36× faster |
| not equal | 3 elements | 443.7 | 188.0 | 2.36× faster |
| where(condition): 2d | 512 × 2 | 6,100.0 | 2,580.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| integer add | 3 elements, int64 | 426.2 | 179.2 | 2.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 880.0 | 370.0 | 2.38× faster |
| equal | 3 elements | 446.3 | 187.6 | 2.38× faster |
| bitwise xor | 3 elements | 433.7 | 182.2 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,100.0 | 3,400.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,100.0 | 3,400.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 860.0 | 360.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,600.0 | 2,750.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| greater equal | 3 elements | 484.6 | 201.9 | 2.40× faster |
| floor | 3 elements | 395.7 | 164.7 | 2.40× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,780.0 | 1,570.0 | 2.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 610.0 | 2.41× faster |
| round.decimals | 3 elements | 2,705.0 | 1,120.0 | 2.42× faster |
| less | 3 elements | 485.0 | 200.8 | 2.42× faster |
| integer subtract | 3 elements, int64 | 430.0 | 177.8 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Output reuse: fabs | 8 × 3, float64 | 485.0 | 200.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| column stack | 1,024 elements | 3,480.0 | 1,426.5 | 2.44× faster |
| integer multiply | 3 elements, int64 | 421.1 | 172.6 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,500.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 10,900.0 | 2.44× faster |
| bitwise and | 3 elements | 438.2 | 179.4 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,700.0 | 2.44× faster |
| maximum | 3 elements | 444.9 | 182.0 | 2.44× faster |
| minimum | 3 elements | 444.7 | 181.7 | 2.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,865.0 | 15,055.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,400.0 | 2.46× faster |
| Arguments: searchsorted right | 512 elements | 1,110.0 | 450.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,800.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| hypot | 3 elements | 444.4 | 178.6 | 2.49× faster |
| greater | 3 elements | 474.7 | 190.2 | 2.50× faster |
| operator.divmod | 3 elements | 1,130.3 | 452.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 21,800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Array method: flatten | 1,024 elements | 540.8 | 216.2 | 2.50× faster |
| arange | 3 elements | 462.0 | 184.6 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 369.5 | 147.5 | 2.51× faster |
| ceil | 3 elements | 411.7 | 164.2 | 2.51× faster |
| in-place mod | 1,024 elements | 9,300.0 | 3,700.0 | 2.51× faster |
| split | 1,024 elements | 7,569.5 | 3,011.5 | 2.51× faster |
| around.decimals | 3 elements | 2,748.0 | 1,092.5 | 2.52× faster |
| array equiv | 1,024 elements | 2,533.0 | 1,006.5 | 2.52× faster |
| indices | 32 × 32 | 3,939.0 | 1,565.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 21,800.0 | 2.54× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,350.0 | 1,320.0 | 2.54× faster |
| operator.matmul | 1,024 elements | 1,050.0 | 413.0 | 2.54× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 550.0 | 2.55× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,380.0 | 1,720.0 | 2.55× faster |
| logical and | 3 elements | 450.6 | 176.9 | 2.55× faster |
| copy | 3 elements | 529.0 | 207.5 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| nonzero | 3 elements | 584.0 | 228.5 | 2.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 2,050.0 | 800.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,600.0 | 2.57× faster |
| bitwise or | 3 elements | 463.8 | 180.4 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,150.0 | 2,000.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,200.0 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 425.6 | 163.9 | 2.60× faster |
| transpose | 1 × 3 | 397.5 | 153.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| transpose | 16 × 64 | 407.0 | 156.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,250.0 | 2,400.0 | 2.60× faster |
| nanmax | 1,024 elements, finite/NaN | 3,313.0 | 1,270.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| Array method: copy | 1,024 elements | 525.9 | 201.1 | 2.62× faster |
| squared length | 1,024 elements | 914.8 | 349.2 | 2.62× faster |
| operator.floordiv | 3 elements | 489.9 | 187.0 | 2.62× faster |
| result type | 1,024 elements | 217.2 | 82.8 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 800.0 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 3,308.0 | 1,260.0 | 2.63× faster |
| array split | 3 elements | 5,988.0 | 2,278.5 | 2.63× faster |
| result type | 3 elements | 217.4 | 82.7 | 2.63× faster |
| integer divmod | 3 elements, int64 | 1,360.6 | 516.6 | 2.63× faster |
| squared distance | 1,024 elements | 1,905.1 | 723.2 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 436.0 | 165.5 | 2.63× faster |
| tan | 3 elements | 419.8 | 159.2 | 2.64× faster |
| inner | 1,024 elements | 1,085.5 | 411.5 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,950.0 | 2,250.0 | 2.64× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| sign | 3 elements | 429.6 | 161.2 | 2.67× faster |
| Arguments: interp period | 512 elements | 21,295.0 | 7,990.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: hypot | 8 × 3, float64 | 860.0 | 320.0 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,300.0 | 5,300.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| sin | 3 elements | 398.3 | 147.1 | 2.71× faster |
| shape | 1,024 elements | 238.5 | 88.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,950.0 | 2.72× faster |
| invert | 3 elements | 388.4 | 142.7 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| integer positive | 3 elements, int64 | 417.7 | 153.1 | 2.73× faster |
| arccos | 3 elements | 412.5 | 151.1 | 2.73× faster |
| shape | 3 elements | 239.0 | 87.5 | 2.73× faster |
| bitwise not | 3 elements | 386.7 | 141.4 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| integer equal | 3 elements, int64 | 549.6 | 200.6 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| cos | 3 elements | 389.5 | 141.6 | 2.75× faster |
| bitwise invert | 3 elements | 391.6 | 142.1 | 2.76× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,647.0 | 11,844.0 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| interp.unordered | 1,024 elements | 37,498.5 | 13,527.5 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,600.0 | 4,900.0 | 2.78× faster |
| count nonzero | 3 elements | 316.5 | 114.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| split | 3 elements | 6,652.0 | 2,389.5 | 2.78× faster |
| integer operator.greater | 3 elements, int64 | 453.1 | 162.5 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 473.0 | 169.2 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: subtract | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| Output reuse: multiply | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,850.0 | 2.81× faster |
| operator.left shift | 3 elements | 476.7 | 169.1 | 2.82× faster |
| integer absolute | 3 elements, int64 | 418.1 | 148.0 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 491.7 | 173.7 | 2.83× faster |
| Array protocol: iter | 1,024 int64 elements | 32,845.0 | 11,596.5 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 481.1 | 169.1 | 2.85× faster |
| positive | 3 elements | 414.0 | 145.5 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,850.0 | 650.0 | 2.85× faster |
| integer abs | 3 elements, int64 | 401.2 | 140.8 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,428.9 | 500.8 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 481.7 | 168.7 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 481.5 | 168.6 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 1,015.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 476.9 | 166.8 | 2.86× faster |
| unravel index | 3 elements | 926.5 | 324.0 | 2.86× faster |
| operator.xor | 3 elements | 474.1 | 165.7 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,600.0 | 1,950.0 | 2.87× faster |
| integer operator.equal | 3 elements, int64 | 484.9 | 168.6 | 2.88× faster |
| 3D vector absolute value | pre-existing rows | 411.0 | 142.7 | 2.88× faster |
| integer subtract | 1,024 elements, int64 | 1,027.7 | 356.8 | 2.88× faster |
| operator.right shift | 3 elements | 482.7 | 167.4 | 2.88× faster |
| integer maximum | 3 elements, int64 | 443.1 | 153.6 | 2.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,980.0 | 1,375.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 410.5 | 141.8 | 2.89× faster |
| integer minimum | 3 elements, int64 | 439.9 | 151.9 | 2.90× faster |
| reshape | 1,024 elements | 727.5 | 250.5 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,500.0 | 3,950.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 1,800.0 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| flatnonzero | 1,024 elements | 4,936.0 | 1,692.0 | 2.92× faster |
| Output reuse: equal | 8 × 3, float64 | 760.0 | 260.0 | 2.92× faster |
| logical not | 3 elements | 415.7 | 142.1 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 499.8 | 170.7 | 2.93× faster |
| sqrt | 3 elements | 437.2 | 149.2 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,500.0 | 2,900.0 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,950.0 | 2,700.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Array method: all | 1,024 elements | 2,281.1 | 773.1 | 2.95× faster |
| Output reuse: round | 8 × 3, float64 | 1,210.0 | 410.0 | 2.95× faster |
| argmin | 1,024 elements | 1,293.5 | 438.0 | 2.95× faster |
| Output reuse: copysign | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 478.5 | 161.0 | 2.97× faster |
| integer operator.bitwise and | 3 elements, int64 | 494.5 | 166.3 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 478.6 | 160.2 | 2.99× faster |
| 2D vector unary plus | pre-existing rows | 425.9 | 142.0 | 3.00× faster |
| integer operator.bitwise or | 3 elements, int64 | 501.2 | 167.1 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,080.0 | 360.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 2,100.0 | 3.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 2,100.0 | 3.02× faster |
| Output reuse: maximum | 8 × 3, float64 | 760.0 | 250.0 | 3.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 760.0 | 250.0 | 3.04× faster |
| absolute | 3 elements | 400.8 | 131.3 | 3.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,420.0 | 1,120.0 | 3.05× faster |
| abs | 3 elements | 402.6 | 131.8 | 3.05× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,070.0 | 350.0 | 3.06× faster |
| Array method: prod | 3 elements | 750.0 | 245.0 | 3.06× faster |
| nonzero | 1,024 elements | 4,722.5 | 1,542.5 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| integer add | 1,024 elements, int64 | 1,157.6 | 376.3 | 3.08× faster |
| linspace: dtype=float64 | 512 samples | 6,400.0 | 2,080.0 | 3.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,785.0 | 1,230.0 | 3.08× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 550.0 | 3.09× faster |
| integer mod | 3 elements, int64 | 642.3 | 207.2 | 3.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,040.0 | 980.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 2,270.0 | 730.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| linspace: endpoint=False | 512 samples | 5,140.0 | 1,640.0 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| reshape | 3 elements | 745.0 | 236.0 | 3.16× faster |
| isneginf | 1,024 elements | 2,519.5 | 798.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 4,300.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,110.0 | 350.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,650.0 | 3.18× faster |
| Output reuse: positive | 512 × 3, float64 | 1,050.0 | 330.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,900.0 | 3.19× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,525.0 | 790.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,240.0 | 700.0 | 3.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,530.0 | 4,540.0 | 3.20× faster |
| where | 1,024 elements | 2,309.4 | 719.5 | 3.21× faster |
| bool | scalar 3 | 279.5 | 87.0 | 3.21× faster |
| negative | 3 elements | 423.5 | 131.8 | 3.21× faster |
| bool | scalar 1,024 | 278.0 | 86.5 | 3.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,450.0 | 5,100.0 | 3.23× faster |
| unique: return counts | 512 elements | 13,705.0 | 4,235.0 | 3.24× faster |
| Arguments: index range | 512 × 3, float64 | 29,610.0 | 9,120.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,900.0 | 3.26× faster |
| linspace: retstep=True | 512 samples | 5,915.0 | 1,815.0 | 3.26× faster |
| Output reuse: not equal | 8 × 3, float64 | 750.0 | 230.0 | 3.26× faster |
| copy | 1,024 elements | 874.5 | 268.0 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| vstack | 1,024 elements | 3,060.5 | 935.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 955.0 | 291.5 | 3.28× faster |
| integer operator.invert | 3 elements, int64 | 416.7 | 126.9 | 3.28× faster |
| fliplr | 1,024 elements | 413.0 | 125.5 | 3.29× faster |
| integer operator.negative | 3 elements, int64 | 428.1 | 129.8 | 3.30× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 5,000.0 | 3.30× faster |
| array equal | 3 elements | 1,431.5 | 433.5 | 3.30× faster |
| Output reuse: less equal | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| Output reuse: greater | 8 × 3, float64 | 760.0 | 230.0 | 3.30× faster |
| distance | 1,024 elements | 2,852.5 | 861.6 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| take | 1,024 elements | 4,495.0 | 1,355.5 | 3.32× faster |
| diag | 3 elements | 1,189.5 | 357.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 1,272.5 | 381.5 | 3.34× faster |
| frombuffer.offset | 1,024 elements | 599.0 | 179.5 | 3.34× faster |
| array equiv | 3 elements | 1,896.5 | 568.0 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 4,100.0 | 3.34× faster |
| 2D vector negation | pre-existing rows | 450.0 | 134.6 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,700.0 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,200.0 | 3.36× faster |
| linspace: dtype=int64 | 512 samples | 8,125.0 | 2,420.0 | 3.36× faster |
| integer operator.add | 1,024 elements, int64 | 1,150.7 | 342.4 | 3.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 620.0 | 3.37× faster |
| isclose | 1,024 elements | 19,203.0 | 5,696.5 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 4,150.0 | 3.37× faster |
| fliplr | 3 elements | 405.0 | 120.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,700.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,194.3 | 353.4 | 3.38× faster |
| frombuffer.offset | 3 elements | 602.5 | 178.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,424.5 | 715.5 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| eye | 32 × 32 | 1,632.5 | 481.5 | 3.39× faster |
| broadcast arrays | 3 elements | 1,288.5 | 380.0 | 3.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Array method: min | 3 elements | 677.7 | 199.7 | 3.39× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,575.0 | 2,820.0 | 3.40× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,800.0 | 4,650.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,385.0 | 700.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 225.0 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,062.6 | 310.4 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| Array method: max | 3 elements | 687.9 | 200.6 | 3.43× faster |
| 3D vector negation | pre-existing rows | 450.6 | 131.4 | 3.43× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,400.0 | 1,865.0 | 3.43× faster |
| Output reuse: sum | 512 × 3, float64 | 7,915.0 | 2,305.0 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 998.5 | 290.1 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 366.0 | 106.0 | 3.45× faster |
| linspace: dtype=bool | 512 samples | 7,565.0 | 2,190.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,750.0 | 3,400.0 | 3.46× faster |
| random.rand | 3 elements | 641.5 | 185.5 | 3.46× faster |
| integer operator.absolute | 3 elements, int64 | 428.2 | 123.7 | 3.46× faster |
| diag | 32 elements | 1,608.5 | 464.5 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,395.0 | 980.0 | 3.46× faster |
| integer operator.positive | 3 elements, int64 | 446.7 | 128.9 | 3.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,400.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,500.0 | 3.49× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,410.0 | 690.0 | 3.49× faster |
| Arguments: take clip | 512 × 3, float64 | 6,185.0 | 1,770.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,373.5 | 678.5 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 4,200.0 | 3.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,030.0 | 865.0 | 3.50× faster |
| column stack | 3 elements | 2,188.5 | 624.0 | 3.51× faster |
| flatnonzero | 3 elements | 1,119.0 | 318.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,850.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,050.0 | 3,400.0 | 3.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,370.0 | 1,790.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 4,200.0 | 3.56× faster |
| vstack | 3 elements | 2,337.0 | 655.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 968.0 | 270.8 | 3.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 400.0 | 3.57× faster |
| Array method: sum | 1,024 elements | 952.8 | 266.1 | 3.58× faster |
| ptp | 1,024 elements | 2,914.5 | 810.5 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,490.0 | 970.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,630.0 | 730.0 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,800.0 | 3.61× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,840.0 | 510.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,100.0 | 3.61× faster |
| divmod | 3 elements | 1,145.2 | 317.0 | 3.61× faster |
| 2D vector addition | indexed row, tuple as left operand | 988.7 | 273.4 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,650.0 | 4,050.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,400.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 955.1 | 263.6 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| Arguments: index range | 8 × 3, float64 | 2,340.0 | 645.0 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,018.6 | 280.6 | 3.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,800.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| ix  | 3 elements | 2,160.7 | 592.8 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,450.0 | 3,400.0 | 3.66× faster |
| int64 | scalar 1,024 | 316.5 | 86.0 | 3.68× faster |
| diff | 3 elements | 2,043.5 | 553.5 | 3.69× faster |
| around | 1,024 elements | 1,745.5 | 472.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,024.9 | 275.6 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,009.6 | 270.7 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,700.0 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 5,400.0 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,018.0 | 270.7 | 3.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,495.0 | 1,195.0 | 3.76× faster |
| intp | scalar 3 | 320.5 | 85.0 | 3.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,755.0 | 730.0 | 3.77× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: searchsorted right | 8 elements | 1,060.0 | 280.0 | 3.79× faster |
| intp | scalar 1,024 | 320.0 | 84.5 | 3.79× faster |
| cumsum | 1,024 elements | 3,991.5 | 1,053.0 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,015.7 | 267.7 | 3.79× faster |
| isposinf | 1,024 elements | 3,117.0 | 821.5 | 3.79× faster |
| int64 | scalar 3 | 319.0 | 84.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| allclose | 1,024 elements | 21,333.5 | 5,612.5 | 3.80× faster |
| Output reuse: stack | 8 × 3, float64 | 2,890.0 | 760.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,016.8 | 266.9 | 3.81× faster |
| trace | 32 × 32 | 1,226.0 | 321.5 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,600.0 | 3.83× faster |
| Output reuse: take | 512 × 3, float64 | 6,410.0 | 1,670.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,064.0 | 277.2 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,245.0 | 3,450.0 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 613.7 | 159.5 | 3.85× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,500.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,041.9 | 269.0 | 3.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,185.0 | 3.87× faster |
| meshgrid | two 32-element vectors | 12,895.5 | 3,326.5 | 3.88× faster |
| unique: return index | 512 elements | 16,330.0 | 4,210.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,047.6 | 269.9 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,068.6 | 275.3 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,750.0 | 5,600.0 | 3.88× faster |
| clip | 1,024 elements | 2,943.8 | 756.8 | 3.89× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 550.0 | 3.89× faster |
| stack | 1,024 elements | 3,127.5 | 802.0 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 3,200.0 | 3.91× faster |
| diff | 1,024 elements | 2,839.0 | 725.0 | 3.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 5,400.0 | 3.93× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,460.0 | 1,900.0 | 3.93× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,070.7 | 271.5 | 3.94× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,530.0 | 1,905.0 | 3.95× faster |
| rollaxis | 16 × 64 | 714.0 | 180.5 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,250.0 | 3,600.0 | 3.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 5,300.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,970.0 | 2,510.0 | 3.97× faster |
| rollaxis | 1 × 3 | 730.0 | 183.5 | 3.98× faster |
| identity | 2 × 2 | 1,618.0 | 406.0 | 3.99× faster |
| amin | 1,024 elements | 1,665.7 | 417.8 | 3.99× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,330.0 | 835.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,930.0 | 1,230.0 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 894.6 | 222.8 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,700.0 | 4.03× faster |
| 2D vector addition | existing row, tuple as left operand | 781.8 | 193.1 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.0 | 3,750.0 | 4.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,200.0 | 1,775.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,050.0 | 6,900.0 | 4.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,750.0 | 430.0 | 4.07× faster |
| ravel multi index | 3 elements | 1,062.5 | 261.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,850.0 | 700.0 | 4.07× faster |
| eye | 2 × 2 | 1,510.5 | 371.0 | 4.07× faster |
| positive | 1,024 elements | 869.8 | 212.8 | 4.09× faster |
| amax | 1,024 elements | 1,652.3 | 403.7 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,750.0 | 3,600.0 | 4.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,140.0 | 4.11× faster |
| take | 3 elements | 1,006.0 | 245.0 | 4.11× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,685.0 | 410.0 | 4.11× faster |
| Array method: any | 3 elements | 1,545.0 | 375.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| searchsorted | 1,024 elements | 15,636.0 | 3,781.0 | 4.14× faster |
| Array protocol: contains | 1,024 int64 elements | 2,223.6 | 536.8 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 803.2 | 193.8 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| rad2deg | 1,024 elements | 2,078.4 | 498.8 | 4.17× faster |
| identity | 32 × 32 | 2,223.5 | 533.0 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,335.0 | 320.0 | 4.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.0 | 580.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 818.8 | 195.8 | 4.18× faster |
| cross | 1,024 × 3 | 26,584.5 | 6,350.9 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,150.0 | 2,900.0 | 4.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| round | 1,024 elements | 1,883.0 | 447.9 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| trace | 1 × 3 | 1,222.5 | 290.0 | 4.22× faster |
| degrees | 1,024 elements | 2,065.1 | 488.8 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 836.6 | 197.4 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,550.0 | 600.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,280.0 | 990.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,430.0 | 330.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,600.0 | 4.34× faster |
| integer positive | 1,024 elements, int64 | 1,000.0 | 230.0 | 4.35× faster |
| full | 3 elements | 843.0 | 193.5 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: var | 512 × 3, float64 | 29,685.0 | 6,810.0 | 4.36× faster |
| 2D vector addition | existing row, tuple as right operand | 778.9 | 178.6 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| Output reuse: radians | 512 × 3, float64 | 2,540.0 | 580.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 650.0 | 4.38× faster |
| 2D vector subtraction | existing row, tuple as right operand | 789.8 | 180.1 | 4.39× faster |
| broadcast to | 1,024 elements | 2,319.5 | 527.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,492.0 | 339.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,600.0 | 4,900.0 | 4.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 786.9 | 178.1 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 777.1 | 175.8 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,415.0 | 320.0 | 4.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,610.0 | 590.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 781.8 | 176.3 | 4.43× faster |
| expand dims | 3 elements | 1,463.0 | 329.0 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,800.0 | 4,900.0 | 4.45× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,300.0 | 5,900.0 | 4.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 822.7 | 183.9 | 4.47× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,090.0 | 690.0 | 4.48× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,590.0 | 2,140.0 | 4.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 819.7 | 182.3 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| outer | 1,024 elements | 16,614.5 | 3,687.5 | 4.51× faster |
| 3D vector addition | existing row, tuple as right operand | 819.5 | 181.3 | 4.52× faster |
| Output reuse: std | 512 × 3, float64 | 30,760.0 | 6,790.0 | 4.53× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 776.1 | 171.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,200.0 | 4.54× faster |
| broadcast to | 3 elements | 2,303.0 | 507.0 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 818.2 | 180.0 | 4.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,410.0 | 750.0 | 4.55× faster |
| full like | 3 elements | 1,146.0 | 251.5 | 4.56× faster |
| 3D vector subtraction | existing row, tuple as right operand | 838.8 | 183.7 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,190.0 | 1,790.0 | 4.58× faster |
| all | 1,024 elements | 3,416.3 | 745.9 | 4.58× faster |
| integer divide | 3 elements, int64 | 982.9 | 214.0 | 4.59× faster |
| ix  | 1,024 elements | 2,523.1 | 547.4 | 4.61× faster |
| stack | 3 elements | 2,330.5 | 504.8 | 4.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,935.0 | 1,715.0 | 4.63× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,595.0 | 1,640.0 | 4.63× faster |
| integer true divide | 3 elements, int64 | 992.3 | 214.0 | 4.64× faster |
| broadcast shapes | 3 elements | 1,307.5 | 281.5 | 4.64× faster |
| interp | 3 elements | 984.5 | 211.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| vecdot | 3 elements | 819.0 | 175.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,700.0 | 4.68× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,390.0 | 510.0 | 4.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,395.0 | 510.0 | 4.70× faster |
| interp.unordered | 3 elements | 930.0 | 198.0 | 4.70× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 5,400.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 5,990.0 | 1,270.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,250.0 | 4,700.0 | 4.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,910.0 | 2,090.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,230.0 | 680.0 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 950.0 | 200.0 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 950.0 | 200.0 | 4.75× faster |
| matmul | 3 elements | 880.1 | 185.1 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| determinant | 32 × 32 | 10,747.5 | 2,241.4 | 4.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,900.0 | 5,800.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| full like | 1,024 elements | 1,456.5 | 299.5 | 4.86× faster |
| Output reuse: mean | 512 × 3, float64 | 10,955.0 | 2,250.0 | 4.87× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 855.5 | 175.7 | 4.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,280.0 | 670.0 | 4.90× faster |
| linalg.det | 32 × 32 | 10,930.0 | 2,227.7 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,395.0 | 690.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,700.0 | 750.0 | 4.93× faster |
| broadcast shapes | 1,024 elements | 1,431.0 | 289.5 | 4.94× faster |
| integer operator.positive | 1,024 elements, int64 | 978.2 | 197.8 | 4.95× faster |
| Arguments: var correction | 512 × 3, float64 | 28,700.0 | 5,795.0 | 4.95× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,605.0 | 5,960.0 | 4.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,665.0 | 5,950.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 2,820.5 | 564.0 | 5.00× faster |
| full | 1,024 elements | 1,189.0 | 237.5 | 5.01× faster |
| Arguments: std correction | 512 × 3, float64 | 29,375.0 | 5,860.0 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,335.0 | 5,845.0 | 5.02× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,010.0 | 400.0 | 5.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,060.0 | 5,770.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 1,300.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,050.0 | 5.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,360.0 | 860.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,550.0 | 700.0 | 5.07× faster |
| repeat | 3 elements | 1,006.0 | 197.5 | 5.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,050.0 | 4,100.0 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,650.0 | 4,200.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,550.0 | 300.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,550.0 | 300.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,100.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,950.0 | 4,200.0 | 5.23× faster |
| Array protocol: repr | 1,024 int64 elements | 32,355.0 | 6,137.2 | 5.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| where | 3 elements | 1,047.5 | 197.9 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 220.0 | 5.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,420.0 | 830.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D vector cross product | pre-existing rows | 476.7 | 89.3 | 5.34× faster |
| array | 1,024 elements | 36,930.0 | 6,910.4 | 5.34× faster |
| argmin | 3 elements | 1,074.5 | 201.0 | 5.35× faster |
| Arguments: unique equal nan | 512 elements | 13,890.0 | 2,595.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,450.0 | 1,200.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,100.0 | 5.39× faster |
| integer operator.true divide | 3 elements, int64 | 1,061.8 | 196.7 | 5.40× faster |
| fabs | 1,024 elements | 2,572.5 | 476.5 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,150.0 | 4,100.0 | 5.40× faster |
| hstack | 1,024 elements | 2,574.9 | 475.4 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 907.3 | 167.5 | 5.42× faster |
| meshgrid | two 3-element vectors | 11,734.0 | 2,162.5 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 780.0 | 5.49× faster |
| searchsorted | 3 elements | 1,102.5 | 200.5 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,675.0 | 2,280.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,645.0 | 470.0 | 5.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,110.0 | 1,080.0 | 5.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 760.0 | 5.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,510.0 | 1,320.0 | 5.69× faster |
| zeros like: dtype=bool | 8 elements | 1,140.0 | 200.0 | 5.70× faster |
| repeat | 1,024 elements | 6,865.5 | 1,201.5 | 5.71× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,330.0 | 580.0 | 5.74× faster |
| argmax | 3 elements | 1,066.5 | 185.5 | 5.75× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,435.0 | 3,550.0 | 5.76× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,830.0 | 660.0 | 5.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,700.0 | 5.82× faster |
| argsort | 3 elements, non-monotonic | 1,248.5 | 213.5 | 5.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,990.0 | 1,020.0 | 5.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 260.0 | 5.88× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,105.0 | 1,880.0 | 5.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,300.0 | 3,395.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,200.0 | 700.0 | 6.00× faster |
| zeros like: dtype=int | 8 elements | 1,150.0 | 190.0 | 6.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,429.0 | 4,192.0 | 6.07× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,440.0 | 12,270.0 | 6.07× faster |
| deg2rad | 1,024 elements | 2,038.2 | 335.9 | 6.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,235.0 | 11,205.0 | 6.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,595.0 | 12,080.0 | 6.09× faster |
| ravel multi index | 1,024 elements | 6,153.5 | 1,009.0 | 6.10× faster |
| Array method: sum | 3 elements | 663.2 | 108.0 | 6.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 700.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 1,230.0 | 200.0 | 6.15× faster |
| Array method: mean | 3 elements | 2,380.0 | 386.5 | 6.16× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,500.0 | 1,050.0 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 1,201.5 | 192.0 | 6.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,325.5 | 3,342.0 | 6.38× faster |
| Array method: all | 3 elements | 1,307.7 | 204.6 | 6.39× faster |
| operator.matmul | 3 elements | 926.0 | 144.0 | 6.43× faster |
| sum | 1,024 elements | 1,898.4 | 293.3 | 6.47× faster |
| Output reuse: amax | 8 × 3, float64 | 2,460.0 | 380.0 | 6.47× faster |
| zeros like: dtype=float | 512 elements | 1,360.0 | 210.0 | 6.48× faster |
| radians | 1,024 elements | 2,073.8 | 320.1 | 6.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=float | 8 elements | 1,170.0 | 180.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 2,410.0 | 370.0 | 6.51× faster |
| argwhere | 1,024 elements | 7,429.4 | 1,139.9 | 6.52× faster |
| zeros like: dtype=int | 512 elements | 1,380.0 | 210.0 | 6.57× faster |
| ones | 1,024 elements | 1,232.3 | 187.0 | 6.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,450.0 | 3,700.0 | 6.61× faster |
| std | 1,024 elements | 11,967.5 | 1,776.5 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 79,865.0 | 11,810.0 | 6.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,700.0 | 690.0 | 6.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,205.0 | 470.0 | 6.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,095.0 | 4,805.0 | 6.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,185.0 | 460.0 | 6.92× faster |
| ones like | 3 elements | 1,274.0 | 183.5 | 6.94× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,760.0 | 540.0 | 6.96× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,520.0 | 360.0 | 7.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,030.0 | 290.0 | 7.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,035.0 | 290.0 | 7.02× faster |
| Arguments: unique options | 512 elements | 33,785.0 | 4,800.0 | 7.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,170.0 | 870.0 | 7.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,920.0 | 410.0 | 7.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| ones like | 1,024 elements | 1,666.5 | 233.5 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,710.0 | 655.0 | 7.19× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,670.0 | 230.0 | 7.26× faster |
| Output reuse: prod | 8 × 3, float64 | 2,040.0 | 280.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| Array method: any | 1,024 elements | 2,842.0 | 387.5 | 7.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,550.0 | 620.0 | 7.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,200.0 | 3,700.0 | 7.35× faster |
| inner | 3 elements | 925.5 | 125.5 | 7.37× faster |
| Output reuse: sum | 8 × 3, float64 | 2,180.0 | 295.0 | 7.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,090.0 | 950.0 | 7.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| prod | 3 elements | 1,394.5 | 184.5 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,715.0 | 620.0 | 7.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,735.0 | 620.0 | 7.64× faster |
| round | 3 elements | 1,201.0 | 156.9 | 7.65× faster |
| cumsum | 3 elements | 1,480.0 | 193.0 | 7.67× faster |
| indices | 2 × 2 | 2,612.5 | 339.5 | 7.70× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,620.0 | 210.0 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 10,355.5 | 1,340.5 | 7.73× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 311,760.0 | 40,330.0 | 7.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,900.0 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 1,024 elements | 1,544.9 | 198.7 | 7.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,045.0 | 260.0 | 7.87× faster |
| mean | 1,024 elements | 3,127.5 | 396.5 | 7.89× faster |
| ones | 3 elements | 927.9 | 116.7 | 7.95× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,990.0 | 250.0 | 7.96× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,205.0 | 275.0 | 8.02× faster |
| random.uniform | 3 elements | 2,018.0 | 250.0 | 8.07× faster |
| Arguments: interp period | 8 elements | 11,125.0 | 1,370.0 | 8.12× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,560.0 | 190.0 | 8.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: all | 8 × 3, float64 | 2,340.0 | 270.0 | 8.67× faster |
| isneginf | 3 elements | 1,497.0 | 172.5 | 8.68× faster |
| tile | 1,024 elements | 3,126.0 | 358.5 | 8.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.0 | 1,700.0 | 8.76× faster |
| linspace: dtype=int64 | 8 samples | 6,495.0 | 740.0 | 8.78× faster |
| clip | 3 elements | 2,198.3 | 250.1 | 8.79× faster |
| hstack | 3 elements | 1,745.3 | 198.5 | 8.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| dot | 3 elements | 719.5 | 81.7 | 8.81× faster |
| outer | 3 elements | 2,181.0 | 247.5 | 8.81× faster |
| 3D vector dot product | pre-existing rows | 721.1 | 81.8 | 8.82× faster |
| unique: return index | 8 elements | 5,650.0 | 640.0 | 8.83× faster |
| linspace | 1,024 elements | 6,988.9 | 787.3 | 8.88× faster |
| interp.periodic | 3 elements | 10,758.0 | 1,207.5 | 8.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,390.0 | 600.0 | 8.98× faster |
| 2D vector dot product | pre-existing rows | 714.0 | 79.2 | 9.02× faster |
| Output reuse: any | 8 × 3, float64 | 2,410.0 | 265.0 | 9.09× faster |
| any | 3 elements | 2,225.5 | 244.5 | 9.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,280.0 | 580.0 | 9.10× faster |
| zeros like | 3 elements | 1,248.3 | 134.6 | 9.27× faster |
| diagflat | 32 elements | 5,013.5 | 538.0 | 9.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,800.0 | 9.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,800.0 | 9.61× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,020.0 | 210.0 | 9.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,800.0 | 9.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,450.0 | 1,800.0 | 9.69× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,040.0 | 210.0 | 9.71× faster |
| ptp | 3 elements | 2,522.5 | 258.0 | 9.78× faster |
| linspace: dtype=float64 | 8 samples | 5,610.0 | 570.0 | 9.84× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,220.0 | 530.0 | 9.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,700.0 | 170.0 | 10.00× faster |
| amin | 3 elements | 1,379.1 | 137.2 | 10.05× faster |
| Output reuse: all | 512 × 3, float64 | 10,335.0 | 1,025.0 | 10.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,095.0 | 2,090.0 | 10.09× faster |
| amax | 3 elements | 1,406.0 | 137.2 | 10.25× faster |
| unique: axis=0, return counts | 512 × 2 | 226,815.0 | 22,005.0 | 10.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,830.0 | 2,020.0 | 10.31× faster |
| diagflat | 3 elements | 4,455.5 | 426.5 | 10.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,620.0 | 1,970.0 | 10.47× faster |
| sum | 3 elements | 1,431.1 | 135.6 | 10.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,420.0 | 510.0 | 10.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,175.0 | 5,135.0 | 10.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,110.0 | 380.0 | 10.82× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,120.0 | 380.0 | 10.84× faster |
| cumprod | 3 elements | 1,681.9 | 154.9 | 10.86× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,585.0 | 5,670.0 | 10.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,500.0 | 230.0 | 10.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,040.0 | 5,505.0 | 10.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,400.0 | 2,300.0 | 11.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,890.0 | 5,060.0 | 11.05× faster |
| squared length | 3 elements | 778.2 | 70.1 | 11.10× faster |
| linspace: dtype=bool | 8 samples | 6,040.0 | 540.0 | 11.19× faster |
| isposinf | 3 elements | 1,928.5 | 172.0 | 11.21× faster |
| unique: axis=0, return index | 512 × 2 | 244,255.0 | 21,720.0 | 11.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.0 | 1,200.0 | 11.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,125.0 | 5,160.0 | 11.46× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,240.0 | 5,150.0 | 11.50× faster |
| nansum | 3 elements, finite/NaN | 4,224.5 | 356.0 | 11.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,695.0 | 5,030.0 | 11.87× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,300.0 | 2,300.0 | 11.87× faster |
| mean | 3 elements | 2,671.5 | 225.0 | 11.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,700.0 | 310.0 | 11.94× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,705.0 | 310.0 | 11.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,280.0 | 5,025.0 | 12.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,920.0 | 22,570.0 | 12.00× faster |
| 3D vector squared length | pre-existing rows | 842.8 | 70.2 | 12.01× faster |
| linspace: retstep=True | 8 samples | 4,960.0 | 410.0 | 12.10× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,665.0 | 220.0 | 12.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,450.0 | 1,430.0 | 12.20× faster |
| 2D vector squared length | pre-existing rows | 848.0 | 69.1 | 12.27× faster |
| linspace: endpoint=False | 8 samples | 4,570.0 | 370.0 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 1,100.0 | 12.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 300.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,350.0 | 1,100.0 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,350.0 | 1,000.0 | 13.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,350.0 | 400.0 | 13.38× faster |
| tile | 3 elements | 2,657.5 | 198.5 | 13.39× faster |
| roll | 1,024 elements | 7,476.5 | 557.0 | 13.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,600.0 | 1,000.0 | 13.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,680.0 | 270.0 | 13.63× faster |
| 2D vector distance | pre-existing rows | 1,996.9 | 144.1 | 13.86× faster |
| unravel index | 1,024 elements | 15,424.5 | 1,110.5 | 13.89× faster |
| 3D vector distance | pre-existing rows | 2,061.0 | 147.0 | 14.02× faster |
| linalg.norm | 3 elements | 1,565.3 | 107.5 | 14.56× faster |
| all | 3 elements | 2,145.1 | 147.1 | 14.58× faster |
| distance | 3 elements | 2,055.1 | 140.8 | 14.60× faster |
| 3D vector length (norm) | pre-existing rows | 1,369.7 | 93.3 | 14.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,160.0 | 3,990.0 | 14.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,420.0 | 3,950.0 | 15.04× faster |
| argwhere | 3 elements | 2,391.9 | 158.6 | 15.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 350.0 | 15.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,880.0 | 190.0 | 15.16× faster |
| squared distance | 3 elements | 1,314.1 | 85.9 | 15.30× faster |
| 2D vector length (norm) | pre-existing rows | 1,412.5 | 92.0 | 15.35× faster |
| any | 1,024 elements | 3,791.5 | 244.5 | 15.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,265.0 | 3,840.0 | 15.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,460.0 | 3,835.0 | 15.77× faster |
| Output reuse: mean | 8 × 3, float64 | 4,740.0 | 300.0 | 15.80× faster |
| 2D vector squared distance | pre-existing rows | 1,367.3 | 85.8 | 15.94× faster |
| determinant | 3 × 3 | 2,856.3 | 178.7 | 15.98× faster |
| linalg.det | 3 × 3 | 2,899.0 | 179.5 | 16.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,420.0 | 210.0 | 16.29× faster |
| 3D vector squared distance | pre-existing rows | 1,439.6 | 87.8 | 16.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 800.0 | 16.75× faster |
| roll | 3 elements | 6,213.0 | 367.0 | 16.93× faster |
| random.randint | 3 elements | 5,041.0 | 296.0 | 17.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,290.0 | 950.0 | 17.15× faster |
| Output reuse: var | 8 × 3, float64 | 11,870.0 | 690.0 | 17.20× faster |
| normalize | 3 elements | 2,194.4 | 126.6 | 17.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 800.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,350.0 | 800.0 | 17.94× faster |
| Output reuse: std | 8 × 3, float64 | 12,410.0 | 690.0 | 17.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: any | 512 × 3, float64 | 9,710.0 | 530.0 | 18.32× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,975.0 | 270.0 | 18.43× faster |
| nanmax | 3 elements, finite/NaN | 2,837.5 | 153.5 | 18.49× faster |
| nanmin | 3 elements, finite/NaN | 2,909.0 | 156.5 | 18.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 800.0 | 18.69× faster |
| unique: return counts | 8 elements | 10,100.0 | 540.0 | 18.70× faster |
| 2D vector normalization | pre-existing rows | 2,405.3 | 127.6 | 18.85× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,030.0 | 310.0 | 19.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,995.0 | 3,120.0 | 19.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,600.0 | 700.0 | 20.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,750.0 | 600.0 | 21.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,040.0 | 2,480.0 | 21.39× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,170.0 | 2,670.0 | 21.41× faster |
| 3D vector normalization | pre-existing rows | 2,772.0 | 128.3 | 21.61× faster |
| linspace | 3 elements | 5,653.9 | 261.0 | 21.66× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,100.0 | 600.0 | 21.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,280.0 | 870.0 | 22.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,915.0 | 485.0 | 22.51× faster |
| Arguments: unique equal nan | 8 elements | 9,930.0 | 440.0 | 22.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,025.0 | 480.0 | 22.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,250.0 | 600.0 | 23.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,950.0 | 500.0 | 23.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,350.0 | 600.0 | 23.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| Array protocol: contains | 3 int64 elements | 1,694.9 | 68.6 | 24.71× faster |
| Arguments: unique options | 8 elements | 19,130.0 | 770.0 | 24.84× faster |
| Arguments: var correction | 8 × 3, float64 | 10,965.0 | 440.0 | 24.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,630.0 | 460.0 | 25.28× faster |
| unique | 3 elements | 7,800.0 | 302.3 | 25.80× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 71,465.0 | 2,710.0 | 26.37× faster |
| Arguments: std correction | 8 × 3, float64 | 11,470.0 | 420.0 | 27.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,720.0 | 410.0 | 28.59× faster |
| std | 3 elements | 9,764.5 | 297.0 | 32.88× faster |
| isclose | 3 elements | 15,388.5 | 416.0 | 36.99× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,060.0 | 970.0 | 44.39× faster |
| unique: axis=0, return index | 8 × 2 | 33,630.0 | 640.0 | 52.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,685.0 | 910.0 | 55.70× faster |
| unique: axis=0, return counts | 8 × 2 | 40,095.0 | 660.0 | 60.75× faster |
| allclose | 3 elements | 17,004.0 | 260.5 | 65.27× faster |
| 3D vector cross product | pre-existing rows | 17,769.0 | 147.6 | 120.39× faster |
| cross | 3 elements | 17,328.0 | 139.5 | 124.22× faster |
| Array protocol: repr | 3 int64 elements | 21,334.0 | 108.5 | 196.63× faster |
| coplanar | 4 points | 22,630.0 | 71.5 | 316.50× faster |
| coplanar | 1,024 points | 1,428,304.0 | 2,190.0 | 652.19× faster |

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
