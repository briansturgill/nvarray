# nvarray full benchmark (amd64, windows)

**2026-12-15 12:48 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1959/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,300.0 | 1,670.0 | 1.28× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,530.0 | 13,020.0 | 1.24× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 21,819.0 | 25,135.5 | 1.15× slower |
| log1p **NumPy wins** | 1,024 elements | 8,173.0 | 9,360.0 | 1.15× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,720.0 | 10,850.0 | 1.12× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 770.0 | 1.10× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,690.0 | 8,425.0 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,300.0 | 18,900.0 | 1.09× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 3,800.0 | 1.09× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,225.0 | 8,910.0 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 988.1 | 1,069.0 | 1.08× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,950.0 | 19,160.0 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 989.0 | 1,050.7 | 1.06× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 910.0 | 955.0 | 1.05× slower |
| arctan **NumPy wins** | 1,024 elements | 6,119.5 | 6,412.0 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,440.0 | 20,285.0 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 5,952.5 | 6,201.5 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,220.0 | 22,075.0 | 1.04× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,230.0 | 9,590.0 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,220.0 | 8,540.0 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,000.0 | 18,700.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 91.5 | 94.5 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 6,222.0 | 6,408.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,700.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 3,800.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 95.0 | 1.03× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 74,995.0 | 76,845.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 95.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 52.4 | 1.02× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,000.0 | 15,300.0 | 1.02× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,399.5 | 7,520.0 | 1.02× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 3,500.0 | same speed |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 3,500.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,800.0 | 8,800.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 3,800.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 52.1 | 51.9 | 1.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,000.0 | 8,900.0 | 1.01× faster |
| Output reuse: greater | 512 × 3, float64 | 880.0 | 870.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 13,400.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 16,700.0 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,140.0 | 3,080.0 | 1.02× faster |
| divmod | 1,024 elements | 13,824.0 | 13,473.5 | 1.03× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 870.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 96.9 | 93.4 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 245.2 | 236.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 15,150.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,900.0 | 8,500.0 | 1.05× faster |
| integer negative | 1,024 elements, int64 | 646.9 | 614.9 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,900.0 | 8,450.0 | 1.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,700.5 | 24,373.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 10,900.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 3,600.0 | 1.06× faster |
| not equal | 1,024 elements | 693.6 | 657.0 | 1.06× faster |
| less | 1,024 elements | 744.8 | 701.6 | 1.06× faster |
| arcsin | 1,024 elements | 6,973.0 | 6,553.5 | 1.06× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,195.0 | 71,540.0 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,300.0 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 17,000.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| less equal | 1,024 elements | 693.7 | 644.9 | 1.08× faster |
| operator.divmod | 1,024 elements | 9,389.3 | 8,706.0 | 1.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 650.0 | 600.0 | 1.08× faster |
| logical not | 1,024 elements | 1,156.6 | 1,065.9 | 1.09× faster |
| equal | 1,024 elements | 704.4 | 648.6 | 1.09× faster |
| greater equal | 1,024 elements | 702.0 | 645.6 | 1.09× faster |
| Output reuse: greater equal | 512 × 3, float64 | 860.0 | 790.0 | 1.09× faster |
| integer divmod | 1,024 elements, int64 | 9,011.9 | 8,271.9 | 1.09× faster |
| bincount | 1,024 elements | 1,557.5 | 1,425.5 | 1.09× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,200.0 | 1.09× faster |
| Output reuse: equal | 512 × 3, float64 | 910.0 | 830.0 | 1.10× faster |
| greater | 1,024 elements | 717.5 | 654.4 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 3,500.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,065.0 | 71,665.0 | 1.10× faster |
| hypot | 1,024 elements | 5,208.1 | 4,720.4 | 1.10× faster |
| Array method: tolist | 1,024 elements | 16,852.0 | 15,197.0 | 1.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 12,800.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 340.2 | 306.5 | 1.11× faster |
| Array method: tolist | 3 elements | 133.3 | 119.8 | 1.11× faster |
| Output reuse: less equal | 512 × 3, float64 | 880.0 | 790.0 | 1.11× faster |
| exp | 1,024 elements | 5,601.0 | 5,021.0 | 1.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,010.0 | 71,415.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| arctan2 | 1,024 elements | 13,290.0 | 11,799.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,902.5 | 80,631.5 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 734.2 | 648.8 | 1.13× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,400.0 | 6,520.0 | 1.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,600.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,577.8 | 2,256.2 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,105.0 | 69,211.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,300.0 | 16,000.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: sign | 512 × 3, float64 | 1,480.0 | 1,280.0 | 1.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 11,100.0 | 1.16× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 550.0 | 1.16× faster |
| integer operator.negative | 1,024 elements, int64 | 700.7 | 600.9 | 1.17× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| integer less | 1,024 elements, int64 | 769.7 | 658.6 | 1.17× faster |
| interp | 1,024 elements | 8,082.5 | 6,915.0 | 1.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,485.0 | 5,545.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,711.0 | 48,472.0 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 759.2 | 646.6 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,400.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,743.0 | 61,792.5 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,140.0 | 5,210.0 | 1.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,700.0 | 7,300.0 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,600.0 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 785.5 | 652.2 | 1.20× faster |
| logical and | 1,024 elements | 1,524.7 | 1,260.5 | 1.21× faster |
| isfinite | 1,024 elements | 997.5 | 822.5 | 1.21× faster |
| integer greater | 1,024 elements, int64 | 786.0 | 646.3 | 1.22× faster |
| Array method: transpose | 3 elements | 247.5 | 203.5 | 1.22× faster |
| Output reuse: power | 512 × 3, float64 | 26,910.0 | 22,075.0 | 1.22× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,580.0 | 19,290.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,400.0 | 4,400.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| random.uniform | 1,024 elements | 9,463.0 | 7,681.5 | 1.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,380.0 | 1,120.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,105.0 | 10,620.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 3,600.0 | 1.24× faster |
| integer less equal | 1,024 elements, int64 | 807.3 | 651.4 | 1.24× faster |
| vecdot | 1,024 elements | 995.0 | 800.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 216.0 | 173.5 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 251.0 | 200.5 | 1.25× faster |
| arccos | 1,024 elements | 6,365.4 | 5,075.3 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,300.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,100.0 | 16,800.0 | 1.26× faster |
| integer floor divide | 1,024 elements, int64 | 7,867.3 | 6,257.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,100.0 | 3,250.0 | 1.26× faster |
| floor divide | 1,024 elements | 14,554.0 | 11,522.5 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.0 | 1,250.0 | 1.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,730.0 | 4,525.0 | 1.27× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,420.0 | 1,120.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 3,700.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,900.0 | 7,000.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,250.0 | 16,700.0 | 1.27× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 840.0 | 1.27× faster |
| power | 1,024 elements | 17,559.0 | 13,740.0 | 1.28× faster |
| expm1 | 1,024 elements | 6,598.5 | 5,146.5 | 1.28× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,650.0 | 1.28× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,450.0 | 1,130.0 | 1.28× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,400.0 | 1.28× faster |
| operator.floordiv | 1,024 elements | 8,433.8 | 6,563.1 | 1.29× faster |
| integer operator.equal | 1,024 elements, int64 | 824.3 | 640.8 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,700.0 | 16,850.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 3,800.0 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 819.5 | 635.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,375.0 | 10,360.0 | 1.29× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,100.0 | 1.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,100.0 | 7,000.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,000.0 | 1.30× faster |
| pow | 1,024 elements | 17,503.5 | 13,455.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.0 | 17,200.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,000.0 | 16,100.0 | 1.30× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,720.0 | 1,315.0 | 1.31× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,370.0 | 7,160.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,000.0 | 16,800.0 | 1.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,245.0 | 4,765.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,300.0 | 16,200.0 | 1.31× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 425.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 827.2 | 627.6 | 1.32× faster |
| Output reuse: trunc | 512 × 3, float64 | 820.0 | 620.0 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 182.0 | 137.0 | 1.33× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,120.0 | 3,090.0 | 1.33× faster |
| Output reuse: rint | 512 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| Output reuse: exp | 512 × 3, float64 | 8,590.0 | 6,405.0 | 1.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 3,500.0 | 1.34× faster |
| Output reuse: cos | 512 × 3, float64 | 4,540.0 | 3,370.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 6,600.0 | 1.35× faster |
| fmin | 1,024 elements | 885.5 | 656.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,800.0 | 6,500.0 | 1.35× faster |
| Output reuse: sin | 512 × 3, float64 | 4,820.0 | 3,560.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,500.0 | 7,000.0 | 1.36× faster |
| fmax | 1,024 elements | 901.0 | 663.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 6,900.0 | 1.36× faster |
| minimum | 1,024 elements | 796.4 | 584.4 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,550.0 | 7,000.0 | 1.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 860.6 | 630.8 | 1.36× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 380.0 | 1.37× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,560.0 | 1,140.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,450.0 | 6,900.0 | 1.37× faster |
| maximum | 1,024 elements | 793.0 | 578.7 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,100.0 | 16,850.0 | 1.37× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 590.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 865.4 | 629.1 | 1.38× faster |
| copysign | 1,024 elements | 2,910.5 | 2,107.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,400.0 | 1.38× faster |
| fmin.different | 1,024 elements | 859.5 | 621.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,199.5 | 2,310.8 | 1.38× faster |
| cos | 3 elements | 379.1 | 273.3 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,600.0 | 1.39× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 360.0 | 1.39× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,900.0 | 4,230.0 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 595.0 | 1.39× faster |
| integer operator.greater | 1,024 elements, int64 | 877.2 | 628.3 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,400.0 | 16,700.0 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| sinh | 1,024 elements | 9,092.5 | 6,452.5 | 1.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,255.0 | 890.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 120.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| float64 | scalar 1,024 | 134.5 | 94.5 | 1.42× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,955.0 | 2,070.0 | 1.43× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,220.0 | 8,560.0 | 1.43× faster |
| count nonzero | 1,024 elements | 1,057.0 | 739.0 | 1.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,000.0 | 17,475.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 4,400.0 | 1.43× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,600.0 | 7,400.0 | 1.43× faster |
| Array method: reshape | 1,024 elements | 211.5 | 147.4 | 1.43× faster |
| float64 | scalar 3 | 135.0 | 94.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,300.0 | 12,000.0 | 1.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 17,050.0 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,700.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,050.0 | 11,800.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,400.0 | 12,000.0 | 1.45× faster |
| iterable | 1,024 elements | 133.5 | 92.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,450.0 | 3,050.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 4,200.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 4,300.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,890.0 | 1,970.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 3,600.0 | 1.47× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,550.0 | 1,050.0 | 1.48× faster |
| iterable | 3 elements | 134.5 | 91.0 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,550.0 | 3,750.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| Output reuse: tan | 512 × 3, float64 | 6,520.0 | 4,390.0 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 3,700.0 | 1.49× faster |
| sqrt | 1,024 elements | 1,126.2 | 755.0 | 1.49× faster |
| random.randint | 1,024 elements | 12,503.5 | 8,376.0 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,600.0 | 13,100.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,300.0 | 12,200.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,750.0 | 13,100.0 | 1.51× faster |
| sqrt out | 512 elements | 770.0 | 510.0 | 1.51× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,100.0 | 12,600.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,100.0 | 12,600.0 | 1.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,955.0 | 18,435.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,800.0 | 1.53× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 950.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| log2 | 1,024 elements | 9,152.5 | 5,957.5 | 1.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 4,100.0 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| power | 3 elements | 468.2 | 303.7 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,850.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,900.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 789.0 | 508.2 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,600.0 | 1.56× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,530.0 | 980.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,285.0 | 820.0 | 1.57× faster |
| trunc | 1,024 elements | 793.5 | 506.0 | 1.57× faster |
| pow | 3 elements | 466.6 | 297.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.0 | 4,100.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 4,100.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 750.0 | 1.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,760.0 | 2,365.0 | 1.59× faster |
| Array method: reshape | 3 elements | 209.9 | 132.0 | 1.59× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,610.0 | 1,640.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,205.0 | 1,385.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,200.0 | 13,300.0 | 1.59× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 910.0 | 570.0 | 1.60× faster |
| invert | 1,024 elements | 1,001.5 | 626.6 | 1.60× faster |
| integer minimum | 1,024 elements, int64 | 817.7 | 511.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Array method: ravel | 3 elements | 144.8 | 90.5 | 1.60× faster |
| atleast 1d | 1,024 elements | 306.0 | 191.0 | 1.60× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 630.0 | 1.60× faster |
| atleast 1d | 3 elements | 308.0 | 192.0 | 1.60× faster |
| isinf | 1,024 elements | 1,002.5 | 624.5 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| rint | 1,024 elements | 791.5 | 492.5 | 1.61× faster |
| fromiter | 1,024 elements | 18,077.0 | 11,243.5 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,550.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,050.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 145.4 | 90.2 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| logical xor | 1,024 elements | 2,179.9 | 1,347.1 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 500.0 | 1.62× faster |
| bitwise not | 1,024 elements | 997.9 | 615.7 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 13,300.0 | 1.62× faster |
| arange | 1,024 elements | 771.5 | 475.0 | 1.62× faster |
| bitwise or | 1,024 elements | 1,060.7 | 652.8 | 1.62× faster |
| Output reuse: clip | 512 × 3, float64 | 2,800.0 | 1,720.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,050.0 | 3,100.0 | 1.63× faster |
| bitwise invert | 1,024 elements | 1,002.4 | 614.0 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Arguments: fromiter count | 512 Python integers | 8,950.0 | 5,475.0 | 1.63× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 15,500.0 | 1.64× faster |
| random.seed | seed value | 1,551.0 | 945.5 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,500.0 | 13,100.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| remainder | 3 elements | 446.9 | 271.6 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,850.0 | 15,100.0 | 1.65× faster |
| multiply | 3 elements | 410.2 | 249.1 | 1.65× faster |
| around.decimals | 1,024 elements | 4,090.5 | 2,484.0 | 1.65× faster |
| right shift | 1,024 elements | 2,010.8 | 1,221.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,250.0 | 12,900.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,979.2 | 2,415.5 | 1.65× faster |
| Array method: prod | 1,024 elements | 1,963.5 | 1,191.5 | 1.65× faster |
| floor | 1,024 elements | 704.3 | 427.1 | 1.65× faster |
| ceil | 1,024 elements | 717.2 | 434.8 | 1.65× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,430.0 | 8,140.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,950.0 | 13,300.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,150.0 | 1.65× faster |
| mod | 3 elements | 449.1 | 272.0 | 1.65× faster |
| round.decimals | 1,024 elements | 4,081.5 | 2,469.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,800.0 | 14,850.0 | 1.67× faster |
| flip | 1,024 elements | 482.0 | 288.5 | 1.67× faster |
| add | 3 elements | 420.4 | 251.6 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 585.0 | 350.0 | 1.67× faster |
| subtract | 3 elements | 413.1 | 247.0 | 1.67× faster |
| flip | 3 elements | 483.5 | 289.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.0 | 2,000.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 13,400.0 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,550.0 | 15,200.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,500.0 | 11,000.0 | 1.68× faster |
| diagonal | 1 × 3 | 720.5 | 428.0 | 1.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 11,400.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 15,050.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 450.0 | 1.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,260.0 | 14,945.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 3,250.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,750.0 | 15,200.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,450.0 | 15,000.0 | 1.70× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,120.0 | 14,790.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,000.0 | 1.70× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 235.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,050.0 | 10,600.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 2,700.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,500.0 | 4,400.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.0 | 12,900.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 2,550.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,100.0 | 10,600.0 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,095.4 | 641.2 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,420.0 | 14,830.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,700.0 | 12,600.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,900.0 | 10,950.0 | 1.73× faster |
| logical or | 1,024 elements | 1,521.9 | 881.0 | 1.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,350.0 | 780.0 | 1.73× faster |
| diagonal | 32 × 32 | 714.5 | 412.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 610.0 | 1.74× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 730.0 | 420.0 | 1.74× faster |
| frombuffer | 3 elements | 276.5 | 159.0 | 1.74× faster |
| where(condition): 1d | 8 elements | 400.0 | 230.0 | 1.74× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,050.0 | 14,400.0 | 1.74× faster |
| concatenate | 3 elements | 775.0 | 445.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| Arguments: transpose axes | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 274.5 | 157.5 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 1,081.6 | 620.4 | 1.74× faster |
| frombuffer | 1,024 elements | 283.5 | 162.5 | 1.74× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,640.0 | 940.0 | 1.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,700.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 4,200.0 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| linalg.norm | 1,024 elements | 1,475.3 | 834.1 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| operator.right shift | 1,024 elements | 2,197.5 | 1,240.8 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| sin | 1,024 elements | 4,268.4 | 2,406.9 | 1.77× faster |
| nvarray | 3 elements | 190.8 | 107.5 | 1.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 23,900.0 | 13,450.0 | 1.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| atleast 2d | 1,024 elements | 552.5 | 310.0 | 1.78× faster |
| var | 1,024 elements | 11,386.0 | 6,381.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.0 | 420.0 | 1.79× faster |
| Output reuse: stack | 512 × 3, float64 | 7,350.0 | 4,110.0 | 1.79× faster |
| empty | 3 elements | 185.0 | 103.4 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,700.0 | 11,000.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,633.2 | 3,703.7 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 3,545.4 | 1,979.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,535.9 | 1,413.9 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 2,541.3 | 1,415.8 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 2,700.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| zeros | 3 elements | 194.3 | 107.9 | 1.80× faster |
| negative | 1,024 elements | 694.4 | 385.3 | 1.80× faster |
| Output reuse: invert | 512 × 3, int64 | 1,190.0 | 660.0 | 1.80× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.0 | 410.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 2,600.0 | 1.81× faster |
| zeros | 1,024 elements | 338.3 | 186.9 | 1.81× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,080.0 | 7,225.0 | 1.81× faster |
| sign | 1,024 elements | 1,533.7 | 845.7 | 1.81× faster |
| fromiter | 3 elements | 600.5 | 331.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,785.0 | 7,045.0 | 1.81× faster |
| subtract | 1,024 elements | 764.5 | 420.6 | 1.82× faster |
| frombuffer.writable | 3 elements | 288.0 | 158.0 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,000.0 | 1.83× faster |
| fabs | 3 elements | 424.5 | 231.5 | 1.83× faster |
| divide | 3 elements | 413.3 | 225.2 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,150.0 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,400.0 | 5,100.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,440.0 | 780.0 | 1.85× faster |
| floor divide | 3 elements | 455.3 | 246.6 | 1.85× faster |
| unique | 1,024 elements | 13,782.0 | 7,449.6 | 1.85× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,870.0 | 1,010.0 | 1.85× faster |
| absolute | 1,024 elements | 712.3 | 383.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: take | 8 × 3, float64 | 1,690.0 | 910.0 | 1.86× faster |
| abs | 1,024 elements | 720.2 | 386.8 | 1.86× faster |
| fmin | 3 elements | 473.0 | 253.5 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| Array method: min | 1,024 elements | 850.3 | 455.3 | 1.87× faster |
| interp.periodic | 1,024 elements | 50,796.0 | 27,170.5 | 1.87× faster |
| true divide | 3 elements | 406.3 | 217.3 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,620.7 | 1,401.5 | 1.87× faster |
| copysign | 3 elements | 463.0 | 247.5 | 1.87× faster |
| add | 1,024 elements | 792.0 | 422.9 | 1.87× faster |
| ndim | 3 elements | 214.5 | 114.5 | 1.87× faster |
| ndim | 1,024 elements | 215.5 | 115.0 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| integer abs | 1,024 elements, int64 | 1,036.5 | 552.8 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,950.0 | 2,100.0 | 1.88× faster |
| trunc | 3 elements | 421.5 | 224.0 | 1.88× faster |
| integer absolute | 1,024 elements, int64 | 1,111.3 | 590.4 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 370.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 3,500.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,500.0 | 5,000.0 | 1.90× faster |
| size | 1,024 elements | 255.0 | 134.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 3,100.0 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Array method: max | 1,024 elements | 909.4 | 477.0 | 1.91× faster |
| empty like | 3 elements | 330.5 | 173.0 | 1.91× faster |
| Arguments: take clip | 8 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 3,400.0 | 1.91× faster |
| size | 3 elements | 255.5 | 133.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| fmax | 3 elements | 471.5 | 246.0 | 1.92× faster |
| multiply | 1,024 elements | 798.0 | 416.3 | 1.92× faster |
| isscalar | 1,024 elements | 644.5 | 336.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,600.0 | 5,000.0 | 1.92× faster |
| square | 3 elements | 432.0 | 225.0 | 1.92× faster |
| isscalar | 3 elements | 644.5 | 335.5 | 1.92× faster |
| integer power | 1,024 elements, int64 | 2,111.0 | 1,096.6 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,123.0 | 1,102.8 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,750.0 | 1.93× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| sinh | 3 elements | 409.5 | 212.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,700.0 | 5,000.0 | 1.94× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,455.0 | 750.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,100.0 | 13,450.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,500.0 | 1.94× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,380.0 | 710.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| expm1 | 3 elements | 423.0 | 217.0 | 1.95× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,250.0 | 3,200.0 | 1.95× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,710.0 | 11,610.0 | 1.96× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,030.0 | 525.0 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,440.0 | 14,485.0 | 1.96× faster |
| logical xor | 3 elements | 413.6 | 210.6 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| normalize | 1,024 elements | 3,096.7 | 1,575.0 | 1.97× faster |
| log10 | 3 elements | 421.0 | 214.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,700.0 | 1.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,350.0 | 1,700.0 | 1.97× faster |
| 3D vector addition | pre-existing rows | 452.5 | 229.6 | 1.97× faster |
| remainder | 1,024 elements | 14,480.0 | 7,343.1 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 455.8 | 230.9 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 452.0 | 228.5 | 1.98× faster |
| nvarray | 1,024 elements | 328.0 | 165.7 | 1.98× faster |
| log | 3 elements | 446.5 | 225.5 | 1.98× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 520.0 | 1.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 640.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 3,600.0 | 1.99× faster |
| cos | 1,024 elements | 4,380.5 | 2,203.8 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,650.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 840.0 | 420.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,071.8 | 535.0 | 2.00× faster |
| arctan | 3 elements | 433.5 | 216.0 | 2.01× faster |
| log2 | 3 elements | 432.5 | 215.5 | 2.01× faster |
| atleast 2d | 3 elements | 553.0 | 275.5 | 2.01× faster |
| 2D vector addition | pre-existing rows | 454.6 | 226.1 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 467.4 | 232.4 | 2.01× faster |
| empty | 1,024 elements | 231.9 | 115.0 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 461.2 | 228.6 | 2.02× faster |
| var | 3 elements | 10,182.0 | 5,033.5 | 2.02× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,062.2 | 3,984.3 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,250.0 | 2,100.0 | 2.02× faster |
| Output reuse: positive | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,850.0 | 1,900.0 | 2.03× faster |
| integer mod | 1,024 elements, int64 | 7,922.9 | 3,907.8 | 2.03× faster |
| mod | 1,024 elements | 14,595.0 | 7,190.2 | 2.03× faster |
| exp | 3 elements | 422.0 | 207.5 | 2.03× faster |
| log1p | 3 elements | 447.5 | 219.5 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,725.0 | 2,805.0 | 2.04× faster |
| array | 3 elements | 371.2 | 181.6 | 2.04× faster |
| integer operator.power | 1,024 elements, int64 | 2,217.6 | 1,084.2 | 2.05× faster |
| sin out | 512 elements | 2,865.0 | 1,400.0 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,180.0 | 2,530.0 | 2.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| integer remainder | 1,024 elements, int64 | 7,936.7 | 3,875.1 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,900.0 | 2,390.0 | 2.05× faster |
| sqrt out | 8 elements | 390.0 | 190.0 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| bitwise and | 1,024 elements | 1,091.9 | 531.6 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,850.0 | 900.0 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,200.0 | 3,500.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.0 | 680.0 | 2.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,750.0 | 1,820.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 5,573.6 | 2,700.7 | 2.06× faster |
| isnan | 1,024 elements | 982.5 | 475.5 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,480.0 | 715.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,600.0 | 8,500.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| fmin.different | 3 elements | 431.0 | 208.0 | 2.07× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 530.0 | 2.08× faster |
| arcsin | 3 elements | 422.0 | 203.0 | 2.08× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,435.0 | 690.0 | 2.08× faster |
| left shift | 1,024 elements | 1,606.8 | 772.3 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 419.0 | 201.3 | 2.08× faster |
| Array method: flatten | 3 elements | 271.3 | 130.3 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| rint | 3 elements | 416.0 | 198.5 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 6,950.0 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,900.0 | 2.10× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| left shift | 3 elements | 417.2 | 197.7 | 2.11× faster |
| Array method: copy | 3 elements | 282.8 | 134.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| signbit | 3 elements | 434.5 | 205.5 | 2.11× faster |
| rad2deg | 3 elements | 378.3 | 178.9 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 1,181.4 | 557.7 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,150.0 | 2,900.0 | 2.12× faster |
| square | 1,024 elements | 808.5 | 380.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,425.0 | 1,140.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,100.0 | 2.13× faster |
| logical or | 3 elements | 420.1 | 197.1 | 2.13× faster |
| isinf | 3 elements | 439.5 | 206.0 | 2.13× faster |
| bitwise xor | 1,024 elements | 1,139.0 | 533.0 | 2.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,560.0 | 730.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,850.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,250.0 | 8,050.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,200.0 | 8,000.0 | 2.15× faster |
| signbit | 1,024 elements | 951.5 | 442.5 | 2.15× faster |
| deg2rad | 3 elements | 375.5 | 174.6 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| radians | 3 elements | 376.3 | 174.7 | 2.15× faster |
| integer less | 3 elements, int64 | 411.5 | 191.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 190.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 3,100.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,450.0 | 2.16× faster |
| degrees | 3 elements | 388.6 | 179.5 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| array equal | 1,024 elements | 2,176.5 | 1,003.5 | 2.17× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,000.0 | 2.17× faster |
| prod | 1,024 elements | 2,574.0 | 1,183.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.0 | 340.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,750.0 | 3,100.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 8,400.0 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,420.0 | 650.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 432.6 | 198.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 1,759.8 | 800.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| matmul | 1,024 elements | 1,014.6 | 460.6 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,400.0 | 2,450.0 | 2.20× faster |
| bincount | 3 elements | 441.0 | 200.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 2,900.0 | 2.21× faster |
| arcsinh | 3 elements | 454.0 | 205.5 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,000.0 | 11,300.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,400.0 | 630.0 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,940.0 | 870.0 | 2.23× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,165.0 | 521.9 | 2.23× faster |
| less | 3 elements | 426.1 | 190.7 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,500.0 | 11,400.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,500.0 | 11,400.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,900.0 | 2.24× faster |
| concatenate | 1,024 elements | 1,480.0 | 660.5 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 3,100.0 | 2.24× faster |
| tan | 1,024 elements | 6,152.1 | 2,739.2 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 451.4 | 200.9 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,200.0 | 10,750.0 | 2.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,370.0 | 2.26× faster |
| cumprod | 1,024 elements | 5,616.2 | 2,489.7 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 11,300.0 | 2.26× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 520.0 | 230.0 | 2.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| empty like | 1,024 elements | 379.0 | 167.0 | 2.27× faster |
| sin | 3 elements | 381.8 | 167.9 | 2.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,250.0 | 6,700.0 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,620.0 | 1,150.0 | 2.28× faster |
| integer not equal | 3 elements, int64 | 413.8 | 181.6 | 2.28× faster |
| operator.xor | 1,024 elements | 1,252.0 | 549.4 | 2.28× faster |
| array split | 1,024 elements | 6,802.5 | 2,983.5 | 2.28× faster |
| equal | 3 elements | 426.6 | 186.3 | 2.29× faster |
| dot | 1,024 elements | 802.9 | 350.3 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,300.0 | 10,600.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 340.0 | 2.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,870.0 | 1,250.0 | 2.30× faster |
| in-place mod | 1,024 elements | 8,500.0 | 3,700.0 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 650.0 | 2.31× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 650.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 415.3 | 179.9 | 2.31× faster |
| not equal | 3 elements | 429.0 | 185.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,000.0 | 10,800.0 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 451.7 | 195.1 | 2.32× faster |
| isfinite | 3 elements | 436.5 | 188.5 | 2.32× faster |
| integer multiply | 3 elements, int64 | 413.7 | 178.6 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 11,000.0 | 2.32× faster |
| integer less equal | 3 elements, int64 | 419.6 | 180.6 | 2.32× faster |
| bitwise and | 3 elements | 409.0 | 175.5 | 2.33× faster |
| integer mod | 3 elements, int64 | 427.4 | 183.2 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 900.0 | 2.33× faster |
| arctan2 | 3 elements | 448.0 | 191.8 | 2.34× faster |
| integer power | 3 elements, int64 | 410.4 | 175.7 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 419.8 | 179.7 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,050.0 | 2.34× faster |
| right shift | 3 elements | 427.6 | 182.5 | 2.34× faster |
| integer pow | 3 elements, int64 | 413.7 | 176.4 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 3,100.0 | 2.35× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,015.0 | 13,160.0 | 2.36× faster |
| column stack | 1,024 elements | 3,470.5 | 1,472.0 | 2.36× faster |
| greater equal | 3 elements | 427.6 | 181.3 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,800.0 | 2.36× faster |
| integer greater | 3 elements, int64 | 425.5 | 180.2 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,800.0 | 3,300.0 | 2.36× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 650.0 | 275.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,500.0 | 2.37× faster |
| array equiv | 1,024 elements | 2,736.0 | 1,155.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 10,900.0 | 4,600.0 | 2.37× faster |
| Output reuse: amax | 512 × 3, float64 | 15,320.0 | 6,460.0 | 2.37× faster |
| integer remainder | 3 elements, int64 | 432.4 | 182.3 | 2.37× faster |
| operator.matmul | 1,024 elements | 1,003.0 | 422.0 | 2.38× faster |
| nanmin | 1,024 elements, finite/NaN | 3,405.5 | 1,432.5 | 2.38× faster |
| isnan | 3 elements | 442.5 | 186.0 | 2.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 650.0 | 2.38× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 390.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| bitwise or | 3 elements | 418.4 | 175.1 | 2.39× faster |
| argmax | 1,024 elements | 1,359.5 | 568.0 | 2.39× faster |
| tan | 3 elements | 384.6 | 160.6 | 2.39× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,181.5 | 493.3 | 2.40× faster |
| Array method: astype | 3 elements | 384.0 | 160.2 | 2.40× faster |
| integer add | 3 elements, int64 | 415.3 | 173.2 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,124.2 | 468.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,440.0 | 600.0 | 2.40× faster |
| greater | 3 elements | 436.4 | 181.8 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| ceil | 3 elements | 385.7 | 160.2 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| logical and | 3 elements | 416.0 | 172.3 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Arguments: bincount weights | 8 elements | 655.0 | 270.0 | 2.43× faster |
| integer subtract | 3 elements, int64 | 415.8 | 171.3 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| copy | 3 elements | 533.5 | 219.5 | 2.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,600.0 | 1,480.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 1,500.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 730.0 | 300.0 | 2.43× faster |
| floor | 3 elements | 387.2 | 159.1 | 2.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 590.0 | 2.44× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| bitwise xor | 3 elements | 425.5 | 174.2 | 2.44× faster |
| around.decimals | 3 elements | 2,608.0 | 1,067.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| nonzero | 3 elements | 601.5 | 246.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| where(condition): 2d | 512 × 2 | 6,145.0 | 2,495.0 | 2.46× faster |
| minimum | 3 elements | 428.6 | 173.8 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| hypot | 3 elements | 418.7 | 169.3 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 2,000.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| Arguments: searchsorted right | 512 elements | 1,090.0 | 440.0 | 2.48× faster |
| less equal | 3 elements | 439.9 | 177.3 | 2.48× faster |
| integer divmod | 3 elements, int64 | 1,041.2 | 419.3 | 2.48× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 6,400.0 | 2.48× faster |
| arange | 3 elements | 431.5 | 173.5 | 2.49× faster |
| shape | 1,024 elements | 245.5 | 98.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 300.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 260.0 | 2.50× faster |
| split | 1,024 elements | 7,679.5 | 3,070.0 | 2.50× faster |
| squeeze | 1 × 3 | 514.5 | 204.0 | 2.52× faster |
| nonzero | 1,024 elements | 4,629.5 | 1,834.5 | 2.52× faster |
| squeeze | 1 × 16 × 64 | 380.0 | 150.5 | 2.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 2,850.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,100.0 | 2,800.0 | 2.54× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 260.0 | 2.54× faster |
| array split | 3 elements | 6,004.5 | 2,363.5 | 2.54× faster |
| operator.divmod | 3 elements | 1,176.4 | 462.5 | 2.54× faster |
| squared length | 1,024 elements | 860.9 | 338.2 | 2.55× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,420.0 | 1,730.0 | 2.55× faster |
| round.decimals | 3 elements | 2,694.5 | 1,053.5 | 2.56× faster |
| arccos | 3 elements | 392.0 | 153.2 | 2.56× faster |
| nanmax | 1,024 elements, finite/NaN | 3,590.0 | 1,400.5 | 2.56× faster |
| Arguments: interp period | 512 elements | 20,340.0 | 7,930.0 | 2.56× faster |
| Output reuse: amin | 512 × 3, float64 | 15,475.0 | 6,025.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,950.0 | 2,300.0 | 2.59× faster |
| maximum | 3 elements | 441.8 | 170.7 | 2.59× faster |
| inner | 1,024 elements | 1,102.0 | 425.5 | 2.59× faster |
| count nonzero | 3 elements | 319.0 | 123.0 | 2.59× faster |
| indices | 32 × 32 | 4,068.0 | 1,568.0 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,950.0 | 4,600.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| flatnonzero | 1,024 elements | 4,974.0 | 1,912.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 2,400.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 399.5 | 153.1 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| squared distance | 1,024 elements | 1,845.4 | 705.8 | 2.61× faster |
| integer abs | 3 elements, int64 | 387.1 | 147.7 | 2.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| shape | 3 elements | 245.5 | 93.5 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| Array method: flatten | 1,024 elements | 513.9 | 195.1 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 1,650.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,750.0 | 1,800.0 | 2.64× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| operator.floordiv | 3 elements | 507.0 | 192.0 | 2.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,140.0 | 430.0 | 2.65× faster |
| Array method: copy | 1,024 elements | 550.3 | 206.9 | 2.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 255.0 | 2.67× faster |
| result type | 1,024 elements | 212.4 | 79.5 | 2.67× faster |
| result type | 3 elements | 214.0 | 79.9 | 2.68× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,700.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 2,100.0 | 2.69× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 455.0 | 169.0 | 2.69× faster |
| transpose | 1 × 3 | 418.5 | 155.0 | 2.70× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,545.0 | 940.0 | 2.71× faster |
| Array protocol: iter | 1,024 int64 elements | 32,186.0 | 11,881.0 | 2.71× faster |
| transpose | 16 × 64 | 420.0 | 155.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,800.0 | 2.72× faster |
| integer negative | 3 elements, int64 | 380.2 | 139.0 | 2.74× faster |
| arcsinh | 1,024 elements | 18,076.0 | 6,606.0 | 2.74× faster |
| split | 3 elements | 6,710.0 | 2,450.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,750.0 | 2.74× faster |
| positive | 3 elements | 380.7 | 138.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 381.2 | 138.5 | 2.75× faster |
| sign | 3 elements | 394.5 | 143.0 | 2.76× faster |
| bitwise invert | 3 elements | 378.8 | 137.2 | 2.76× faster |
| invert | 3 elements | 384.0 | 137.5 | 2.79× faster |
| integer operator.power | 3 elements, int64 | 451.0 | 161.3 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| operator.right shift | 3 elements | 492.8 | 175.7 | 2.80× faster |
| bitwise not | 3 elements | 385.4 | 137.4 | 2.80× faster |
| integer operator.less | 3 elements, int64 | 455.4 | 162.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 470.1 | 166.9 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 4,150.0 | 2.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,050.0 | 2,500.0 | 2.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,759.0 | 11,616.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| logical not | 3 elements | 383.6 | 135.6 | 2.83× faster |
| operator.left shift | 3 elements | 492.6 | 173.9 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,050.0 | 370.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 460.2 | 161.8 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 457.9 | 160.9 | 2.85× faster |
| integer minimum | 3 elements, int64 | 416.3 | 146.1 | 2.85× faster |
| operator.xor | 3 elements | 492.8 | 172.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 469.7 | 163.8 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 468.2 | 163.2 | 2.87× faster |
| unravel index | 3 elements | 922.5 | 321.0 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,398.8 | 485.1 | 2.88× faster |
| integer maximum | 3 elements, int64 | 422.4 | 146.4 | 2.89× faster |
| reshape | 1,024 elements | 740.5 | 256.5 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 467.7 | 162.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 466.8 | 161.4 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 470.5 | 162.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,700.0 | 4,000.0 | 2.92× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,750.0 | 1,280.0 | 2.93× faster |
| where | 1,024 elements | 2,244.2 | 764.2 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,700.0 | 1,600.0 | 2.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,205.0 | 750.0 | 2.94× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 360.0 | 2.94× faster |
| Output reuse: equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| integer operator.multiply | 3 elements, int64 | 455.6 | 154.1 | 2.96× faster |
| interp.unordered | 1,024 elements | 43,129.5 | 14,574.0 | 2.96× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 250.0 | 2.96× faster |
| Array method: all | 1,024 elements | 2,301.2 | 776.2 | 2.96× faster |
| linspace: dtype=float64 | 512 samples | 6,050.0 | 2,040.0 | 2.97× faster |
| 2D vector absolute value | pre-existing rows | 390.8 | 131.0 | 2.98× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,985.0 | 1,000.0 | 2.98× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 397.3 | 132.1 | 3.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,050.0 | 2,000.0 | 3.02× faster |
| integer subtract | 1,024 elements, int64 | 1,078.2 | 356.2 | 3.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,430.0 | 1,130.0 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 473.9 | 156.0 | 3.04× faster |
| abs | 3 elements | 397.0 | 130.6 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 760.0 | 250.0 | 3.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,255.0 | 8,950.0 | 3.05× faster |
| integer operator.subtract | 3 elements, int64 | 465.5 | 152.3 | 3.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 8,995.0 | 2,940.0 | 3.06× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 310.0 | 3.06× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,645.0 | 4,450.0 | 3.07× faster |
| absolute | 3 elements | 402.3 | 131.1 | 3.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,500.0 | 1,140.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,950.0 | 1,600.0 | 3.09× faster |
| negative | 3 elements | 395.5 | 127.8 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 4,200.0 | 3.10× faster |
| isneginf | 1,024 elements | 2,693.5 | 870.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,800.0 | 5,100.0 | 3.10× faster |
| Array method: prod | 3 elements | 731.0 | 234.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| linspace: dtype=bool | 512 samples | 7,005.0 | 2,240.0 | 3.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,095.0 | 350.0 | 3.13× faster |
| argmin | 1,024 elements | 1,369.0 | 436.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,950.0 | 3,800.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,100.0 | 3.15× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,900.0 | 5,050.0 | 3.15× faster |
| linspace: dtype=int64 | 512 samples | 7,570.0 | 2,400.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 695.0 | 220.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,550.0 | 3.16× faster |
| integer add | 1,024 elements, int64 | 1,114.7 | 351.8 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,800.0 | 3,700.0 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 405.7 | 127.2 | 3.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,300.0 | 16,700.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,050.0 | 4,700.0 | 3.20× faster |
| linspace: retstep=True | 512 samples | 5,540.0 | 1,730.0 | 3.20× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,900.0 | 3,700.0 | 3.22× faster |
| unique: return counts | 512 elements | 13,190.0 | 4,100.0 | 3.22× faster |
| diag | 3 elements | 1,059.5 | 329.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| bool | scalar 1,024 | 280.5 | 87.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,700.0 | 3.24× faster |
| integer operator.positive | 3 elements, int64 | 405.0 | 125.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 1,008.5 | 311.0 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 403.6 | 124.3 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,210.0 | 680.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| array equal | 3 elements | 1,508.5 | 464.0 | 3.25× faster |
| bool | scalar 3 | 283.0 | 87.0 | 3.25× faster |
| 3D vector unary plus | pre-existing rows | 415.7 | 127.7 | 3.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 310.0 | 3.26× faster |
| Arguments: index range | 512 × 3, float64 | 28,935.0 | 8,880.0 | 3.26× faster |
| take | 1,024 elements | 4,477.0 | 1,372.0 | 3.26× faster |
| array equiv | 3 elements | 2,023.5 | 619.5 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| integer operator.negative | 3 elements, int64 | 410.2 | 125.5 | 3.27× faster |
| sqrt | 3 elements | 400.8 | 121.8 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,700.0 | 16,000.0 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,310.0 | 700.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| column stack | 3 elements | 2,163.5 | 653.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 1,353.5 | 405.5 | 3.34× faster |
| copy | 1,024 elements | 943.5 | 282.5 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,400.0 | 3,400.0 | 3.35× faster |
| frombuffer.offset | 3 elements | 582.5 | 173.5 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,700.0 | 3.36× faster |
| Output reuse: clip | 8 × 3, float64 | 2,090.0 | 620.0 | 3.37× faster |
| broadcast arrays | 3 elements | 1,320.0 | 391.0 | 3.38× faster |
| diag | 32 elements | 1,462.5 | 432.5 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| random.rand | 3 elements | 683.0 | 201.5 | 3.39× faster |
| reshape | 3 elements | 821.0 | 242.0 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| isclose | 1,024 elements | 19,822.5 | 5,826.5 | 3.40× faster |
| frombuffer.offset | 1,024 elements | 583.5 | 171.0 | 3.41× faster |
| diff | 3 elements | 1,991.5 | 583.5 | 3.41× faster |
| Arguments: take clip | 512 × 3, float64 | 6,180.0 | 1,810.0 | 3.41× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,169.7 | 341.1 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 410.2 | 119.3 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,850.0 | 1,700.0 | 3.44× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,375.0 | 1,850.0 | 3.45× faster |
| linspace: endpoint=False | 512 samples | 4,965.0 | 1,440.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,400.0 | 3,300.0 | 3.45× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.0 | 630.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 4,100.0 | 3.46× faster |
| flatnonzero | 3 elements | 1,117.0 | 322.5 | 3.46× faster |
| Array method: sum | 1,024 elements | 923.9 | 266.6 | 3.47× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,565.0 | 740.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,100.0 | 3,200.0 | 3.47× faster |
| vstack | 1,024 elements | 3,367.5 | 967.5 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,550.0 | 3,600.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,450.0 | 1,850.0 | 3.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,000.0 | 860.0 | 3.49× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,710.0 | 490.0 | 3.49× faster |
| eye | 32 × 32 | 1,689.5 | 484.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,400.0 | 3,250.0 | 3.51× faster |
| isposinf | 1,024 elements | 3,266.5 | 930.5 | 3.51× faster |
| fliplr | 3 elements | 439.0 | 125.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,700.0 | 3,900.0 | 3.51× faster |
| vstack | 3 elements | 2,376.5 | 676.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| Output reuse: stack | 8 × 3, float64 | 2,510.0 | 710.0 | 3.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 1,400.0 | 3.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,950.0 | 1,400.0 | 3.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,440.0 | 690.0 | 3.54× faster |
| around | 1,024 elements | 1,599.0 | 452.0 | 3.54× faster |
| integer operator.add | 1,024 elements, int64 | 1,186.6 | 335.1 | 3.54× faster |
| distance | 1,024 elements | 2,892.1 | 816.0 | 3.54× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 932.9 | 263.1 | 3.55× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 200.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,800.0 | 3,600.0 | 3.56× faster |
| ptp | 1,024 elements | 2,879.0 | 809.5 | 3.56× faster |
| fliplr | 1,024 elements | 440.0 | 123.5 | 3.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 4,000.0 | 3.57× faster |
| Array method: min | 3 elements | 659.4 | 184.1 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 920.6 | 256.7 | 3.59× faster |
| Array method: max | 3 elements | 717.2 | 199.9 | 3.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,190.0 | 1,720.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,550.0 | 3,200.0 | 3.61× faster |
| cumsum | 1,024 elements | 4,252.0 | 1,174.5 | 3.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.5 | 105.0 | 3.62× faster |
| in-place left shift | 1,024 elements | 1,450.0 | 400.0 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,200.0 | 3,900.0 | 3.64× faster |
| divmod | 3 elements | 1,099.8 | 301.0 | 3.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,260.0 | 890.0 | 3.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,335.0 | 910.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,205.0 | 600.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 969.8 | 263.8 | 3.68× faster |
| 2D vector negation | pre-existing rows | 419.7 | 114.1 | 3.68× faster |
| 3D vector negation | pre-existing rows | 419.9 | 113.9 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 971.1 | 262.7 | 3.70× faster |
| moveaxis | 16 × 64 | 2,514.5 | 680.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 937.5 | 252.7 | 3.71× faster |
| allclose | 1,024 elements | 21,737.5 | 5,859.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 967.4 | 260.3 | 3.72× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 6,750.0 | 3.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,100.0 | 5,400.0 | 3.72× faster |
| Output reuse: sum | 512 × 3, float64 | 6,930.0 | 1,860.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,750.0 | 5,300.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 977.2 | 262.0 | 3.73× faster |
| moveaxis | 1 × 3 | 2,497.5 | 667.5 | 3.74× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,310.0 | 350.0 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,500.0 | 3,600.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 986.4 | 262.6 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 971.3 | 258.5 | 3.76× faster |
| expand dims | 1,024 elements | 1,617.0 | 430.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,011.3 | 268.8 | 3.76× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,735.0 | 460.0 | 3.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,760.0 | 1,785.0 | 3.79× faster |
| int64 | scalar 1,024 | 330.0 | 87.0 | 3.79× faster |
| round | 1,024 elements | 1,544.1 | 407.0 | 3.79× faster |
| intp | scalar 1,024 | 324.5 | 85.5 | 3.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 993.6 | 261.7 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,012.7 | 266.4 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,700.0 | 3,600.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 3,100.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,200.0 | 3.81× faster |
| stack | 1,024 elements | 3,027.9 | 793.8 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,400.0 | 3.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,790.0 | 730.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,008.8 | 263.9 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,800.0 | 3,600.0 | 3.83× faster |
| int64 | scalar 3 | 332.0 | 86.5 | 3.84× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,390.0 | 1,925.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,027.1 | 267.5 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 650.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,650.0 | 3.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,810.0 | 730.0 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 1,155.0 | 300.0 | 3.85× faster |
| unique: return index | 512 elements | 15,700.0 | 4,075.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,026.2 | 266.0 | 3.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 6,700.0 | 3.87× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,590.0 | 670.0 | 3.87× faster |
| cross | 1,024 × 3 | 26,016.0 | 6,727.8 | 3.87× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,930.0 | 1,790.0 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,032.9 | 265.9 | 3.88× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 5,300.0 | 3.89× faster |
| rollaxis | 16 × 64 | 724.5 | 186.0 | 3.90× faster |
| trace | 32 × 32 | 1,246.5 | 320.0 | 3.90× faster |
| Array protocol: iter | 3 int64 elements | 622.8 | 159.6 | 3.90× faster |
| eye | 2 × 2 | 1,448.0 | 371.0 | 3.90× faster |
| amin | 1,024 elements | 1,585.2 | 406.1 | 3.90× faster |
| Array method: any | 3 elements | 1,482.0 | 379.0 | 3.91× faster |
| clip | 1,024 elements | 2,750.9 | 703.3 | 3.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| rollaxis | 1 × 3 | 728.0 | 185.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| positive | 1,024 elements | 820.2 | 207.9 | 3.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,550.0 | 5,200.0 | 3.95× faster |
| Output reuse: take | 512 × 3, float64 | 5,860.0 | 1,480.0 | 3.96× faster |
| Array protocol: contains | 1,024 int64 elements | 2,149.9 | 542.5 | 3.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,295.0 | 1,080.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 5,050.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 410.0 | 4.00× faster |
| amax | 1,024 elements | 1,590.9 | 394.6 | 4.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,550.0 | 880.0 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,650.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,300.0 | 320.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as left operand | 753.0 | 184.2 | 4.09× faster |
| intp | scalar 3 | 344.0 | 84.0 | 4.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.0 | 1,040.0 | 4.10× faster |
| ravel multi index | 3 elements | 1,113.0 | 270.5 | 4.11× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,225.0 | 540.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,150.0 | 2,700.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,200.0 | 2,700.0 | 4.15× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,545.0 | 3,020.0 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 1,600.0 | 4.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 855.2 | 205.3 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,710.0 | 410.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,480.0 | 1,070.0 | 4.19× faster |
| meshgrid | two 32-element vectors | 13,356.5 | 3,187.0 | 4.19× faster |
| broadcast to | 3 elements | 2,362.5 | 561.5 | 4.21× faster |
| full | 3 elements | 809.5 | 192.0 | 4.22× faster |
| identity | 2 × 2 | 1,712.5 | 406.0 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,900.0 | 4.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,690.0 | 400.0 | 4.23× faster |
| ix  | 1,024 elements | 2,133.4 | 504.6 | 4.23× faster |
| take | 3 elements | 1,038.0 | 245.0 | 4.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,290.0 | 540.0 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 749.9 | 176.8 | 4.24× faster |
| identity | 32 × 32 | 2,248.0 | 529.5 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,950.0 | 1,400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| ix  | 3 elements | 2,081.4 | 487.7 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 761.3 | 178.2 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 757.2 | 177.2 | 4.27× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,560.0 | 365.0 | 4.27× faster |
| trace | 1 × 3 | 1,232.5 | 288.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 751.4 | 175.2 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 749.4 | 173.7 | 4.31× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,340.0 | 310.0 | 4.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,850.0 | 4.32× faster |
| degrees | 1,024 elements | 1,984.4 | 458.1 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,400.0 | 4,700.0 | 4.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,255.0 | 2,360.0 | 4.35× faster |
| expand dims | 3 elements | 1,514.0 | 348.0 | 4.35× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,540.0 | 1,040.0 | 4.37× faster |
| 2D vector subtraction | existing row, tuple as left operand | 774.1 | 177.1 | 4.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 793.3 | 180.8 | 4.39× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,950.0 | 5,900.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 793.0 | 180.1 | 4.40× faster |
| integer positive | 1,024 elements, int64 | 894.9 | 203.1 | 4.41× faster |
| 3D vector addition | existing row, tuple as left operand | 791.1 | 179.2 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D vector addition | existing row, tuple as right operand | 781.4 | 176.9 | 4.42× faster |
| rad2deg | 1,024 elements | 2,007.0 | 454.3 | 4.42× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,140.0 | 1,615.0 | 4.42× faster |
| 3D vector addition | existing row, tuple as right operand | 795.0 | 179.8 | 4.42× faster |
| 3D vector subtraction | existing row, tuple as right operand | 804.7 | 181.8 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 788.1 | 178.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 797.9 | 180.0 | 4.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,970.0 | 670.0 | 4.43× faster |
| determinant | 32 × 32 | 10,357.0 | 2,335.8 | 4.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 5,400.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,965.0 | 1,995.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| in-place bitwise and | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| full like | 3 elements | 1,138.0 | 252.5 | 4.51× faster |
| diff | 1,024 elements | 3,257.5 | 721.0 | 4.52× faster |
| integer true divide | 3 elements, int64 | 960.9 | 212.4 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| integer divide | 3 elements, int64 | 1,010.2 | 222.0 | 4.55× faster |
| searchsorted | 1,024 elements | 15,591.5 | 3,423.5 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,135.0 | 1,995.0 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 794.6 | 173.4 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,050.0 | 1,100.0 | 4.59× faster |
| stack | 3 elements | 2,323.4 | 505.1 | 4.60× faster |
| broadcast to | 1,024 elements | 2,415.0 | 525.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,480.0 | 1,620.0 | 4.62× faster |
| where | 3 elements | 956.1 | 206.9 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,450.0 | 1,610.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| linalg.det | 32 × 32 | 10,707.0 | 2,305.4 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,500.0 | 4.69× faster |
| Output reuse: var | 512 × 3, float64 | 27,340.0 | 5,815.0 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| vecdot | 3 elements | 839.5 | 178.0 | 4.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,120.0 | 660.0 | 4.73× faster |
| Output reuse: radians | 512 × 3, float64 | 2,625.0 | 555.0 | 4.73× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| broadcast shapes | 3 elements | 1,356.5 | 285.5 | 4.75× faster |
| Output reuse: std | 512 × 3, float64 | 28,620.0 | 6,020.0 | 4.75× faster |
| interp.unordered | 3 elements | 935.5 | 196.5 | 4.76× faster |
| Arguments: var correction | 512 × 3, float64 | 27,460.0 | 5,765.0 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| broadcast shapes | 1,024 elements | 1,356.0 | 284.0 | 4.77× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,060.0 | 430.0 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,370.0 | 700.0 | 4.81× faster |
| all | 1,024 elements | 3,316.6 | 687.3 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| full | 1,024 elements | 1,143.5 | 236.5 | 4.84× faster |
| outer | 1,024 elements | 16,950.5 | 3,501.5 | 4.84× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,800.0 | 4,700.0 | 4.85× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,105.0 | 5,785.0 | 4.86× faster |
| interp | 3 elements | 1,042.5 | 214.5 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 20,450.0 | 4,200.0 | 4.87× faster |
| integer operator.positive | 1,024 elements, int64 | 925.2 | 189.9 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| full like | 1,024 elements | 1,469.0 | 299.5 | 4.90× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 220.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,300.0 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,255.0 | 660.0 | 4.93× faster |
| matmul | 3 elements | 900.1 | 182.4 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,950.0 | 1,200.0 | 4.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,285.0 | 5,670.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.0 | 4,100.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,550.0 | 4,100.0 | 5.01× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,110.0 | 420.0 | 5.02× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 1,300.0 | 5.04× faster |
| Arguments: std correction | 512 × 3, float64 | 28,640.0 | 5,680.0 | 5.04× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,930.0 | 5,720.0 | 5.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 4,100.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,310.0 | 650.0 | 5.09× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,000.0 | 5,690.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,900.0 | 4,100.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,150.0 | 1,200.0 | 5.12× faster |
| hstack | 1,024 elements | 2,334.5 | 455.4 | 5.13× faster |
| searchsorted | 3 elements | 1,022.0 | 199.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.0 | 3,950.0 | 5.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| repeat | 3 elements | 1,055.0 | 202.5 | 5.21× faster |
| Array protocol: repr | 1,024 int64 elements | 31,721.0 | 6,051.8 | 5.24× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,150.0 | 410.0 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 550.0 | 5.27× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,150.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,850.0 | 1,100.0 | 5.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,255.0 | 1,740.0 | 5.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,960.0 | 2,240.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 950.0 | 5.37× faster |
| Arguments: unique equal nan | 512 elements | 13,980.0 | 2,600.0 | 5.38× faster |
| fabs | 1,024 elements | 2,697.5 | 501.5 | 5.38× faster |
| Array method: mean | 1,024 elements | 2,684.5 | 499.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,030.0 | 191.3 | 5.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,100.0 | 760.0 | 5.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,940.0 | 1,095.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,480.0 | 640.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| integer operator.matmul | 3 elements, int64 | 892.9 | 162.5 | 5.49× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,850.0 | 700.0 | 5.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,395.0 | 12,935.0 | 5.52× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,595.0 | 470.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| Output reuse: mean | 512 × 3, float64 | 10,045.0 | 1,805.0 | 5.57× faster |
| meshgrid | two 3-element vectors | 11,919.0 | 2,138.0 | 5.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,025.0 | 720.0 | 5.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,255.0 | 760.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 63,920.0 | 11,360.0 | 5.63× faster |
| array | 1,024 elements | 35,476.0 | 6,284.4 | 5.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| std | 1,024 elements | 12,248.5 | 2,163.0 | 5.66× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,725.0 | 11,780.0 | 5.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,770.0 | 12,660.0 | 5.67× faster |
| argmax | 3 elements | 1,077.5 | 188.5 | 5.72× faster |
| 2D vector cross product | pre-existing rows | 473.9 | 82.5 | 5.74× faster |
| repeat | 1,024 elements | 7,065.5 | 1,229.5 | 5.75× faster |
| argmin | 3 elements | 1,110.0 | 191.5 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| zeros like: dtype=bool | 8 elements | 1,160.0 | 200.0 | 5.80× faster |
| Array method: sum | 3 elements | 641.7 | 109.6 | 5.85× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,875.0 | 490.0 | 5.87× faster |
| Output reuse: prod | 512 × 3, float64 | 6,370.0 | 1,080.0 | 5.90× faster |
| sum | 1,024 elements | 1,676.3 | 283.0 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 1,320.0 | 222.5 | 5.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 710.0 | 6.04× faster |
| deg2rad | 1,024 elements | 1,979.4 | 327.4 | 6.05× faster |
| Array method: any | 1,024 elements | 2,480.5 | 410.0 | 6.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,600.0 | 6.06× faster |
| radians | 1,024 elements | 2,003.2 | 328.6 | 6.10× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,360.0 | 3,120.0 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| zeros like: dtype=bool | 512 elements | 1,260.0 | 200.0 | 6.30× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,160.0 | 1,130.0 | 6.34× faster |
| zeros like: dtype=int | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,440.0 | 1,010.0 | 6.38× faster |
| Output reuse: amin | 8 × 3, float64 | 2,180.0 | 340.0 | 6.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,285.0 | 980.0 | 6.41× faster |
| around | 3 elements | 1,165.0 | 181.5 | 6.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,820.0 | 280.0 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,370.0 | 210.0 | 6.52× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 330.0 | 6.55× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 180.0 | 6.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,900.0 | 2,880.0 | 6.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,400.0 | 3,550.0 | 6.59× faster |
| operator.matmul | 3 elements | 930.0 | 141.0 | 6.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,855.0 | 280.0 | 6.62× faster |
| zeros like: dtype=float | 512 elements | 1,400.0 | 210.0 | 6.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,140.0 | 470.0 | 6.68× faster |
| Array method: mean | 3 elements | 2,313.5 | 344.0 | 6.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,725.0 | 850.0 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Array method: all | 3 elements | 1,393.1 | 206.1 | 6.76× faster |
| ones | 1,024 elements | 1,209.5 | 178.4 | 6.78× faster |
| ravel multi index | 1,024 elements | 6,257.5 | 922.5 | 6.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,380.0 | 350.0 | 6.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,100.0 | 600.0 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,100.0 | 600.0 | 6.83× faster |
| nansum | 1,024 elements, finite/NaN | 10,224.5 | 1,486.5 | 6.88× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,170.0 | 4,665.0 | 6.90× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,275.0 | 470.0 | 6.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,675.0 | 670.0 | 6.98× faster |
| inner | 3 elements | 965.0 | 138.0 | 6.99× faster |
| argwhere | 1,024 elements | 7,243.4 | 1,024.3 | 7.07× faster |
| Arguments: unique options | 512 elements | 32,860.0 | 4,645.0 | 7.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,290.0 | 460.0 | 7.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,515.0 | 630.0 | 7.17× faster |
| ones like | 1,024 elements | 1,674.5 | 233.0 | 7.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 2,000.0 | 7.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,840.0 | 950.0 | 7.20× faster |
| indices | 2 × 2 | 2,575.5 | 355.5 | 7.24× faster |
| ones like | 3 elements | 1,337.0 | 184.5 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,975.0 | 270.0 | 7.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,310.0 | 450.0 | 7.36× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,625.0 | 220.0 | 7.39× faster |
| unique with inverse indices | 512 elements, int64, reversed | 25,900.0 | 3,500.0 | 7.40× faster |
| prod | 3 elements | 1,389.5 | 184.0 | 7.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,825.0 | 240.0 | 7.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,200.0 | 420.0 | 7.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,920.0 | 250.0 | 7.68× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 306,165.0 | 39,845.0 | 7.68× faster |
| zeros like | 1,024 elements | 1,468.7 | 190.9 | 7.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| diagflat | 32 elements | 4,555.0 | 588.5 | 7.74× faster |
| ones | 3 elements | 905.2 | 115.8 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,800.0 | 7.83× faster |
| mean | 1,024 elements | 3,049.0 | 387.0 | 7.88× faster |
| round | 3 elements | 1,090.7 | 137.9 | 7.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 180.0 | 7.94× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,675.0 | 575.0 | 8.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,570.0 | 190.0 | 8.26× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,640.0 | 560.0 | 8.29× faster |
| cumsum | 3 elements | 1,620.5 | 195.5 | 8.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| linspace | 1,024 elements | 6,014.2 | 721.0 | 8.34× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,935.0 | 590.0 | 8.36× faster |
| Arguments: interp period | 8 elements | 11,570.0 | 1,380.0 | 8.38× faster |
| hstack | 3 elements | 1,607.4 | 191.7 | 8.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,290.0 | 270.0 | 8.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,285.0 | 620.0 | 8.52× faster |
| unique: return index | 8 elements | 5,230.0 | 610.0 | 8.57× faster |
| Output reuse: all | 8 × 3, float64 | 2,060.0 | 240.0 | 8.58× faster |
| isneginf | 3 elements | 1,552.0 | 180.0 | 8.62× faster |
| dot | 3 elements | 676.7 | 77.9 | 8.69× faster |
| outer | 3 elements | 2,288.5 | 263.0 | 8.70× faster |
| random.uniform | 3 elements | 2,113.5 | 242.5 | 8.72× faster |
| linspace: dtype=int64 | 8 samples | 6,290.0 | 720.0 | 8.74× faster |
| diagflat | 3 elements | 4,044.5 | 461.5 | 8.76× faster |
| 3D vector dot product | pre-existing rows | 696.8 | 79.3 | 8.79× faster |
| zeros like | 3 elements | 1,134.6 | 128.6 | 8.82× faster |
| 2D vector dot product | pre-existing rows | 701.2 | 79.0 | 8.88× faster |
| clip | 3 elements | 2,086.5 | 234.7 | 8.89× faster |
| interp.periodic | 3 elements | 11,098.5 | 1,244.5 | 8.92× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,480.0 | 6,400.0 | 8.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,310.0 | 590.0 | 9.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,230.0 | 245.0 | 9.10× faster |
| linspace: dtype=float64 | 8 samples | 5,330.0 | 580.0 | 9.19× faster |
| tile | 1,024 elements | 3,395.0 | 367.5 | 9.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 52,530.0 | 5,685.0 | 9.24× faster |
| Output reuse: any | 8 × 3, float64 | 2,220.0 | 240.0 | 9.25× faster |
| any | 3 elements | 2,231.5 | 241.0 | 9.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.0 | 190.0 | 9.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,800.0 | 9.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,260.0 | 6,420.0 | 9.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,800.0 | 9.39× faster |
| ptp | 3 elements | 2,421.5 | 255.5 | 9.48× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,505.0 | 5,910.0 | 9.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,120.0 | 525.0 | 9.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,600.0 | 1,700.0 | 9.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,650.0 | 1,700.0 | 9.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,640.0 | 5,885.0 | 9.79× faster |
| amin | 3 elements | 1,300.6 | 131.8 | 9.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,045.0 | 5,940.0 | 9.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,245.0 | 2,030.0 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,105.0 | 210.0 | 10.02× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,085.0 | 5,780.0 | 10.05× faster |
| isposinf | 3 elements | 2,000.0 | 199.0 | 10.05× faster |
| amax | 3 elements | 1,341.6 | 132.9 | 10.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,020.0 | 200.0 | 10.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,705.0 | 5,610.0 | 10.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,995.0 | 1,930.0 | 10.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,090.0 | 1,920.0 | 10.46× faster |
| unique: axis=0, return counts | 512 × 2 | 220,055.0 | 20,895.0 | 10.53× faster |
| sum | 3 elements | 1,358.0 | 128.8 | 10.54× faster |
| Output reuse: all | 512 × 3, float64 | 9,500.0 | 895.0 | 10.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,310.0 | 500.0 | 10.62× faster |
| cumprod | 3 elements | 1,573.7 | 147.7 | 10.65× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| linspace: dtype=bool | 8 samples | 5,680.0 | 515.0 | 11.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,195.0 | 380.0 | 11.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,680.0 | 1,510.0 | 11.05× faster |
| unique: axis=0, return index | 512 × 2 | 235,205.0 | 21,135.0 | 11.13× faster |
| squared length | 3 elements | 768.0 | 69.0 | 11.13× faster |
| 3D vector squared length | pre-existing rows | 770.5 | 69.1 | 11.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,170.0 | 370.0 | 11.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 1,100.0 | 11.45× faster |
| 2D vector squared length | pre-existing rows | 785.9 | 67.9 | 11.57× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,440.0 | 210.0 | 11.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,950.0 | 1,100.0 | 11.77× faster |
| nansum | 3 elements, finite/NaN | 4,260.0 | 358.0 | 11.90× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,335.0 | 280.0 | 11.91× faster |
| linspace: endpoint=False | 8 samples | 4,530.0 | 380.0 | 11.92× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,345.0 | 280.0 | 11.95× faster |
| linspace: retstep=True | 8 samples | 4,910.0 | 410.0 | 11.98× faster |
| mean | 3 elements | 2,609.0 | 217.0 | 12.02× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 257,265.0 | 21,300.0 | 12.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,950.0 | 1,000.0 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 1,000.0 | 13.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 1,050.0 | 13.71× faster |
| unravel index | 1,024 elements | 15,396.5 | 1,109.0 | 13.88× faster |
| tile | 3 elements | 2,855.5 | 203.0 | 14.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,150.0 | 1,000.0 | 14.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| 3D vector length (norm) | pre-existing rows | 1,320.9 | 92.5 | 14.28× faster |
| linalg.norm | 3 elements | 1,332.8 | 92.6 | 14.39× faster |
| 2D vector length (norm) | pre-existing rows | 1,334.7 | 91.1 | 14.65× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,735.0 | 3,920.0 | 14.73× faster |
| squared distance | 3 elements | 1,284.9 | 86.8 | 14.80× faster |
| 2D vector distance | pre-existing rows | 1,964.5 | 132.5 | 14.83× faster |
| 3D vector squared distance | pre-existing rows | 1,294.0 | 87.2 | 14.84× faster |
| 3D vector distance | pre-existing rows | 2,002.3 | 134.7 | 14.86× faster |
| 2D vector squared distance | pre-existing rows | 1,256.2 | 84.4 | 14.88× faster |
| roll | 1,024 elements | 8,010.5 | 534.0 | 15.00× faster |
| all | 3 elements | 2,115.4 | 140.8 | 15.02× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 57,890.0 | 3,850.0 | 15.04× faster |
| argwhere | 3 elements | 2,288.5 | 148.4 | 15.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,075.0 | 3,810.0 | 15.51× faster |
| distance | 3 elements | 2,150.5 | 138.4 | 15.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,480.0 | 3,760.0 | 15.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,950.0 | 250.0 | 15.80× faster |
| any | 1,024 elements | 3,800.5 | 239.5 | 15.87× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,860.0 | 180.0 | 15.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,750.0 | 800.0 | 15.94× faster |
| determinant | 3 × 3 | 2,814.1 | 175.6 | 16.03× faster |
| linalg.det | 3 × 3 | 2,800.4 | 173.3 | 16.16× faster |
| Output reuse: mean | 8 × 3, float64 | 4,380.0 | 270.0 | 16.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,245.0 | 935.0 | 16.30× faster |
| roll | 3 elements | 7,194.5 | 436.0 | 16.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,350.0 | 200.0 | 16.75× faster |
| random.randint | 3 elements | 4,976.0 | 295.0 | 16.87× faster |
| Output reuse: any | 512 × 3, float64 | 9,350.0 | 530.0 | 17.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,350.0 | 700.0 | 17.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,400.0 | 700.0 | 17.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,500.0 | 700.0 | 17.86× faster |
| 3D vector normalization | pre-existing rows | 2,200.0 | 122.9 | 17.90× faster |
| normalize | 3 elements | 2,203.3 | 122.6 | 17.97× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,540.0 | 250.0 | 18.16× faster |
| Output reuse: var | 8 × 3, float64 | 10,420.0 | 570.0 | 18.28× faster |
| Output reuse: std | 8 × 3, float64 | 10,885.0 | 590.0 | 18.45× faster |
| 2D vector normalization | pre-existing rows | 2,254.1 | 120.9 | 18.64× faster |
| nanmax | 3 elements, finite/NaN | 2,902.0 | 155.0 | 18.72× faster |
| nanmin | 3 elements, finite/NaN | 3,026.5 | 160.0 | 18.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,450.0 | 700.0 | 19.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,600.0 | 700.0 | 19.43× faster |
| unique: return counts | 8 elements | 9,815.0 | 500.0 | 19.63× faster |
| linspace | 3 elements | 4,782.1 | 240.1 | 19.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,400.0 | 270.0 | 20.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,050.0 | 600.0 | 20.08× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,265.0 | 2,720.0 | 20.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 700.0 | 20.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,850.0 | 2,730.0 | 20.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,370.0 | 2,690.0 | 21.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,300.0 | 600.0 | 22.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,625.0 | 840.0 | 22.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,100.0 | 500.0 | 22.20× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,400.0 | 600.0 | 22.33× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,510.0 | 2,450.0 | 22.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,400.0 | 500.0 | 22.80× faster |
| Arguments: std correction | 8 × 3, float64 | 10,510.0 | 460.0 | 22.85× faster |
| Array protocol: contains | 3 int64 elements | 1,617.7 | 69.0 | 23.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,750.0 | 500.0 | 23.50× faster |
| Arguments: var correction | 8 × 3, float64 | 10,120.0 | 430.0 | 23.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,800.0 | 500.0 | 23.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 11,900.0 | 500.0 | 23.80× faster |
| Arguments: unique equal nan | 8 elements | 10,605.0 | 420.0 | 25.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,760.0 | 460.0 | 25.57× faster |
| Arguments: unique options | 8 elements | 20,040.0 | 760.0 | 26.37× faster |
| unique | 3 elements | 7,600.0 | 278.2 | 27.32× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,450.0 | 450.0 | 27.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,705.0 | 410.0 | 28.55× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,340.0 | 400.0 | 30.85× faster |
| isclose | 3 elements | 15,043.5 | 434.0 | 34.66× faster |
| std | 3 elements | 10,545.0 | 297.5 | 35.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,650.0 | 925.0 | 50.43× faster |
| unique: axis=0, return index | 8 × 2 | 32,020.0 | 620.0 | 51.65× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,065.0 | 890.0 | 55.13× faster |
| unique: axis=0, return counts | 8 × 2 | 38,460.0 | 630.0 | 61.05× faster |
| allclose | 3 elements | 17,010.5 | 266.0 | 63.95× faster |
| cross | 3 elements | 16,572.0 | 132.4 | 125.17× faster |
| 3D vector cross product | pre-existing rows | 17,287.0 | 131.3 | 131.66× faster |
| Array protocol: repr | 3 int64 elements | 20,727.0 | 100.6 | 206.03× faster |
| coplanar | 4 points | 22,590.5 | 74.5 | 303.23× faster |
| coplanar | 1,024 points | 1,413,978.5 | 2,195.0 | 644.18× faster |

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
