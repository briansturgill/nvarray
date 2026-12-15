# nvarray full benchmark (amd64, windows)

**2026-12-15 12:27 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1952/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.62× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 1,450.0 | 1.61× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,370.0 | 1,700.0 | 1.24× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,588.5 | 24,892.5 | 1.21× slower |
| greater equal **NumPy wins** | 1,024 elements | 710.3 | 846.9 | 1.19× slower |
| less **NumPy wins** | 1,024 elements | 696.4 | 780.1 | 1.12× slower |
| greater **NumPy wins** | 1,024 elements | 711.2 | 790.5 | 1.11× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,140.0 | 11,225.0 | 1.11× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 27,490.0 | 30,320.0 | 1.10× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,255.0 | 9,100.0 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,590.0 | 19,315.0 | 1.10× slower |
| not equal **NumPy wins** | 1,024 elements | 687.7 | 754.6 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 1,016.1 | 1,111.1 | 1.09× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,400.0 | 18,900.0 | 1.09× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 4,000.0 | 1.08× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,650.0 | 3,900.0 | 1.07× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,755.0 | 23,210.0 | 1.07× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,700.0 | 1.06× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 9,400.0 | 1.06× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,397.0 | 7,799.5 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 1,013.0 | 1,064.4 | 1.05× slower |
| equal **NumPy wins** | 1,024 elements | 715.9 | 752.1 | 1.05× slower |
| less equal **NumPy wins** | 1,024 elements | 715.4 | 750.8 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,825.0 | 21,850.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 97.0 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,450.0 | 19,200.0 | 1.04× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,480.0 | 9,860.0 | 1.04× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,100.0 | 15,700.0 | 1.04× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 9,400.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 96.0 | 1.03× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,600.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,460.0 | 8,700.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 3,700.0 | 1.03× slower |
| log **NumPy wins** | 1,024 elements | 5,902.0 | 6,048.5 | 1.02× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,010.0 | 76,730.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.0 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 750.0 | 765.0 | 1.02× slower |
| arctan **NumPy wins** | 1,024 elements | 6,262.0 | 6,383.5 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,735.0 | 8,850.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 94.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 17,634.0 | 17,786.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 17,545.0 | 17,694.5 | 1.01× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,360.0 | 10,425.0 | 1.01× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 74,200.0 | 74,500.0 | 1.00× slower |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 17,000.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| log10 | 1,024 elements | 6,276.0 | 6,267.5 | 1.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 4,350.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 52.0 | 51.4 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.6 | 51.8 | 1.02× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 4,400.0 | 1.02× faster |
| arcsin | 1,024 elements | 6,951.0 | 6,779.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,637.5 | 87,375.5 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 3,700.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 3,500.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 13,500.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 15,900.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,200.0 | 8,850.0 | 1.04× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 900.0 | 1.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,424.5 | 23,946.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 101.4 | 95.5 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 885.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,350.0 | 8,800.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 17,000.0 | 1.06× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 890.0 | 1.07× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 890.0 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,300.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 260.1 | 243.3 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 11,100.0 | 1.07× faster |
| log1p | 1,024 elements | 7,921.0 | 7,385.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,700.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 13,700.0 | 1.09× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,555.0 | 73,120.0 | 1.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,740.0 | 73,100.0 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,576.0 | 70,111.5 | 1.09× faster |
| divmod | 1,024 elements | 14,278.0 | 12,962.0 | 1.10× faster |
| hypot | 1,024 elements | 5,457.1 | 4,949.7 | 1.10× faster |
| integer equal | 1,024 elements, int64 | 748.6 | 676.4 | 1.11× faster |
| interp | 1,024 elements | 7,730.5 | 6,966.0 | 1.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,670.0 | 22,230.0 | 1.11× faster |
| integer divmod | 1,024 elements, int64 | 9,242.7 | 8,318.8 | 1.11× faster |
| Array method: tolist | 3 elements | 135.4 | 121.6 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 770.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,988.0 | 63,423.5 | 1.12× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,160.0 | 2,820.0 | 1.12× faster |
| logical not | 1,024 elements | 1,201.4 | 1,072.1 | 1.12× faster |
| exp | 1,024 elements | 5,501.5 | 4,894.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: floor | 512 × 3, float64 | 840.0 | 740.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 16,350.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 3,600.0 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,730.0 | 6,770.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| integer not equal | 1,024 elements, int64 | 781.7 | 679.1 | 1.15× faster |
| operator.divmod | 1,024 elements | 9,174.1 | 7,965.5 | 1.15× faster |
| arctan2 | 1,024 elements | 13,629.0 | 11,813.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,687.4 | 2,312.2 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 1,105.0 | 950.0 | 1.16× faster |
| fmax | 1,024 elements | 861.5 | 740.0 | 1.16× faster |
| Output reuse: isnan | 512 × 3, float64 | 700.0 | 600.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,050.0 | 47,052.5 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,500.0 | 1.17× faster |
| integer less equal | 1,024 elements, int64 | 795.3 | 678.5 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 180.0 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 1,525.0 | 1,300.0 | 1.17× faster |
| integer greater | 1,024 elements, int64 | 760.9 | 647.3 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 870.0 | 740.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 16,994.0 | 14,406.0 | 1.18× faster |
| integer less | 1,024 elements, int64 | 796.6 | 674.8 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 945.0 | 800.0 | 1.18× faster |
| vecdot | 1,024 elements | 971.5 | 821.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 344.8 | 290.7 | 1.19× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 800.0 | 1.19× faster |
| left shift | 1,024 elements | 1,593.9 | 1,339.5 | 1.19× faster |
| floor divide | 1,024 elements | 14,680.0 | 12,311.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 3,600.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,600.0 | 1.19× faster |
| logical and | 1,024 elements | 1,522.0 | 1,261.4 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,595.0 | 11,260.0 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 4,800.0 | 1.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 4,800.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 240.5 | 199.0 | 1.21× faster |
| integer greater equal | 1,024 elements, int64 | 785.2 | 647.2 | 1.21× faster |
| right shift | 1,024 elements | 1,919.5 | 1,579.5 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,820.0 | 11,230.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 5,850.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 17,800.0 | 1.24× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 550.0 | 1.24× faster |
| copysign | 1,024 elements | 2,804.0 | 2,266.5 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,650.0 | 1,330.0 | 1.24× faster |
| Array method: transpose | 3 elements | 239.0 | 192.5 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,925.0 | 2,355.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,500.0 | 1.24× faster |
| Output reuse: exp | 512 × 3, float64 | 8,170.0 | 6,540.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,500.0 | 17,200.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,200.0 | 1.25× faster |
| arccos | 1,024 elements | 6,520.4 | 5,190.4 | 1.26× faster |
| expm1 | 1,024 elements | 6,507.5 | 5,163.5 | 1.26× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,360.0 | 7,420.0 | 1.26× faster |
| maximum | 1,024 elements | 832.3 | 658.1 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 17,000.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,900.0 | 17,300.0 | 1.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 7,100.0 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 169.5 | 133.5 | 1.27× faster |
| operator.left shift | 1,024 elements | 1,690.8 | 1,331.6 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,400.0 | 16,800.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,800.0 | 6,900.0 | 1.28× faster |
| integer operator.less | 1,024 elements, int64 | 822.2 | 642.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,350.0 | 7,300.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,900.0 | 1.28× faster |
| isfinite | 1,024 elements | 1,030.0 | 802.0 | 1.28× faster |
| operator.right shift | 1,024 elements | 2,096.6 | 1,630.3 | 1.29× faster |
| integer operator.equal | 1,024 elements, int64 | 826.1 | 642.2 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 825.7 | 641.6 | 1.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,725.0 | 3,670.0 | 1.29× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,750.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,500.0 | 17,400.0 | 1.29× faster |
| bincount | 1,024 elements | 1,510.0 | 1,166.5 | 1.29× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,120.0 | 3,180.0 | 1.30× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 1,720.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 3,000.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,550.0 | 17,300.0 | 1.30× faster |
| integer operator.greater | 1,024 elements, int64 | 852.4 | 651.9 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,500.0 | 7,250.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,500.0 | 16,400.0 | 1.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,555.0 | 5,000.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,145.0 | 4,680.0 | 1.31× faster |
| integer operator.greater equal | 1,024 elements, int64 | 848.6 | 643.3 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,800.0 | 7,400.0 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 4,300.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 7,300.0 | 1.33× faster |
| fmin | 1,024 elements | 864.0 | 649.5 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,200.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,400.0 | 1.33× faster |
| trunc | 1,024 elements | 780.5 | 583.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 7,300.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,200.0 | 1.34× faster |
| random.uniform | 1,024 elements | 9,524.0 | 7,071.5 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 6,600.0 | 1.35× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,680.0 | 1,980.0 | 1.35× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 7,600.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 3,450.0 | 1.36× faster |
| sinh | 1,024 elements | 8,876.0 | 6,501.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,100.0 | 1.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,500.0 | 17,200.0 | 1.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,000.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| Output reuse: invert | 512 × 3, int64 | 1,250.0 | 910.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,800.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,500.0 | 1,090.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 884.1 | 641.9 | 1.38× faster |
| minimum | 1,024 elements | 809.7 | 586.9 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,450.0 | 2,500.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,400.0 | 7,500.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,285.4 | 2,369.2 | 1.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,615.0 | 18,395.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 380.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.0 | 1,010.0 | 1.40× faster |
| Output reuse: sin | 512 × 3, float64 | 5,180.0 | 3,710.0 | 1.40× faster |
| fmin.different | 1,024 elements | 837.0 | 598.5 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,000.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.0 | 12,750.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,560.0 | 4,670.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,770.0 | 9,080.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 4,400.0 | 1.41× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,260.0 | 890.0 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,400.0 | 1.42× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 600.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 215.6 | 152.1 | 1.42× faster |
| float64 | scalar 3 | 129.0 | 91.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,450.0 | 12,300.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,050.0 | 12,700.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 4,500.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 4,500.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| Output reuse: tan | 512 × 3, float64 | 6,550.0 | 4,600.0 | 1.42× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,950.0 | 2,070.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 1,400.0 | 1.43× faster |
| float64 | scalar 1,024 | 129.5 | 90.5 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,350.0 | 13,500.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,180.0 | 820.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,490.0 | 4,495.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 8,950.0 | 6,160.0 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,090.0 | 4,190.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 4,400.0 | 1.45× faster |
| count nonzero | 1,024 elements | 1,017.5 | 699.5 | 1.45× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 17,200.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 13,700.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,200.0 | 11,700.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,300.0 | 13,100.0 | 1.47× faster |
| fromiter | 1,024 elements | 18,131.5 | 12,304.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,400.0 | 13,150.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| iterable | 3 elements | 133.0 | 89.5 | 1.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,250.0 | 18,990.0 | 1.49× faster |
| iterable | 1,024 elements | 134.0 | 90.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| power | 3 elements | 469.7 | 309.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,900.0 | 1.52× faster |
| round.decimals | 1,024 elements | 3,921.5 | 2,579.5 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,200.0 | 1.52× faster |
| pow | 3 elements | 473.7 | 310.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 840.0 | 1.54× faster |
| sqrt | 1,024 elements | 1,151.4 | 749.5 | 1.54× faster |
| around.decimals | 1,024 elements | 3,949.5 | 2,564.0 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| operator.floordiv | 1,024 elements | 7,925.0 | 5,140.5 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 797.6 | 517.2 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| random.seed | seed value | 1,434.0 | 929.0 | 1.54× faster |
| bitwise and | 1,024 elements | 1,037.1 | 671.8 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,200.0 | 1.55× faster |
| integer floor divide | 1,024 elements, int64 | 8,223.1 | 5,318.0 | 1.55× faster |
| log2 | 1,024 elements | 9,209.0 | 5,950.5 | 1.55× faster |
| atleast 1d | 1,024 elements | 300.5 | 194.0 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 4,000.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,050.0 | 3,900.0 | 1.55× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,510.0 | 970.0 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 475.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| sqrt out | 512 elements | 800.0 | 510.0 | 1.57× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,240.0 | 790.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,500.0 | 1.57× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 1,050.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 4,700.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| random.randint | 1,024 elements | 11,994.5 | 7,583.5 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,400.0 | 1.58× faster |
| Array method: reshape | 3 elements | 215.8 | 136.1 | 1.59× faster |
| atleast 1d | 3 elements | 301.5 | 190.0 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,600.0 | 15,500.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 3,700.0 | 1.59× faster |
| integer negative | 1,024 elements, int64 | 757.8 | 475.0 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,550.0 | 16,000.0 | 1.60× faster |
| Array method: prod | 1,024 elements | 1,789.0 | 1,119.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| integer minimum | 1,024 elements, int64 | 811.0 | 506.2 | 1.60× faster |
| logical xor | 1,024 elements | 2,084.7 | 1,301.1 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,800.0 | 16,100.0 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 425.0 | 265.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,000.0 | 13,700.0 | 1.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,650.0 | 15,350.0 | 1.61× faster |
| integer operator.negative | 1,024 elements, int64 | 736.9 | 458.8 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,510.0 | 940.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,510.0 | 940.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,550.0 | 15,900.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,300.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,050.0 | 15,500.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,050.0 | 15,500.0 | 1.62× faster |
| floor | 1,024 elements | 711.2 | 439.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,400.0 | 13,800.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,050.0 | 15,400.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 150.3 | 92.3 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| Array method: ravel | 3 elements | 150.2 | 91.9 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,975.0 | 8,520.0 | 1.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,685.0 | 2,850.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,800.0 | 11,400.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 11,550.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,600.0 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| multiply | 3 elements | 419.0 | 252.9 | 1.66× faster |
| bitwise xor | 1,024 elements | 1,114.1 | 671.2 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,750.0 | 13,100.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,750.0 | 13,100.0 | 1.66× faster |
| add | 3 elements | 422.2 | 253.6 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| ceil | 1,024 elements | 726.4 | 435.4 | 1.67× faster |
| subtract | 3 elements | 420.0 | 251.1 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 3,400.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,300.0 | 13,300.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 740.0 | 440.0 | 1.68× faster |
| rint | 1,024 elements | 764.0 | 454.0 | 1.68× faster |
| arange | 1,024 elements | 821.9 | 487.2 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| mod | 3 elements | 463.1 | 273.6 | 1.69× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,080.0 | 2,410.0 | 1.69× faster |
| flip | 1,024 elements | 483.0 | 285.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,035.2 | 2,378.1 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,565.0 | 15,030.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,860.0 | 1,680.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 10,800.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,670.0 | 980.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,500.0 | 13,200.0 | 1.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,470.0 | 14,910.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 2,400.0 | 1.71× faster |
| flip | 3 elements | 485.5 | 284.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,900.0 | 12,800.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,650.0 | 10,900.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 262.5 | 153.0 | 1.72× faster |
| linalg.norm | 1,024 elements | 1,507.5 | 878.3 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 10,950.0 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 4,300.0 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| remainder | 3 elements | 472.5 | 273.7 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,955.0 | 6,915.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.0 | 2,800.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,850.0 | 2,800.0 | 1.73× faster |
| diagonal | 32 × 32 | 683.5 | 394.5 | 1.73× faster |
| multiply | 1,024 elements | 807.1 | 465.5 | 1.73× faster |
| logical or | 1,024 elements | 1,524.8 | 879.3 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,900.0 | 12,600.0 | 1.74× faster |
| add | 1,024 elements | 815.4 | 468.8 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,122.4 | 643.2 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,170.0 | 670.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,700.0 | 4,400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| frombuffer | 1,024 elements | 273.0 | 156.0 | 1.75× faster |
| nvarray | 3 elements | 193.4 | 110.5 | 1.75× faster |
| bitwise or | 1,024 elements | 1,151.2 | 657.2 | 1.75× faster |
| var | 1,024 elements | 11,048.5 | 6,299.5 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 570.0 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,126.3 | 641.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,300.0 | 1.76× faster |
| subtract | 1,024 elements | 814.8 | 463.5 | 1.76× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,760.0 | 1,000.0 | 1.76× faster |
| negative | 1,024 elements | 678.7 | 385.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 1,150.0 | 650.0 | 1.77× faster |
| frombuffer | 3 elements | 276.0 | 156.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,800.0 | 6,100.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,100.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 260.0 | 146.5 | 1.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,455.0 | 14,885.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 3,600.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 410.0 | 230.0 | 1.78× faster |
| sign | 1,024 elements | 1,597.3 | 893.5 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| unique | 1,024 elements | 13,410.0 | 7,484.3 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 265.0 | 1.79× faster |
| square | 3 elements | 432.0 | 241.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 590.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,076.2 | 597.9 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,650.0 | 1.81× faster |
| operator.xor | 1,024 elements | 1,166.2 | 643.8 | 1.81× faster |
| copysign | 3 elements | 433.0 | 238.5 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 800.0 | 440.0 | 1.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,550.0 | 13,500.0 | 1.82× faster |
| cos | 1,024 elements | 4,236.2 | 2,326.6 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 450.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 11,100.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,950.0 | 1.83× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| sin | 1,024 elements | 4,159.0 | 2,266.8 | 1.83× faster |
| fmin | 3 elements | 457.5 | 249.0 | 1.84× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,000.0 | 2,720.0 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| zeros | 3 elements | 187.9 | 101.9 | 1.84× faster |
| ndim | 3 elements | 215.0 | 116.5 | 1.85× faster |
| fabs | 3 elements | 423.0 | 229.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,068.5 | 3,826.3 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| empty | 3 elements | 192.4 | 103.8 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 420.0 | 1.86× faster |
| abs | 1,024 elements | 723.6 | 389.4 | 1.86× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,113.2 | 598.7 | 1.86× faster |
| interp.periodic | 1,024 elements | 48,750.0 | 26,194.5 | 1.86× faster |
| ndim | 1,024 elements | 215.0 | 115.5 | 1.86× faster |
| concatenate | 3 elements | 747.5 | 401.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,800.0 | 5,800.0 | 1.86× faster |
| var | 3 elements | 9,292.5 | 4,987.5 | 1.86× faster |
| true divide | 3 elements | 405.6 | 217.6 | 1.86× faster |
| zeros | 1,024 elements | 328.8 | 175.8 | 1.87× faster |
| isinf | 1,024 elements | 1,069.0 | 571.5 | 1.87× faster |
| integer remainder | 1,024 elements, int64 | 8,194.7 | 4,372.8 | 1.87× faster |
| absolute | 1,024 elements | 712.9 | 380.3 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,400.0 | 1.88× faster |
| floor divide | 3 elements | 467.6 | 249.2 | 1.88× faster |
| integer mod | 1,024 elements, int64 | 8,188.2 | 4,358.3 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,600.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.0 | 990.0 | 1.89× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,720.0 | 910.0 | 1.89× faster |
| Array method: max | 1,024 elements | 889.9 | 470.6 | 1.89× faster |
| empty like | 3 elements | 332.0 | 175.5 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,850.0 | 1.89× faster |
| Array protocol: unpickle | 3 int64 elements | 3,674.3 | 1,939.9 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,850.0 | 5,200.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| size | 1,024 elements | 253.0 | 133.5 | 1.90× faster |
| size | 3 elements | 253.5 | 133.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| fmax | 3 elements | 461.5 | 242.5 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,750.0 | 14,050.0 | 1.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 2,100.0 | 1.90× faster |
| diagonal | 1 × 3 | 737.5 | 387.0 | 1.91× faster |
| fromiter | 3 elements | 656.0 | 344.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 2,811.1 | 1,471.1 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,020.0 | 1,580.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,450.0 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,968.2 | 4,153.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,700.0 | 1.92× faster |
| divide | 3 elements | 417.5 | 217.4 | 1.92× faster |
| Output reuse: stack | 512 × 3, float64 | 7,640.0 | 3,970.0 | 1.92× faster |
| expm1 | 3 elements | 415.0 | 215.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| isscalar | 3 elements | 635.0 | 329.5 | 1.93× faster |
| squeeze | 1 × 3 | 469.5 | 243.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| normalize | 1,024 elements | 3,231.7 | 1,670.2 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,300.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 485.0 | 250.0 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| atleast 2d | 3 elements | 556.0 | 285.5 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,035.0 | 6,690.0 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 3D vector addition | pre-existing rows | 473.7 | 242.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,250.0 | 1.96× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,225.0 | 14,375.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,200.0 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 484.8 | 246.2 | 1.97× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,320.0 | 670.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 360.0 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,440.0 | 730.0 | 1.97× faster |
| trunc | 3 elements | 445.5 | 224.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 477.9 | 240.4 | 1.99× faster |
| isscalar | 1,024 elements | 632.5 | 318.0 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,800.3 | 1,406.9 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,410.0 | 1,210.0 | 1.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,730.0 | 2,870.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 240.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| atleast 2d | 1,024 elements | 553.0 | 276.0 | 2.00× faster |
| arcsin | 3 elements | 412.0 | 205.0 | 2.01× faster |
| integer divide | 1,024 elements, int64 | 2,807.8 | 1,396.3 | 2.01× faster |
| sinh | 3 elements | 418.5 | 208.0 | 2.01× faster |
| nvarray | 1,024 elements | 336.5 | 167.0 | 2.01× faster |
| remainder | 1,024 elements | 14,600.0 | 7,243.7 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 3,200.0 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 473.7 | 234.9 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,850.0 | 2,900.0 | 2.02× faster |
| arctan | 3 elements | 405.5 | 201.0 | 2.02× faster |
| mod | 1,024 elements | 14,609.0 | 7,241.0 | 2.02× faster |
| array | 3 elements | 385.7 | 191.1 | 2.02× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,070.0 | 530.0 | 2.02× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,690.0 | 11,730.0 | 2.02× faster |
| 2D vector addition | pre-existing rows | 476.7 | 235.3 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| Arguments: bincount weights | 8 elements | 570.0 | 280.0 | 2.04× faster |
| Array method: min | 1,024 elements | 910.7 | 447.2 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,000.0 | 7,850.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| log10 | 3 elements | 424.0 | 208.0 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,410.0 | 690.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| square | 1,024 elements | 795.0 | 386.5 | 2.06× faster |
| log | 3 elements | 432.0 | 210.0 | 2.06× faster |
| array equal | 1,024 elements | 1,966.5 | 955.5 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,100.0 | 2.06× faster |
| empty | 1,024 elements | 238.8 | 115.6 | 2.07× faster |
| log1p | 3 elements | 429.0 | 207.5 | 2.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,900.0 | 2.07× faster |
| log2 | 3 elements | 428.5 | 207.0 | 2.07× faster |
| Output reuse: add | 512 × 3, float64 | 1,120.0 | 540.0 | 2.07× faster |
| rint | 3 elements | 400.5 | 193.0 | 2.08× faster |
| fmin.different | 3 elements | 419.5 | 202.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,505.0 | 2,165.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,540.0 | 740.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 494.3 | 237.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 3,450.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 530.0 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,050.0 | 2.10× faster |
| degrees | 3 elements | 377.5 | 179.9 | 2.10× faster |
| integer power | 3 elements, int64 | 425.3 | 202.6 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| exp | 3 elements | 421.5 | 200.5 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,300.0 | 8,700.0 | 2.10× faster |
| logical xor | 3 elements | 420.3 | 199.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,350.0 | 8,700.0 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,595.0 | 2,650.0 | 2.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,790.0 | 1,795.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,750.0 | 2.11× faster |
| sin out | 512 elements | 2,960.0 | 1,400.0 | 2.11× faster |
| prod | 1,024 elements | 2,518.0 | 1,190.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,600.0 | 5,000.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 425.4 | 200.6 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,250.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,400.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 710.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,510.0 | 710.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,600.0 | 8,250.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| logical or | 3 elements | 429.5 | 199.9 | 2.15× faster |
| signbit | 3 elements | 432.0 | 201.0 | 2.15× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,290.0 | 600.0 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,530.0 | 710.0 | 2.15× faster |
| bincount | 3 elements | 436.5 | 202.5 | 2.16× faster |
| rad2deg | 3 elements | 381.0 | 176.7 | 2.16× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 5,953.7 | 2,754.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| isnan | 1,024 elements | 1,020.0 | 470.5 | 2.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,560.0 | 1,180.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,800.0 | 8,200.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,850.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| in-place mod | 1,024 elements | 9,800.0 | 4,500.0 | 2.18× faster |
| Array method: flatten | 3 elements | 278.7 | 127.9 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,850.0 | 11,850.0 | 2.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 1,164.6 | 531.8 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 449.6 | 205.1 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| deg2rad | 3 elements | 384.5 | 174.9 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: negative | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| bitwise not | 1,024 elements | 1,024.2 | 464.9 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,900.0 | 11,750.0 | 2.20× faster |
| Array method: copy | 3 elements | 278.2 | 126.1 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 11,700.0 | 2.21× faster |
| bitwise invert | 1,024 elements | 1,029.2 | 464.8 | 2.21× faster |
| radians | 3 elements | 386.4 | 174.5 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 447.0 | 201.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,600.0 | 2.22× faster |
| transpose | 1 × 3 | 419.5 | 189.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 11,700.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| invert | 1,024 elements | 1,032.9 | 464.6 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,700.0 | 11,100.0 | 2.23× faster |
| arcsinh | 3 elements | 442.5 | 198.5 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 340.0 | 2.24× faster |
| 3D vector component-wise division | pre-existing rows | 459.8 | 205.6 | 2.24× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.0 | 330.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,710.0 | 760.0 | 2.25× faster |
| cumprod | 1,024 elements | 5,602.2 | 2,487.7 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,300.0 | 11,200.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: positive | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 190.0 | 2.26× faster |
| empty like | 1,024 elements | 380.5 | 168.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 6,800.0 | 2.28× faster |
| integer greater equal | 3 elements, int64 | 415.4 | 182.1 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,600.0 | 11,200.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,154.5 | 504.9 | 2.29× faster |
| integer equal | 3 elements, int64 | 428.3 | 187.3 | 2.29× faster |
| matmul | 1,024 elements | 1,125.1 | 491.9 | 2.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,720.0 | 750.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| signbit | 1,024 elements | 1,008.5 | 439.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 431.2 | 186.9 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| array split | 1,024 elements | 6,865.5 | 2,973.0 | 2.31× faster |
| array equiv | 1,024 elements | 2,608.5 | 1,129.5 | 2.31× faster |
| isinf | 3 elements | 444.0 | 192.0 | 2.31× faster |
| dot | 1,024 elements | 858.3 | 370.8 | 2.31× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 950.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 443.4 | 191.2 | 2.32× faster |
| integer less | 3 elements, int64 | 435.7 | 187.8 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 11,200.0 | 2.32× faster |
| integer remainder | 3 elements, int64 | 445.5 | 191.5 | 2.33× faster |
| where(condition): 2d | 512 × 2 | 6,400.0 | 2,750.0 | 2.33× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,240.0 | 532.5 | 2.33× faster |
| tan | 1,024 elements | 6,536.7 | 2,805.6 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 3,300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,960.0 | 840.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 630.0 | 2.33× faster |
| isfinite | 3 elements | 437.5 | 187.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 1,102.6 | 469.9 | 2.35× faster |
| less equal | 3 elements | 435.2 | 185.4 | 2.35× faster |
| greater | 3 elements | 433.2 | 184.4 | 2.35× faster |
| isnan | 3 elements | 440.0 | 187.0 | 2.35× faster |
| argmax | 1,024 elements | 1,307.0 | 554.0 | 2.36× faster |
| column stack | 1,024 elements | 3,483.0 | 1,475.5 | 2.36× faster |
| bitwise xor | 3 elements | 419.7 | 177.7 | 2.36× faster |
| arctan2 | 3 elements | 451.8 | 191.2 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| integer subtract | 3 elements, int64 | 422.7 | 178.7 | 2.37× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| not equal | 3 elements | 441.2 | 186.2 | 2.37× faster |
| bitwise and | 3 elements | 416.3 | 175.6 | 2.37× faster |
| integer greater | 3 elements, int64 | 412.1 | 173.4 | 2.38× faster |
| integer add | 3 elements, int64 | 418.7 | 176.0 | 2.38× faster |
| right shift | 3 elements | 419.8 | 176.4 | 2.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 6,800.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 447.5 | 187.5 | 2.39× faster |
| greater equal | 3 elements | 443.2 | 185.6 | 2.39× faster |
| equal | 3 elements | 434.9 | 182.1 | 2.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| ceil | 3 elements | 391.3 | 163.7 | 2.39× faster |
| Output reuse: amin | 512 × 3, float64 | 15,645.0 | 6,525.0 | 2.40× faster |
| hypot | 3 elements | 425.2 | 177.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D vector component-wise division | pre-existing rows | 471.4 | 196.4 | 2.40× faster |
| around.decimals | 3 elements | 2,515.5 | 1,048.0 | 2.40× faster |
| floor | 3 elements | 391.2 | 162.8 | 2.40× faster |
| less | 3 elements | 442.2 | 184.0 | 2.40× faster |
| sin | 3 elements | 394.1 | 163.8 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Array method: astype | 3 elements | 372.4 | 154.3 | 2.41× faster |
| operator.matmul | 1,024 elements | 1,003.5 | 415.5 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 32,815.0 | 13,575.0 | 2.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,182.1 | 901.6 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| integer multiply | 3 elements, int64 | 433.1 | 178.8 | 2.42× faster |
| copy | 3 elements | 518.5 | 214.0 | 2.42× faster |
| left shift | 3 elements | 428.4 | 176.7 | 2.42× faster |
| Output reuse: concatenate | 8 × 3, float64 | 970.0 | 400.0 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,188.3 | 901.9 | 2.43× faster |
| split | 1,024 elements | 7,711.0 | 3,175.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 850.0 | 350.0 | 2.43× faster |
| bitwise or | 3 elements | 427.1 | 175.7 | 2.43× faster |
| tan | 3 elements | 388.5 | 159.4 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| maximum | 3 elements | 435.6 | 178.6 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| minimum | 3 elements | 435.7 | 178.2 | 2.45× faster |
| arange | 3 elements | 448.9 | 183.5 | 2.45× faster |
| logical and | 3 elements | 425.9 | 173.8 | 2.45× faster |
| Array method: astype | 1,024 elements | 1,088.3 | 442.8 | 2.46× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,850.0 | 1,560.0 | 2.47× faster |
| array split | 3 elements | 5,859.5 | 2,372.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 3,170.0 | 1,275.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| inner | 1,024 elements | 1,028.5 | 411.0 | 2.50× faster |
| cos | 3 elements | 389.6 | 155.3 | 2.51× faster |
| Output reuse: amax | 512 × 3, float64 | 16,020.0 | 6,385.0 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,150.0 | 2,050.0 | 2.51× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,750.0 | 2.51× faster |
| squared length | 1,024 elements | 907.6 | 358.7 | 2.53× faster |
| concatenate | 1,024 elements | 1,490.5 | 587.0 | 2.54× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,200.0 | 2.55× faster |
| round.decimals | 3 elements | 2,656.5 | 1,042.5 | 2.55× faster |
| squeeze | 1 × 16 × 64 | 412.0 | 161.5 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,710.0 | 1,450.0 | 2.56× faster |
| transpose | 16 × 64 | 432.5 | 169.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,100.0 | 1,210.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| arccos | 3 elements | 397.3 | 154.9 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 4,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| squared distance | 1,024 elements | 1,908.1 | 740.8 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,900.0 | 2.58× faster |
| Arguments: searchsorted right | 512 elements | 1,110.0 | 430.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| integer divmod | 3 elements, int64 | 1,114.7 | 431.2 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| operator.divmod | 3 elements | 1,147.2 | 442.7 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| integer operator.power | 1,024 elements, int64 | 2,243.9 | 863.6 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| result type | 1,024 elements | 221.2 | 84.8 | 2.61× faster |
| result type | 3 elements | 221.7 | 84.8 | 2.61× faster |
| nanmin | 1,024 elements, finite/NaN | 3,192.5 | 1,220.0 | 2.62× faster |
| Arguments: interp period | 512 elements | 20,635.0 | 7,880.0 | 2.62× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 2,700.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: flatten | 1,024 elements | 520.3 | 196.9 | 2.64× faster |
| split | 3 elements | 6,570.0 | 2,483.0 | 2.65× faster |
| shape | 1,024 elements | 239.5 | 90.5 | 2.65× faster |
| operator.floordiv | 3 elements | 505.3 | 190.1 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| integer add | 1,024 elements, int64 | 988.3 | 369.1 | 2.68× faster |
| Array method: copy | 1,024 elements | 524.5 | 195.7 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| shape | 3 elements | 239.0 | 89.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 295.0 | 2.71× faster |
| count nonzero | 3 elements | 297.5 | 109.5 | 2.72× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| bitwise invert | 3 elements | 383.5 | 140.3 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| integer operator.remainder | 3 elements, int64 | 470.9 | 172.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,700.0 | 3,900.0 | 2.74× faster |
| bitwise not | 3 elements | 383.9 | 139.9 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 453.0 | 165.0 | 2.75× faster |
| invert | 3 elements | 383.7 | 139.6 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.greater | 3 elements, int64 | 464.9 | 168.5 | 2.76× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,200.0 | 2,600.0 | 2.77× faster |
| reshape | 3 elements | 764.5 | 276.0 | 2.77× faster |
| unravel index | 3 elements | 910.0 | 328.5 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 455.0 | 164.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| integer abs | 3 elements, int64 | 389.2 | 140.1 | 2.78× faster |
| integer positive | 3 elements, int64 | 383.2 | 137.6 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 1,030.0 | 2.80× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: multiply | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| positive | 3 elements | 394.8 | 140.7 | 2.81× faster |
| nonzero | 3 elements | 554.5 | 197.5 | 2.81× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,745.0 | 11,654.0 | 2.81× faster |
| interp.unordered | 1,024 elements | 37,587.5 | 13,327.0 | 2.82× faster |
| operator.right shift | 3 elements | 467.4 | 165.7 | 2.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,045.0 | 370.0 | 2.82× faster |
| sign | 3 elements | 395.3 | 139.8 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 462.6 | 163.6 | 2.83× faster |
| Array protocol: contains | 1,024 int64 elements | 2,225.1 | 785.9 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 468.9 | 165.4 | 2.83× faster |
| operator.left shift | 3 elements | 467.4 | 164.6 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,650.0 | 4,100.0 | 2.84× faster |
| logical not | 3 elements | 385.8 | 135.5 | 2.85× faster |
| Array protocol: iter | 1,024 int64 elements | 32,856.0 | 11,528.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 464.9 | 163.1 | 2.85× faster |
| integer negative | 3 elements, int64 | 393.7 | 138.0 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 463.1 | 162.0 | 2.86× faster |
| arcsinh | 1,024 elements | 18,870.5 | 6,567.5 | 2.87× faster |
| integer operator.add | 3 elements, int64 | 454.7 | 158.0 | 2.88× faster |
| operator.xor | 3 elements | 466.5 | 162.0 | 2.88× faster |
| integer maximum | 3 elements, int64 | 422.4 | 146.3 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,800.0 | 2.89× faster |
| integer minimum | 3 elements, int64 | 421.8 | 145.3 | 2.90× faster |
| Array method: all | 1,024 elements | 2,209.5 | 760.5 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: round | 8 × 3, float64 | 1,120.0 | 385.0 | 2.91× faster |
| linspace: dtype=float64 | 512 samples | 6,285.0 | 2,160.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 472.4 | 162.1 | 2.91× faster |
| integer operator.not equal | 3 elements, int64 | 476.2 | 163.3 | 2.92× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| reshape | 1,024 elements | 743.0 | 253.5 | 2.93× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,433.8 | 487.7 | 2.94× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,170.0 | 9,570.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 5,500.0 | 2.95× faster |
| indices | 32 × 32 | 3,823.0 | 1,296.5 | 2.95× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,300.0 | 780.0 | 2.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,530.0 | 1,195.0 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 483.4 | 163.5 | 2.96× faster |
| Output reuse: fmax | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 464.4 | 156.7 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,600.0 | 5,600.0 | 2.96× faster |
| integer absolute | 3 elements, int64 | 398.5 | 134.0 | 2.97× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,990.0 | 1,005.0 | 2.98× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,250.0 | 2,100.0 | 2.98× faster |
| integer operator.subtract | 3 elements, int64 | 464.6 | 156.1 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,100.0 | 2.98× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,500.0 | 5,150.0 | 3.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,090.0 | 4,675.0 | 3.01× faster |
| sqrt | 3 elements | 378.5 | 125.5 | 3.02× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,380.0 | 1,120.0 | 3.02× faster |
| flatnonzero | 1,024 elements | 4,677.0 | 1,549.5 | 3.02× faster |
| Arguments: index range | 512 × 3, float64 | 30,015.0 | 9,940.0 | 3.02× faster |
| nonzero | 1,024 elements | 4,222.0 | 1,395.0 | 3.03× faster |
| absolute | 3 elements | 397.7 | 131.3 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 320.0 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,850.0 | 3,900.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| abs | 3 elements | 400.6 | 131.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,250.0 | 4,000.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,500.0 | 3.07× faster |
| Output reuse: minimum | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,615.0 | 3,100.0 | 3.10× faster |
| 3D vector absolute value | pre-existing rows | 407.4 | 131.1 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,150.0 | 2,300.0 | 3.11× faster |
| 2D vector absolute value | pre-existing rows | 407.2 | 130.6 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 4,000.0 | 3.12× faster |
| negative | 3 elements | 407.6 | 129.4 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,550.0 | 4,300.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| integer subtract | 1,024 elements, int64 | 1,189.8 | 376.7 | 3.16× faster |
| sort | 3 elements, non-monotonic | 952.0 | 301.0 | 3.16× faster |
| frombuffer.offset | 3 elements | 544.0 | 172.0 | 3.16× faster |
| linspace: dtype=bool | 512 samples | 7,260.0 | 2,290.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 2,125.0 | 670.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,300.0 | 3.17× faster |
| where | 1,024 elements | 2,166.5 | 682.3 | 3.18× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| array equiv | 3 elements | 1,755.5 | 552.5 | 3.18× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| isneginf | 1,024 elements | 2,701.5 | 848.5 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,100.0 | 3,800.0 | 3.18× faster |
| array equal | 3 elements | 1,507.0 | 472.5 | 3.19× faster |
| linspace: endpoint=False | 512 samples | 5,065.0 | 1,585.0 | 3.20× faster |
| unique: return counts | 512 elements | 13,490.0 | 4,220.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| diag | 32 elements | 1,533.0 | 478.5 | 3.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,900.0 | 16,500.0 | 3.21× faster |
| take | 1,024 elements | 4,352.5 | 1,356.5 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,650.0 | 3.21× faster |
| bool | scalar 3 | 271.5 | 84.5 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,200.0 | 3.21× faster |
| Array method: prod | 3 elements | 699.0 | 217.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| bool | scalar 1,024 | 272.5 | 84.5 | 3.22× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,035.0 | 630.0 | 3.23× faster |
| integer operator.invert | 3 elements, int64 | 421.7 | 130.1 | 3.24× faster |
| fliplr | 1,024 elements | 420.0 | 129.5 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,600.0 | 800.0 | 3.25× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,350.0 | 16,400.0 | 3.25× faster |
| diag | 3 elements | 1,215.5 | 373.0 | 3.26× faster |
| argmin | 1,024 elements | 1,333.5 | 409.0 | 3.26× faster |
| 3D vector unary plus | pre-existing rows | 416.1 | 127.6 | 3.26× faster |
| linspace: retstep=True | 512 samples | 5,805.0 | 1,780.0 | 3.26× faster |
| linspace: dtype=int64 | 512 samples | 7,830.0 | 2,400.0 | 3.26× faster |
| eye | 32 × 32 | 1,608.5 | 493.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| moveaxis | 1 × 3 | 2,439.0 | 746.0 | 3.27× faster |
| fliplr | 3 elements | 418.5 | 128.0 | 3.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,600.0 | 3.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,970.0 | 2,120.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,800.0 | 3.29× faster |
| column stack | 3 elements | 2,211.5 | 672.0 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 3,700.0 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 558.5 | 168.5 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,100.0 | 3.32× faster |
| integer operator.positive | 3 elements, int64 | 414.0 | 124.8 | 3.32× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,020.0 | 910.0 | 3.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| integer operator.negative | 3 elements, int64 | 418.5 | 125.3 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,200.0 | 3,650.0 | 3.34× faster |
| broadcast arrays | 1,024 elements | 1,336.5 | 399.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,700.0 | 3.35× faster |
| vstack | 3 elements | 2,369.0 | 706.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,460.0 | 730.0 | 3.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| distance | 1,024 elements | 2,901.0 | 858.4 | 3.38× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,550.0 | 3,700.0 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,345.0 | 690.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| copy | 1,024 elements | 940.5 | 276.5 | 3.40× faster |
| integer operator.absolute | 3 elements, int64 | 416.5 | 121.9 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| random.rand | 3 elements | 685.5 | 200.0 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,235.0 | 360.0 | 3.43× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,520.0 | 1,900.0 | 3.43× faster |
| broadcast arrays | 3 elements | 1,348.0 | 392.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,700.0 | 3,400.0 | 3.44× faster |
| vstack | 1,024 elements | 3,290.0 | 955.0 | 3.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,895.0 | 550.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 4,000.0 | 3.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,595.0 | 750.0 | 3.46× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,203.0 | 347.4 | 3.46× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 205.0 | 3.46× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 7,100.0 | 3.46× faster |
| isclose | 1,024 elements | 18,820.5 | 5,419.5 | 3.47× faster |
| Output reuse: less | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,240.0 | 2,080.0 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 4,100.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,700.0 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,270.0 | 1,220.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,050.0 | 300.0 | 3.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,400.0 | 4,100.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,000.0 | 3,700.0 | 3.51× faster |
| Array method: max | 3 elements | 690.0 | 196.1 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| Arguments: index range | 8 × 3, float64 | 2,295.0 | 650.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,300.0 | 4,050.0 | 3.53× faster |
| moveaxis | 16 × 64 | 2,490.0 | 704.5 | 3.53× faster |
| diff | 3 elements | 2,034.5 | 575.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,700.0 | 3,300.0 | 3.55× faster |
| 2D vector unary plus | pre-existing rows | 451.4 | 127.2 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| Output reuse: sum | 512 × 3, float64 | 7,255.0 | 2,035.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| cumsum | 1,024 elements | 4,203.0 | 1,175.5 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,800.0 | 3,300.0 | 3.58× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,720.0 | 760.0 | 3.58× faster |
| integer operator.add | 1,024 elements, int64 | 1,188.7 | 331.9 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 940.4 | 262.1 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 510.0 | 3.59× faster |
| Array method: min | 3 elements | 695.8 | 193.3 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| unique: return index | 512 elements | 15,330.0 | 4,250.0 | 3.61× faster |
| Array method: sum | 1,024 elements | 953.8 | 263.8 | 3.62× faster |
| around | 1,024 elements | 1,644.5 | 454.5 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,765.0 | 3,520.0 | 3.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 7,100.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 934.2 | 255.9 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,600.0 | 1,260.0 | 3.65× faster |
| rollaxis | 16 × 64 | 720.0 | 197.0 | 3.65× faster |
| ptp | 1,024 elements | 2,975.0 | 812.5 | 3.66× faster |
| int64 | scalar 1,024 | 308.5 | 84.0 | 3.67× faster |
| intp | scalar 1,024 | 308.5 | 83.5 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,300.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,800.0 | 4,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,700.0 | 3,700.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,450.0 | 930.0 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,450.0 | 930.0 | 3.71× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 945.6 | 254.8 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| int64 | scalar 3 | 309.0 | 83.0 | 3.72× faster |
| isposinf | 1,024 elements | 3,267.5 | 877.0 | 3.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,900.0 | 1,850.0 | 3.73× faster |
| rollaxis | 1 × 3 | 744.5 | 199.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 608.0 | 162.4 | 3.74× faster |
| Output reuse: stack | 8 × 3, float64 | 2,660.0 | 710.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 377.0 | 100.5 | 3.75× faster |
| intp | scalar 3 | 312.0 | 83.0 | 3.76× faster |
| clip | 1,024 elements | 2,915.7 | 774.6 | 3.76× faster |
| eye | 2 × 2 | 1,416.5 | 375.0 | 3.78× faster |
| diff | 1,024 elements | 2,838.0 | 751.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 3,200.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| divmod | 3 elements | 1,165.2 | 307.5 | 3.79× faster |
| round | 1,024 elements | 1,553.3 | 409.6 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 991.7 | 261.2 | 3.80× faster |
| 2D vector negation | pre-existing rows | 439.6 | 115.7 | 3.80× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 989.9 | 260.4 | 3.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,410.0 | 1,160.0 | 3.80× faster |
| amax | 1,024 elements | 1,621.1 | 426.2 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,100.0 | 3,700.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D vector addition | indexed row, tuple as right operand | 988.0 | 258.4 | 3.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 994.1 | 259.2 | 3.84× faster |
| flatnonzero | 3 elements | 1,039.5 | 271.0 | 3.84× faster |
| allclose | 1,024 elements | 20,671.0 | 5,380.5 | 3.84× faster |
| stack | 1,024 elements | 3,166.9 | 823.7 | 3.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 650.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 986.7 | 256.5 | 3.85× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,675.0 | 435.0 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,029.9 | 267.1 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,030.1 | 267.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,700.0 | 3,550.0 | 3.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,570.0 | 1,180.0 | 3.87× faster |
| Arguments: take clip | 512 × 3, float64 | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| Output reuse: take | 512 × 3, float64 | 6,265.0 | 1,610.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,026.6 | 263.3 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,004.8 | 257.6 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,250.0 | 1,600.0 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,750.0 | 700.0 | 3.93× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,030.0 | 770.0 | 3.94× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 610.0 | 3.95× faster |
| Array method: any | 3 elements | 1,453.0 | 367.0 | 3.96× faster |
| identity | 2 × 2 | 1,640.5 | 414.0 | 3.96× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,400.0 | 3.96× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,540.0 | 890.0 | 3.98× faster |
| Arguments: searchsorted right | 8 elements | 1,115.0 | 280.0 | 3.98× faster |
| cross | 1,024 × 3 | 26,991.0 | 6,765.3 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 650.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,600.0 | 2,900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 335.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,053.2 | 262.4 | 4.01× faster |
| take | 3 elements | 1,012.0 | 251.0 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.4 | 257.2 | 4.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,046.5 | 258.8 | 4.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| searchsorted | 1,024 elements | 15,213.0 | 3,737.5 | 4.07× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.0 | 580.0 | 4.09× faster |
| positive | 1,024 elements | 850.2 | 207.5 | 4.10× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,355.0 | 1,550.0 | 4.10× faster |
| amin | 1,024 elements | 1,645.4 | 401.2 | 4.10× faster |
| ravel multi index | 3 elements | 1,079.5 | 263.0 | 4.10× faster |
| trace | 32 × 32 | 1,238.0 | 301.5 | 4.11× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,725.0 | 420.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 696.9 | 169.2 | 4.12× faster |
| identity | 32 × 32 | 2,211.0 | 536.5 | 4.12× faster |
| determinant | 32 × 32 | 10,650.0 | 2,583.5 | 4.12× faster |
| integer positive | 1,024 elements, int64 | 897.2 | 217.4 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,600.0 | 2,800.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,093.9 | 263.1 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,795.0 | 430.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,850.0 | 1,400.0 | 4.18× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,750.0 | 5,900.0 | 4.19× faster |
| meshgrid | two 32-element vectors | 12,936.5 | 3,083.0 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,800.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| ix  | 1,024 elements | 2,209.3 | 522.4 | 4.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,750.0 | 650.0 | 4.23× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 330.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| linalg.det | 32 × 32 | 10,936.0 | 2,571.5 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,780.0 | 2,060.0 | 4.26× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,080.0 | 1,660.0 | 4.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 877.7 | 205.7 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,390.0 | 325.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| broadcast to | 3 elements | 2,368.0 | 552.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| full | 3 elements | 843.5 | 195.5 | 4.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,700.0 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 757.4 | 175.1 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as left operand | 767.2 | 176.8 | 4.34× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,900.0 | 1,805.0 | 4.38× faster |
| ix  | 3 elements | 2,200.7 | 502.5 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,150.0 | 4,600.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,050.0 | 4,800.0 | 4.39× faster |
| full like | 3 elements | 1,140.5 | 259.5 | 4.39× faster |
| expand dims | 3 elements | 1,500.5 | 341.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 770.4 | 174.3 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,650.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 772.6 | 173.7 | 4.45× faster |
| trace | 1 × 3 | 1,208.5 | 271.5 | 4.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 4,600.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| degrees | 1,024 elements | 2,032.5 | 454.7 | 4.47× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 785.9 | 175.8 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 818.1 | 182.9 | 4.47× faster |
| expand dims | 1,024 elements | 1,523.0 | 340.0 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 777.2 | 173.5 | 4.48× faster |
| vecdot | 3 elements | 802.5 | 179.0 | 4.48× faster |
| rad2deg | 1,024 elements | 2,031.2 | 452.9 | 4.48× faster |
| 2D vector addition | existing row, tuple as left operand | 785.4 | 174.6 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,600.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| integer divide | 3 elements, int64 | 1,015.1 | 225.2 | 4.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,680.0 | 1,700.0 | 4.52× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,600.0 | 4.52× faster |
| 2D vector subtraction | existing row, tuple as right operand | 800.5 | 177.0 | 4.52× faster |
| 3D vector addition | existing row, tuple as left operand | 804.7 | 177.7 | 4.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| integer true divide | 3 elements, int64 | 993.5 | 219.1 | 4.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 813.3 | 179.1 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| stack | 3 elements | 2,337.5 | 513.6 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,850.0 | 4,800.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,700.0 | 4.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,605.0 | 1,670.0 | 4.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 813.3 | 178.5 | 4.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,500.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,100.0 | 4.59× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,900.0 | 5,200.0 | 4.60× faster |
| broadcast to | 1,024 elements | 2,397.0 | 521.5 | 4.60× faster |
| 3D vector negation | pre-existing rows | 535.9 | 116.5 | 4.60× faster |
| 3D vector subtraction | existing row, tuple as right operand | 829.8 | 180.3 | 4.60× faster |
| outer | 1,024 elements | 16,977.0 | 3,685.0 | 4.61× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 650.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as right operand | 817.3 | 176.6 | 4.63× faster |
| interp.unordered | 3 elements | 935.5 | 202.0 | 4.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,180.0 | 470.0 | 4.64× faster |
| 3D vector subtraction | existing row, tuple as left operand | 842.5 | 181.5 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,500.0 | 4.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,600.0 | 4.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 470.0 | 4.66× faster |
| broadcast shapes | 3 elements | 1,362.0 | 292.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,500.0 | 2,035.0 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,050.0 | 4,500.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 28,565.0 | 6,075.0 | 4.70× faster |
| Output reuse: std | 512 × 3, float64 | 29,890.0 | 6,355.0 | 4.70× faster |
| broadcast shapes | 1,024 elements | 1,369.0 | 291.0 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| full | 1,024 elements | 1,152.5 | 244.0 | 4.72× faster |
| all | 1,024 elements | 3,413.4 | 720.2 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,580.0 | 6,010.0 | 4.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,700.0 | 4,350.0 | 4.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,320.0 | 5,950.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,600.0 | 4,300.0 | 4.79× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,440.0 | 6,135.0 | 4.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,150.0 | 4,400.0 | 4.81× faster |
| full like | 1,024 elements | 1,462.5 | 304.0 | 4.81× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 560.0 | 4.82× faster |
| Array method: mean | 1,024 elements | 2,518.5 | 521.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 410.0 | 4.85× faster |
| Arguments: std correction | 512 × 3, float64 | 29,690.0 | 6,115.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,160.0 | 650.0 | 4.86× faster |
| matmul | 3 elements | 929.8 | 190.9 | 4.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,950.0 | 4,300.0 | 4.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,385.0 | 690.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,760.0 | 1,940.0 | 5.03× faster |
| integer operator.positive | 1,024 elements, int64 | 956.7 | 189.9 | 5.04× faster |
| Arguments: var correction | 512 × 3, float64 | 29,365.0 | 5,820.0 | 5.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,280.0 | 650.0 | 5.05× faster |
| searchsorted | 3 elements | 1,010.5 | 199.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,280.0 | 645.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| repeat | 3 elements | 1,031.5 | 202.5 | 5.09× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,205.0 | 6,100.0 | 5.12× faster |
| Output reuse: mean | 512 × 3, float64 | 10,410.0 | 2,030.0 | 5.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,515.0 | 490.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 4,500.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| repeat | 1,024 elements | 6,927.0 | 1,327.5 | 5.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,900.0 | 1,130.0 | 5.22× faster |
| where | 3 elements | 944.0 | 180.3 | 5.24× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 210.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| array | 1,024 elements | 36,827.5 | 7,009.2 | 5.25× faster |
| hstack | 1,024 elements | 2,417.7 | 459.8 | 5.26× faster |
| Arguments: unique equal nan | 512 elements | 13,865.0 | 2,630.0 | 5.27× faster |
| Array protocol: repr | 1,024 int64 elements | 32,715.5 | 6,178.9 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| integer operator.true divide | 3 elements, int64 | 1,037.1 | 194.4 | 5.33× faster |
| fabs | 1,024 elements | 2,695.5 | 501.0 | 5.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.0 | 760.0 | 5.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 790.0 | 5.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| integer operator.matmul | 3 elements, int64 | 905.0 | 164.7 | 5.49× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,765.0 | 1,040.0 | 5.54× faster |
| argmax | 3 elements | 1,039.5 | 187.5 | 5.54× faster |
| diagflat | 32 elements | 4,836.0 | 871.5 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,685.0 | 1,920.0 | 5.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 740.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 620.0 | 5.58× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 270.0 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: prod | 512 × 3, float64 | 6,630.0 | 1,170.0 | 5.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,130.0 | 550.0 | 5.69× faster |
| meshgrid | two 3-element vectors | 11,393.5 | 1,998.0 | 5.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,985.0 | 520.0 | 5.74× faster |
| argmin | 3 elements | 1,101.0 | 191.5 | 5.75× faster |
| Array method: sum | 3 elements | 625.3 | 108.6 | 5.76× faster |
| sum | 1,024 elements | 1,739.4 | 300.6 | 5.79× faster |
| zeros like: dtype=bool | 8 elements | 1,220.0 | 210.0 | 5.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,310.0 | 12,130.0 | 5.96× faster |
| 2D vector cross product | pre-existing rows | 496.4 | 83.1 | 5.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 700.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 900.0 | 150.0 | 6.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 710.0 | 6.06× faster |
| operator.matmul | 3 elements | 864.0 | 142.5 | 6.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,885.0 | 3,270.0 | 6.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,305.0 | 11,210.0 | 6.09× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,000.0 | 490.0 | 6.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,400.0 | 2,025.0 | 6.12× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 210.0 | 6.14× faster |
| around | 3 elements | 1,093.5 | 178.0 | 6.14× faster |
| argsort | 3 elements, non-monotonic | 1,288.5 | 208.5 | 6.18× faster |
| ravel multi index | 1,024 elements | 6,105.0 | 986.0 | 6.19× faster |
| std | 1,024 elements | 11,641.5 | 1,879.0 | 6.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,135.0 | 11,960.0 | 6.20× faster |
| Output reuse: amax | 8 × 3, float64 | 2,185.0 | 350.0 | 6.24× faster |
| Array method: mean | 3 elements | 2,159.5 | 345.0 | 6.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,435.0 | 1,020.0 | 6.31× faster |
| argwhere | 1,024 elements | 7,482.6 | 1,180.5 | 6.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,865.0 | 3,095.0 | 6.42× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| Output reuse: amin | 8 × 3, float64 | 2,255.0 | 350.0 | 6.44× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 195.0 | 6.46× faster |
| deg2rad | 1,024 elements | 2,002.3 | 309.4 | 6.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,020.0 | 925.0 | 6.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 290.0 | 6.52× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,990.0 | 10,425.0 | 6.52× faster |
| interp | 3 elements | 1,330.0 | 203.5 | 6.54× faster |
| ones | 1,024 elements | 1,243.2 | 188.6 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,450.0 | 370.0 | 6.62× faster |
| radians | 1,024 elements | 2,021.2 | 304.4 | 6.64× faster |
| Array method: all | 3 elements | 1,353.1 | 203.6 | 6.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,660.0 | 700.0 | 6.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,050.0 | 1,500.0 | 6.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,425.0 | 4,810.0 | 6.74× faster |
| nansum | 1,024 elements, finite/NaN | 10,316.0 | 1,529.0 | 6.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,495.0 | 220.0 | 6.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,310.0 | 485.0 | 6.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 2,100.0 | 6.86× faster |
| Arguments: unique options | 512 elements | 33,490.0 | 4,870.0 | 6.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,860.0 | 270.0 | 6.89× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,800.0 | 3,400.0 | 7.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,690.0 | 670.0 | 7.00× faster |
| zeros like: dtype=int | 512 elements | 1,475.0 | 210.0 | 7.02× faster |
| ones like | 3 elements | 1,318.0 | 187.5 | 7.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,955.0 | 420.0 | 7.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,690.0 | 950.0 | 7.04× faster |
| prod | 3 elements | 1,362.5 | 192.5 | 7.08× faster |
| Array method: any | 1,024 elements | 2,651.0 | 374.5 | 7.08× faster |
| ones like | 1,024 elements | 1,674.0 | 235.5 | 7.11× faster |
| inner | 3 elements | 928.5 | 130.5 | 7.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,000.0 | 280.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| indices | 2 × 2 | 2,473.5 | 343.5 | 7.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 2,000.0 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 280.0 | 7.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,980.0 | 270.0 | 7.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 460.0 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 314,700.0 | 42,520.0 | 7.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,480.0 | 600.0 | 7.47× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,595.0 | 610.0 | 7.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,735.0 | 230.0 | 7.54× faster |
| Arguments: interp period | 8 elements | 10,740.0 | 1,410.0 | 7.62× faster |
| zeros like | 1,024 elements | 1,400.7 | 183.8 | 7.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,530.0 | 200.0 | 7.65× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,750.0 | 620.0 | 7.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,250.0 | 3,500.0 | 7.79× faster |
| round | 3 elements | 1,096.6 | 138.3 | 7.93× faster |
| cumsum | 3 elements | 1,566.5 | 196.5 | 7.97× faster |
| random.uniform | 3 elements | 2,037.5 | 255.5 | 7.97× faster |
| mean | 1,024 elements | 3,197.0 | 400.0 | 7.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| ones | 3 elements | 944.9 | 116.5 | 8.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,890.0 | 230.0 | 8.22× faster |
| linspace: dtype=int64 | 8 samples | 6,240.0 | 750.0 | 8.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| clip | 3 elements | 2,097.2 | 247.6 | 8.47× faster |
| linspace | 1,024 elements | 6,265.4 | 736.2 | 8.51× faster |
| isneginf | 3 elements | 1,543.0 | 180.0 | 8.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,630.0 | 190.0 | 8.58× faster |
| hstack | 3 elements | 1,742.7 | 198.4 | 8.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,280.0 | 600.0 | 8.80× faster |
| outer | 3 elements | 2,221.0 | 252.0 | 8.81× faster |
| 3D vector dot product | pre-existing rows | 716.4 | 80.7 | 8.88× faster |
| Output reuse: all | 8 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| dot | 3 elements | 724.0 | 81.5 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,080.0 | 570.0 | 8.91× faster |
| 2D vector dot product | pre-existing rows | 712.6 | 79.9 | 8.92× faster |
| interp.periodic | 3 elements | 10,221.5 | 1,146.0 | 8.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,250.0 | 250.0 | 9.00× faster |
| tile | 1,024 elements | 3,297.0 | 366.0 | 9.01× faster |
| zeros like | 3 elements | 1,089.7 | 120.6 | 9.04× faster |
| any | 3 elements | 2,186.5 | 240.5 | 9.09× faster |
| unique: return index | 8 elements | 5,585.0 | 610.0 | 9.16× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 180.0 | 9.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| linspace: dtype=float64 | 8 samples | 5,515.0 | 580.0 | 9.51× faster |
| diagflat | 3 elements | 4,314.0 | 453.0 | 9.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,250.0 | 550.0 | 9.55× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,010.0 | 210.0 | 9.57× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,930.0 | 200.0 | 9.65× faster |
| ptp | 3 elements | 2,438.5 | 251.5 | 9.70× faster |
| amax | 3 elements | 1,378.3 | 139.3 | 9.89× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,175.0 | 520.0 | 9.95× faster |
| amin | 3 elements | 1,363.4 | 136.3 | 10.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,160.0 | 1,970.0 | 10.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,115.0 | 2,060.0 | 10.25× faster |
| cumprod | 3 elements | 1,463.3 | 141.6 | 10.33× faster |
| sum | 3 elements | 1,395.4 | 133.8 | 10.43× faster |
| linspace: dtype=bool | 8 samples | 5,980.0 | 570.0 | 10.49× faster |
| Output reuse: all | 512 × 3, float64 | 9,980.0 | 950.0 | 10.51× faster |
| 2D vector squared length | pre-existing rows | 795.5 | 75.6 | 10.52× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,255.0 | 210.0 | 10.74× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,750.0 | 1,930.0 | 10.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,045.0 | 5,085.0 | 10.82× faster |
| nansum | 3 elements, finite/NaN | 4,187.0 | 386.5 | 10.83× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,865.0 | 5,115.0 | 10.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,260.0 | 390.0 | 10.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,885.0 | 1,540.0 | 10.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 1,500.0 | 11.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 1,200.0 | 11.08× faster |
| 3D vector squared length | pre-existing rows | 794.1 | 71.6 | 11.09× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,240.0 | 380.0 | 11.16× faster |
| isposinf | 3 elements | 2,011.5 | 179.5 | 11.21× faster |
| squared length | 3 elements | 807.6 | 71.8 | 11.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,125.0 | 5,325.0 | 11.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,000.0 | 1,500.0 | 11.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,010.0 | 5,100.0 | 11.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,475.0 | 5,400.0 | 11.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,965.0 | 5,175.0 | 11.39× faster |
| unique: axis=0, return counts | 512 × 2 | 224,110.0 | 19,655.0 | 11.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,800.0 | 1,100.0 | 11.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,585.0 | 4,995.0 | 11.73× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,465.0 | 4,970.0 | 11.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,600.0 | 220.0 | 11.82× faster |
| unique: axis=0, return index | 512 × 2 | 243,980.0 | 20,505.0 | 11.90× faster |
| mean | 3 elements | 2,665.5 | 223.0 | 11.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 1,100.0 | 12.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,480.0 | 290.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,250.0 | 1,100.0 | 12.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,510.0 | 290.0 | 12.10× faster |
| linspace: retstep=True | 8 samples | 5,145.0 | 420.0 | 12.25× faster |
| linspace: endpoint=False | 8 samples | 4,625.0 | 370.0 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| tile | 3 elements | 2,691.0 | 209.5 | 12.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,150.0 | 400.0 | 12.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 263,880.0 | 20,385.0 | 12.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,300.0 | 13.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,300.0 | 13.08× faster |
| unravel index | 1,024 elements | 15,050.5 | 1,118.0 | 13.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,565.0 | 260.0 | 13.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| all | 3 elements | 2,059.7 | 145.0 | 14.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 350.0 | 14.57× faster |
| 3D vector distance | pre-existing rows | 2,020.1 | 138.4 | 14.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,605.0 | 3,960.0 | 14.80× faster |
| 2D vector length (norm) | pre-existing rows | 1,372.0 | 92.6 | 14.82× faster |
| linalg.norm | 3 elements | 1,403.0 | 94.6 | 14.83× faster |
| 2D vector distance | pre-existing rows | 2,023.3 | 135.7 | 14.91× faster |
| argwhere | 3 elements | 2,376.0 | 158.3 | 15.01× faster |
| 3D vector length (norm) | pre-existing rows | 1,417.3 | 93.9 | 15.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,400.0 | 3,850.0 | 15.17× faster |
| distance | 3 elements | 2,103.6 | 138.5 | 15.19× faster |
| squared distance | 3 elements | 1,350.1 | 88.3 | 15.29× faster |
| 3D vector squared distance | pre-existing rows | 1,345.1 | 87.8 | 15.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,930.0 | 190.0 | 15.42× faster |
| Output reuse: mean | 8 × 3, float64 | 4,485.0 | 290.0 | 15.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,050.0 | 3,810.0 | 15.50× faster |
| any | 1,024 elements | 3,743.5 | 241.0 | 15.53× faster |
| 2D vector squared distance | pre-existing rows | 1,334.5 | 85.6 | 15.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,315.0 | 3,800.0 | 15.61× faster |
| roll | 1,024 elements | 8,231.5 | 526.0 | 15.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 800.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,600.0 | 800.0 | 15.75× faster |
| random.randint | 3 elements | 4,676.0 | 296.5 | 15.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,770.0 | 995.0 | 15.85× faster |
| determinant | 3 × 3 | 2,854.3 | 179.1 | 15.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 800.0 | 16.00× faster |
| linalg.det | 3 × 3 | 2,869.1 | 178.6 | 16.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,420.0 | 210.0 | 16.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| roll | 3 elements | 7,239.5 | 414.0 | 17.49× faster |
| Output reuse: var | 8 × 3, float64 | 10,905.0 | 620.0 | 17.59× faster |
| normalize | 3 elements | 2,274.7 | 128.1 | 17.76× faster |
| 3D vector normalization | pre-existing rows | 2,283.9 | 127.7 | 17.88× faster |
| nanmax | 3 elements, finite/NaN | 2,804.0 | 155.0 | 18.09× faster |
| Output reuse: std | 8 × 3, float64 | 11,225.0 | 620.0 | 18.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 700.0 | 18.14× faster |
| nanmin | 3 elements, finite/NaN | 2,816.5 | 155.0 | 18.17× faster |
| unique: return counts | 8 elements | 9,765.0 | 535.0 | 18.25× faster |
| 2D vector normalization | pre-existing rows | 2,325.2 | 123.6 | 18.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 700.0 | 19.00× faster |
| Output reuse: any | 512 × 3, float64 | 9,405.0 | 490.0 | 19.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,500.0 | 700.0 | 19.29× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,730.0 | 240.0 | 19.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,990.0 | 2,970.0 | 19.86× faster |
| linspace | 3 elements | 4,933.8 | 248.3 | 19.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,565.0 | 280.0 | 19.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,450.0 | 600.0 | 20.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,420.0 | 870.0 | 21.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,950.0 | 600.0 | 21.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,350.0 | 2,640.0 | 21.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,150.0 | 2,490.0 | 21.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,900.0 | 500.0 | 21.80× faster |
| Arguments: unique equal nan | 8 elements | 9,875.0 | 450.0 | 21.94× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,550.0 | 600.0 | 22.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,400.0 | 500.0 | 22.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,700.0 | 600.0 | 22.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,500.0 | 500.0 | 23.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,230.0 | 2,470.0 | 23.17× faster |
| Arguments: var correction | 8 × 3, float64 | 10,515.0 | 450.0 | 23.37× faster |
| Array protocol: contains | 3 int64 elements | 1,650.9 | 70.5 | 23.42× faster |
| Arguments: unique options | 8 elements | 18,295.0 | 780.0 | 23.46× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,055.0 | 470.0 | 23.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 500.0 | 23.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,600.0 | 430.0 | 24.65× faster |
| Arguments: std correction | 8 × 3, float64 | 11,210.0 | 430.0 | 26.07× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,180.0 | 410.0 | 27.27× faster |
| unique | 3 elements | 7,800.0 | 256.7 | 30.39× faster |
| std | 3 elements | 9,853.0 | 305.5 | 32.25× faster |
| isclose | 3 elements | 14,223.5 | 399.5 | 35.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,850.0 | 980.0 | 42.70× faster |
| unique: axis=0, return index | 8 × 2 | 33,000.0 | 650.0 | 50.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,580.0 | 900.0 | 55.09× faster |
| unique: axis=0, return counts | 8 × 2 | 40,430.0 | 680.0 | 59.46× faster |
| allclose | 3 elements | 16,560.0 | 254.5 | 65.07× faster |
| 3D vector cross product | pre-existing rows | 17,725.5 | 135.5 | 130.82× faster |
| cross | 3 elements | 18,220.5 | 137.9 | 132.13× faster |
| Array protocol: repr | 3 int64 elements | 21,414.0 | 101.1 | 211.81× faster |
| coplanar | 4 points | 22,610.0 | 71.0 | 318.45× faster |
| coplanar | 1,024 points | 1,382,751.5 | 2,089.5 | 661.76× faster |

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
