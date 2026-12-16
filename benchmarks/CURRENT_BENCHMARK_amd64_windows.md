# nvarray full benchmark (amd64, windows)

**2026-12-15 17:34 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1966/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.74× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,425.0 | 1,910.0 | 1.34× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 21,108.5 | 24,931.0 | 1.18× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,900.0 | 14,900.0 | 1.16× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,850.0 | 4,400.0 | 1.14× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,985.0 | 5,650.0 | 1.13× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 7,010.0 | 7,900.0 | 1.13× slower |
| divide **NumPy wins** | 1,024 elements | 1,083.8 | 1,204.9 | 1.11× slower |
| isfinite **NumPy wins** | 1,024 elements | 751.0 | 830.0 | 1.11× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,960.0 | 8,670.0 | 1.09× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 29,180.0 | 31,430.0 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 988.2 | 1,063.7 | 1.08× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,690.0 | 10,410.0 | 1.07× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 770.0 | 820.0 | 1.06× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 10,160.0 | 10,710.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,365.0 | 19,330.0 | 1.05× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 13,060.0 | 13,635.0 | 1.04× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,500.0 | 10,900.0 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,665.0 | 8,990.0 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 73,225.0 | 75,280.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 4,000.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 94.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 95.0 | 97.0 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,030.0 | 76,395.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 94.5 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,750.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.6 | 53.9 | 1.01× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,380.0 | 5,400.0 | 1.00× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,950.0 | 9,960.0 | 1.00× slower |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,350.0 | 9,350.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 4,550.0 | same speed |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.0 | 4,000.0 | same speed |
| divmod | 1,024 elements | 13,810.0 | 13,794.0 | 1.00× faster |
| arcsinh | 1,024 elements | 18,583.0 | 18,513.5 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,700.0 | 19,600.0 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 96.0 | 95.5 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,800.0 | 8,750.0 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,700.0 | 13,600.0 | 1.01× faster |
| less equal | 1,024 elements | 687.0 | 681.6 | 1.01× faster |
| random.rand | 1,024 elements | 6,898.0 | 6,836.5 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,450.0 | 4,400.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,900.0 | 18,600.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 101.3 | 99.3 | 1.02× faster |
| power | 1,024 elements | 18,554.0 | 18,149.0 | 1.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 4,300.0 | 1.02× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 3,700.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,600.0 | 1.03× faster |
| greater equal | 1,024 elements | 717.4 | 697.1 | 1.03× faster |
| greater | 1,024 elements | 691.1 | 670.2 | 1.03× faster |
| log1p | 1,024 elements | 7,981.5 | 7,693.0 | 1.04× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,317.5 | 24,372.0 | 1.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 3,800.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,400.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 2,300.0 | 1.04× faster |
| log | 1,024 elements | 5,998.5 | 5,730.5 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,750.0 | 9,300.0 | 1.05× faster |
| arctan2 | 1,024 elements | 13,250.5 | 12,616.0 | 1.05× faster |
| sin out | 512 elements | 3,240.0 | 3,080.0 | 1.05× faster |
| equal | 1,024 elements | 682.9 | 648.8 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 274.7 | 260.5 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 9,000.0 | 1.06× faster |
| log10 | 1,024 elements | 6,389.5 | 6,039.0 | 1.06× faster |
| logical not | 1,024 elements | 1,211.8 | 1,143.7 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 52.8 | 1.06× faster |
| sinh | 1,024 elements | 8,748.0 | 8,211.0 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 9,100.0 | 1.07× faster |
| integer divmod | 1,024 elements, int64 | 10,208.0 | 9,576.0 | 1.07× faster |
| less | 1,024 elements | 687.3 | 644.5 | 1.07× faster |
| not equal | 1,024 elements | 692.7 | 646.7 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,911.0 | 6,443.0 | 1.07× faster |
| arccos | 1,024 elements | 7,019.6 | 6,534.7 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 9,150.0 | 8,500.0 | 1.08× faster |
| vecdot | 1,024 elements | 865.0 | 802.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,700.0 | 1.08× faster |
| tan | 1,024 elements | 6,026.3 | 5,553.0 | 1.09× faster |
| exp | 1,024 elements | 6,276.5 | 5,780.5 | 1.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 405.0 | 1.09× faster |
| arctan | 1,024 elements | 6,083.0 | 5,579.5 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 660.0 | 1.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,125.0 | 75,260.0 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 760.0 | 1.09× faster |
| operator.divmod | 1,024 elements | 8,951.7 | 8,186.7 | 1.09× faster |
| pow | 1,024 elements | 18,532.0 | 16,729.0 | 1.11× faster |
| interp | 1,024 elements | 7,862.0 | 7,092.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,640.0 | 11,350.0 | 1.11× faster |
| Output reuse: divmod | 512 × 3, float64 | 26,050.0 | 23,385.0 | 1.11× faster |
| log2 | 1,024 elements | 11,008.5 | 9,882.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 336.2 | 301.6 | 1.11× faster |
| integer equal | 1,024 elements, int64 | 738.4 | 661.8 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,960.0 | 73,380.0 | 1.12× faster |
| Output reuse: sign | 512 × 3, float64 | 1,620.0 | 1,450.0 | 1.12× faster |
| hypot | 1,024 elements | 5,197.0 | 4,628.1 | 1.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 4,000.0 | 1.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 5,475.0 | 4,865.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,712.5 | 77,532.0 | 1.13× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 530.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 16,686.0 | 14,729.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,440.0 | 3,025.3 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,176.5 | 66,629.0 | 1.14× faster |
| Array method: tolist | 3 elements | 136.3 | 119.0 | 1.15× faster |
| cos | 1,024 elements | 4,339.0 | 3,780.7 | 1.15× faster |
| arcsin | 1,024 elements | 7,357.0 | 6,409.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,800.0 | 10,200.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 768.6 | 661.7 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,306.0 | 59,598.0 | 1.16× faster |
| Output reuse: less | 512 × 3, float64 | 1,060.0 | 910.0 | 1.16× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 600.0 | 1.17× faster |
| integer greater | 1,024 elements, int64 | 789.1 | 674.3 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 3,150.0 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,680.0 | 1,430.0 | 1.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,060.0 | 900.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 3,900.0 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 490.0 | 1.18× faster |
| integer less | 1,024 elements, int64 | 784.0 | 661.6 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,089.5 | 46,458.0 | 1.19× faster |
| Output reuse: power | 512 × 3, float64 | 30,800.0 | 25,915.0 | 1.19× faster |
| logical and | 1,024 elements | 1,600.2 | 1,344.8 | 1.19× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,985.0 | 18,450.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 232.5 | 195.0 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 730.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 797.5 | 661.0 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,645.0 | 11,280.0 | 1.21× faster |
| integer greater equal | 1,024 elements, int64 | 800.7 | 661.4 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,855.0 | 11,405.0 | 1.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: greater | 512 × 3, float64 | 1,040.0 | 850.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 3,500.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| copysign | 1,024 elements | 2,838.5 | 2,298.0 | 1.24× faster |
| sin | 1,024 elements | 4,524.6 | 3,658.0 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 420.0 | 1.24× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 4,600.0 | 1.24× faster |
| Array method: transpose | 3 elements | 240.5 | 194.0 | 1.24× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 410.0 | 1.24× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 450.0 | 1.24× faster |
| Output reuse: equal | 512 × 3, float64 | 1,040.0 | 835.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,405.0 | 1,120.0 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 213.0 | 169.0 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,200.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,400.0 | 16,850.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 3,700.0 | 1.27× faster |
| floor divide | 1,024 elements | 14,694.0 | 11,562.5 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 4,800.0 | 1.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 4,800.0 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,900.0 | 17,200.0 | 1.27× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 455.0 | 1.27× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 430.0 | 1.28× faster |
| integer floor divide | 1,024 elements, int64 | 7,895.3 | 6,167.4 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 7,400.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,700.0 | 16,900.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,800.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,250.0 | 3,300.0 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 837.1 | 649.7 | 1.29× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,940.0 | 18,580.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,100.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 12,400.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 7,200.0 | 1.29× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 410.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 17,200.0 | 1.30× faster |
| integer operator.equal | 1,024 elements, int64 | 834.5 | 643.5 | 1.30× faster |
| Output reuse: rint | 512 × 3, float64 | 870.0 | 670.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,750.0 | 16,700.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,650.0 | 7,400.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 17,400.0 | 1.30× faster |
| bincount | 1,024 elements | 1,609.5 | 1,233.0 | 1.31× faster |
| random.uniform | 1,024 elements | 9,065.5 | 6,925.0 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,000.0 | 16,800.0 | 1.31× faster |
| Output reuse: log2 | 512 × 3, float64 | 19,335.0 | 14,760.0 | 1.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,730.0 | 2,840.0 | 1.31× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,530.0 | 6,480.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,250.0 | 16,900.0 | 1.32× faster |
| isinf | 1,024 elements | 748.0 | 566.5 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,050.0 | 2,300.0 | 1.33× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,800.0 | 2,110.0 | 1.33× faster |
| count nonzero | 1,024 elements | 1,062.5 | 800.0 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 890.0 | 670.0 | 1.33× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,265.0 | 1,705.0 | 1.33× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,025.0 | 770.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 4,800.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,200.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,200.0 | 1.33× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,070.0 | 5,290.0 | 1.34× faster |
| integer operator.less | 1,024 elements, int64 | 901.1 | 673.7 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.0 | 132.0 | 1.34× faster |
| Output reuse: floor | 512 × 3, float64 | 900.0 | 670.0 | 1.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,200.0 | 1.34× faster |
| maximum | 1,024 elements | 870.5 | 645.3 | 1.35× faster |
| Output reuse: square | 8 × 3, float64 | 405.0 | 300.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 7,100.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,800.0 | 12,400.0 | 1.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,850.0 | 1,365.0 | 1.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 882.6 | 651.0 | 1.36× faster |
| fmax | 1,024 elements | 892.5 | 654.5 | 1.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 920.7 | 675.1 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 7,400.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 7,400.0 | 1.36× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,040.0 | 760.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 400.0 | 1.38× faster |
| fmin.different | 1,024 elements | 846.0 | 614.5 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,175.0 | 850.0 | 1.38× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,360.0 | 3,145.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,400.0 | 7,500.0 | 1.39× faster |
| integer operator.greater | 1,024 elements, int64 | 934.0 | 673.5 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,400.0 | 7,400.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| float64 | scalar 1,024 | 131.0 | 93.0 | 1.41× faster |
| fmin | 1,024 elements | 927.0 | 657.5 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 3,900.0 | 1.41× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,080.0 | 18,460.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,827.3 | 6,239.7 | 1.41× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 18,250.0 | 12,900.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,550.0 | 1,800.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,400.0 | 1.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,620.0 | 4,670.0 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 380.0 | 1.42× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,500.0 | 13,000.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,805.0 | 4,780.0 | 1.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| minimum | 1,024 elements | 809.6 | 568.1 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,155.0 | 810.0 | 1.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,850.0 | 3,400.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 4,900.0 | 1.43× faster |
| float64 | scalar 3 | 126.5 | 88.5 | 1.43× faster |
| Array method: reshape | 1,024 elements | 212.2 | 148.1 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,720.0 | 1,200.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 12,400.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,200.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,400.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 12,600.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 690.7 | 476.7 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| pow | 3 elements | 471.9 | 323.8 | 1.46× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 295.0 | 1.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,800.0 | 1,230.0 | 1.46× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 4,600.0 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,650.0 | 1,120.0 | 1.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,850.0 | 12,100.0 | 1.48× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,285.0 | 870.0 | 1.48× faster |
| sqrt | 1,024 elements | 1,111.5 | 752.4 | 1.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,810.0 | 1,900.0 | 1.48× faster |
| power | 3 elements | 471.6 | 318.7 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,120.0 | 755.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,000.0 | 12,800.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 760.0 | 510.0 | 1.49× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,800.0 | 11,900.0 | 1.50× faster |
| random.seed | seed value | 1,395.5 | 932.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,050.0 | 13,300.0 | 1.51× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 12,600.0 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 12,000.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,900.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,600.0 | 12,900.0 | 1.52× faster |
| sqrt out | 512 elements | 760.0 | 500.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 13,450.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,800.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 570.0 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 792.5 | 518.9 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 11,650.0 | 1.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 850.0 | 1.53× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 660.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,475.0 | 19,200.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,950.0 | 1,920.0 | 1.54× faster |
| trunc | 1,024 elements | 763.5 | 496.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,400.0 | 1.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,700.0 | 12,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| remainder | 3 elements | 465.0 | 300.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 3,000.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,500.0 | 12,500.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 3,300.0 | 1.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 12,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,450.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| ceil | 1,024 elements | 729.0 | 465.1 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 727.8 | 463.6 | 1.57× faster |
| right shift | 1,024 elements | 1,876.2 | 1,194.8 | 1.57× faster |
| random.randint | 1,024 elements | 11,747.5 | 7,476.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| operator.right shift | 1,024 elements | 2,152.6 | 1,367.8 | 1.57× faster |
| iterable | 3 elements | 139.5 | 88.5 | 1.58× faster |
| mod | 3 elements | 447.5 | 283.8 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.0 | 3,200.0 | 1.58× faster |
| isnan | 1,024 elements | 735.0 | 465.5 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 4,400.0 | 1.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,800.0 | 15,700.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 1,550.0 | 980.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,150.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,400.0 | 1.59× faster |
| fromiter | 1,024 elements | 17,302.5 | 10,887.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,400.0 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Array method: reshape | 3 elements | 213.1 | 133.0 | 1.60× faster |
| Arguments: fromiter count | 512 Python integers | 9,160.0 | 5,710.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 826.3 | 514.2 | 1.61× faster |
| iterable | 1,024 elements | 141.5 | 88.0 | 1.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,950.0 | 12,400.0 | 1.61× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,350.0 | 12,600.0 | 1.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 760.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 316.0 | 195.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| subtract | 3 elements | 411.1 | 253.4 | 1.62× faster |
| atleast 1d | 3 elements | 316.0 | 194.5 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,350.0 | 15,600.0 | 1.62× faster |
| Array method: ravel | 3 elements | 147.7 | 90.8 | 1.63× faster |
| arange | 1,024 elements | 786.0 | 483.1 | 1.63× faster |
| add | 3 elements | 411.0 | 252.4 | 1.63× faster |
| Array method: prod | 1,024 elements | 1,828.5 | 1,122.5 | 1.63× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 720.0 | 440.0 | 1.64× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,816.1 | 2,331.6 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,650.0 | 3,450.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,900.0 | 15,200.0 | 1.64× faster |
| round.decimals | 1,024 elements | 3,968.5 | 2,422.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 3,200.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 335.0 | 1.64× faster |
| bitwise or | 1,024 elements | 1,073.2 | 652.5 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| around.decimals | 1,024 elements | 4,021.5 | 2,443.0 | 1.65× faster |
| flip | 1,024 elements | 472.5 | 287.0 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,178.8 | 2,535.9 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,900.0 | 15,700.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,300.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| multiply | 3 elements | 418.0 | 252.5 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,350.0 | 13,500.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 15,800.0 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 239.0 | 144.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,900.0 | 14,950.0 | 1.67× faster |
| rint | 1,024 elements | 775.5 | 465.5 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| flip | 3 elements | 479.0 | 287.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 13,400.0 | 1.67× faster |
| Array method: ravel | 1,024 elements | 149.6 | 89.4 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 460.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,950.0 | 14,900.0 | 1.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,000.0 | 16,100.0 | 1.68× faster |
| signbit | 1,024 elements | 727.0 | 433.5 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,900.0 | 14,800.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 244.5 | 145.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,600.0 | 12,800.0 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 480.0 | 1.69× faster |
| logical or | 1,024 elements | 1,604.2 | 948.8 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 1,800.0 | 1.69× faster |
| multiply | 1,024 elements | 762.7 | 450.1 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,700.0 | 12,800.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,500.0 | 10,900.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 410.0 | 240.0 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,200.0 | 15,300.0 | 1.71× faster |
| floor | 1,024 elements | 732.4 | 426.3 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,450.0 | 13,050.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,200.0 | 11,150.0 | 1.72× faster |
| fabs | 3 elements | 424.5 | 246.5 | 1.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| nvarray | 3 elements | 193.0 | 112.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 10,850.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,900.0 | 12,700.0 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,478.8 | 4,334.4 | 1.73× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 1,140.0 | 660.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 23,500.0 | 13,600.0 | 1.73× faster |
| subtract | 1,024 elements | 780.9 | 451.8 | 1.73× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,660.0 | 960.0 | 1.73× faster |
| Output reuse: round | 512 × 3, float64 | 1,765.0 | 1,020.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,950.0 | 10,900.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,600.0 | 1.74× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 460.0 | 1.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,605.0 | 3,790.0 | 1.74× faster |
| divide | 3 elements | 397.4 | 227.9 | 1.74× faster |
| floor divide | 3 elements | 447.9 | 256.2 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,100.0 | 13,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| add | 1,024 elements | 759.4 | 433.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| zeros | 3 elements | 185.0 | 104.9 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,950.0 | 13,000.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| frombuffer | 3 elements | 262.5 | 148.5 | 1.77× faster |
| Output reuse: sign | 8 × 3, float64 | 425.0 | 240.0 | 1.77× faster |
| diagonal | 1 × 3 | 723.5 | 407.5 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 870.0 | 490.0 | 1.78× faster |
| copysign | 3 elements | 440.5 | 248.0 | 1.78× faster |
| frombuffer | 1,024 elements | 263.0 | 148.0 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 2,551.0 | 1,435.3 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 3,600.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,805.0 | 16,200.0 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 550.0 | 1.78× faster |
| sign | 1,024 elements | 1,853.8 | 1,039.5 | 1.78× faster |
| fmin | 3 elements | 470.5 | 263.5 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,930.0 | 16,165.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| diagonal | 32 × 32 | 755.5 | 421.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,950.0 | 2,200.0 | 1.80× faster |
| empty | 1,024 elements | 230.8 | 128.3 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,300.0 | 4,600.0 | 1.80× faster |
| normalize | 1,024 elements | 3,184.3 | 1,763.7 | 1.81× faster |
| Output reuse: invert | 512 × 3, int64 | 1,300.0 | 720.0 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,577.8 | 1,426.6 | 1.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,853.2 | 1,578.5 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| empty | 3 elements | 183.5 | 101.2 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 473.2 | 260.7 | 1.82× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 600.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,750.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,155.0 | 635.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| negative | 1,024 elements | 682.6 | 374.7 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,650.0 | 2,550.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 260.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,900.0 | 1.83× faster |
| 3D vector addition | pre-existing rows | 473.8 | 259.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 3,095.0 | 1,690.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,031.8 | 563.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 880.0 | 480.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,450.0 | 4,600.0 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 3,737.9 | 2,034.4 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| abs | 1,024 elements | 721.2 | 391.9 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| var | 1,024 elements | 11,808.5 | 6,393.5 | 1.85× faster |
| size | 3 elements | 249.5 | 135.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 472.3 | 255.3 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| true divide | 3 elements | 406.0 | 218.4 | 1.86× faster |
| fromiter | 3 elements | 618.5 | 332.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,325.0 | 7,135.0 | 1.87× faster |
| concatenate | 3 elements | 806.0 | 431.5 | 1.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,740.0 | 14,840.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,320.0 | 1,240.0 | 1.87× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| size | 1,024 elements | 250.5 | 133.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| absolute | 1,024 elements | 732.6 | 389.3 | 1.88× faster |
| integer absolute | 1,024 elements, int64 | 1,062.7 | 564.2 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,600.0 | 1.88× faster |
| unique | 1,024 elements | 13,312.0 | 7,059.0 | 1.89× faster |
| operator.left shift | 1,024 elements | 1,751.8 | 928.9 | 1.89× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,455.0 | 2,360.0 | 1.89× faster |
| zeros | 1,024 elements | 326.5 | 172.9 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| trunc | 3 elements | 426.0 | 225.5 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 3,700.0 | 1.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,450.0 | 15,550.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,215.0 | 6,975.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 26,000.0 | 13,700.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,000.0 | 1.90× faster |
| bitwise and | 1,024 elements | 1,010.3 | 530.7 | 1.90× faster |
| square | 3 elements | 433.5 | 227.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 215.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 5,400.0 | 1.91× faster |
| Array method: min | 1,024 elements | 891.1 | 466.9 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,555.0 | 14,905.0 | 1.92× faster |
| empty like | 3 elements | 330.5 | 172.5 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| ndim | 1,024 elements | 210.0 | 109.5 | 1.92× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,068.6 | 556.6 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 250.0 | 1.92× faster |
| fmax | 3 elements | 469.0 | 244.0 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,950.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 493.2 | 256.4 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,040.0 | 1,580.0 | 1.92× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,270.0 | 660.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,700.0 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,306.0 | 675.7 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| arcsinh | 3 elements | 414.0 | 214.0 | 1.93× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,686.2 | 4,487.4 | 1.94× faster |
| logical xor | 1,024 elements | 2,611.2 | 1,347.2 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 3,300.0 | 1.94× faster |
| isscalar | 3 elements | 648.5 | 334.0 | 1.94× faster |
| isscalar | 1,024 elements | 634.0 | 326.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 1,000.0 | 1.95× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,790.0 | 1,940.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 725.0 | 370.0 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,500.0 | 1.96× faster |
| squeeze | 1 × 3 | 387.5 | 197.5 | 1.96× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.0 | 580.0 | 1.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,950.0 | 1,500.0 | 1.97× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 478.2 | 242.9 | 1.97× faster |
| log2 | 3 elements | 478.5 | 243.0 | 1.97× faster |
| integer power | 3 elements, int64 | 426.8 | 216.4 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,350.0 | 2,200.0 | 1.98× faster |
| in-place mod | 1,024 elements | 8,700.0 | 4,400.0 | 1.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 28,900.0 | 14,600.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,150.0 | 2,600.0 | 1.98× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,150.0 | 580.0 | 1.98× faster |
| remainder | 1,024 elements | 14,921.5 | 7,511.6 | 1.99× faster |
| nvarray | 1,024 elements | 333.5 | 167.5 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 480.1 | 240.9 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 950.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,000.0 | 3,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 380.0 | 2.00× faster |
| Array method: max | 1,024 elements | 954.8 | 476.1 | 2.01× faster |
| mod | 1,024 elements | 14,441.0 | 7,169.1 | 2.01× faster |
| matmul | 1,024 elements | 1,050.8 | 518.9 | 2.03× faster |
| left shift | 1,024 elements | 1,575.7 | 777.4 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,700.0 | 2.03× faster |
| integer mod | 1,024 elements, int64 | 8,562.3 | 4,222.7 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,800.0 | 2.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,800.0 | 15,650.0 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,990.0 | 2,450.0 | 2.04× faster |
| ndim | 3 elements | 220.0 | 108.0 | 2.04× faster |
| integer pow | 1,024 elements, int64 | 2,474.8 | 1,214.8 | 2.04× faster |
| linalg.norm | 1,024 elements | 1,715.8 | 841.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| interp.periodic | 1,024 elements | 51,517.5 | 25,265.5 | 2.04× faster |
| array | 3 elements | 373.2 | 183.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,800.0 | 8,700.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,050.0 | 2.05× faster |
| logical xor | 3 elements | 429.4 | 209.2 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 2,471.3 | 1,202.9 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| bitwise xor | 1,024 elements | 1,098.5 | 532.6 | 2.06× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 315.0 | 2.06× faster |
| atleast 2d | 3 elements | 592.0 | 286.5 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,550.0 | 2,200.0 | 2.07× faster |
| var | 3 elements | 10,123.0 | 4,890.0 | 2.07× faster |
| fmin.different | 3 elements | 426.5 | 206.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| Arguments: bincount weights | 8 elements | 580.0 | 280.0 | 2.07× faster |
| atleast 2d | 1,024 elements | 591.5 | 285.5 | 2.07× faster |
| Array method: flatten | 3 elements | 270.8 | 130.7 | 2.07× faster |
| Array method: copy | 3 elements | 277.2 | 133.6 | 2.07× faster |
| expm1 | 3 elements | 464.5 | 223.0 | 2.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 29,800.0 | 14,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| arctan | 3 elements | 410.0 | 195.5 | 2.10× faster |
| logical or | 3 elements | 434.0 | 206.9 | 2.10× faster |
| rint | 3 elements | 416.5 | 198.5 | 2.10× faster |
| sinh | 3 elements | 442.0 | 210.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: take | 8 × 3, float64 | 2,080.0 | 990.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,250.0 | 8,200.0 | 2.10× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 380.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,800.0 | 2.11× faster |
| arcsin | 3 elements | 467.5 | 221.5 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| log | 3 elements | 438.5 | 207.5 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 305.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,600.0 | 12,000.0 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,000.0 | 2.13× faster |
| concatenate | 1,024 elements | 1,393.5 | 653.0 | 2.13× faster |
| exp | 3 elements | 456.0 | 213.5 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,895.0 | 2,760.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,223.6 | 571.6 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 3,100.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| log1p | 3 elements | 474.5 | 221.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,400.0 | 8,100.0 | 2.15× faster |
| degrees | 3 elements | 373.2 | 173.6 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| bitwise not | 1,024 elements | 990.4 | 459.8 | 2.15× faster |
| rad2deg | 3 elements | 377.9 | 175.3 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,050.0 | 950.0 | 2.16× faster |
| deg2rad | 3 elements | 384.1 | 177.8 | 2.16× faster |
| radians | 3 elements | 371.2 | 171.8 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 2,800.0 | 2.16× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 2,615.0 | 1,210.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,700.0 | 3,100.0 | 2.16× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,680.0 | 1,240.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,850.0 | 2.16× faster |
| invert | 1,024 elements | 1,002.3 | 463.1 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| square | 1,024 elements | 779.0 | 359.0 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,650.0 | 760.0 | 2.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 700.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 433.2 | 198.9 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,700.0 | 2.19× faster |
| bitwise invert | 1,024 elements | 1,033.5 | 472.8 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 469.0 | 214.1 | 2.19× faster |
| integer multiply | 1,024 elements, int64 | 1,109.1 | 505.5 | 2.19× faster |
| where(condition): 2d | 512 × 2 | 6,350.0 | 2,890.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| log10 | 3 elements | 463.0 | 210.0 | 2.20× faster |
| integer power | 1,024 elements, int64 | 2,686.9 | 1,218.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,800.0 | 8,500.0 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,550.0 | 700.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,650.0 | 11,100.0 | 2.22× faster |
| integer remainder | 1,024 elements, int64 | 9,287.2 | 4,179.3 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,450.0 | 11,450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,900.0 | 11,200.0 | 2.22× faster |
| arctan2 | 3 elements | 446.9 | 200.9 | 2.22× faster |
| array split | 1,024 elements | 6,782.0 | 3,044.0 | 2.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,800.0 | 11,100.0 | 2.23× faster |
| sqrt out | 8 elements | 380.0 | 170.0 | 2.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,320.0 | 590.0 | 2.24× faster |
| bincount | 3 elements | 463.5 | 206.5 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,850.0 | 11,500.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| argmax | 1,024 elements | 1,349.0 | 597.5 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 993.1 | 438.3 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,700.0 | 10,900.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less | 3 elements, int64 | 420.7 | 185.4 | 2.27× faster |
| greater equal | 3 elements | 439.4 | 193.1 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer less equal | 3 elements, int64 | 425.0 | 186.3 | 2.28× faster |
| integer not equal | 3 elements, int64 | 422.4 | 185.1 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 422.7 | 184.5 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 745.0 | 2.30× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,470.0 | 640.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,400.0 | 11,050.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| cumprod | 1,024 elements | 4,990.9 | 2,169.2 | 2.30× faster |
| maximum | 3 elements | 443.0 | 192.5 | 2.30× faster |
| integer remainder | 3 elements, int64 | 448.2 | 194.6 | 2.30× faster |
| greater | 3 elements | 420.3 | 182.3 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 650.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 424.2 | 183.7 | 2.31× faster |
| equal | 3 elements | 423.9 | 183.5 | 2.31× faster |
| operator.matmul | 1,024 elements | 1,053.5 | 456.0 | 2.31× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| left shift | 3 elements | 405.3 | 175.0 | 2.32× faster |
| integer mod | 3 elements, int64 | 464.8 | 200.6 | 2.32× faster |
| right shift | 3 elements | 409.9 | 176.9 | 2.32× faster |
| operator.xor | 1,024 elements | 1,365.1 | 589.0 | 2.32× faster |
| not equal | 3 elements | 423.3 | 182.6 | 2.32× faster |
| prod | 1,024 elements | 2,882.5 | 1,238.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 431.3 | 185.2 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,300.0 | 2,700.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,950.0 | 835.0 | 2.34× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,720.0 | 2,020.0 | 2.34× faster |
| logical and | 3 elements | 437.9 | 187.3 | 2.34× faster |
| less equal | 3 elements | 424.8 | 181.6 | 2.34× faster |
| less | 3 elements | 424.8 | 181.1 | 2.35× faster |
| bitwise or | 3 elements | 411.1 | 174.8 | 2.35× faster |
| signbit | 3 elements | 450.5 | 191.5 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| bitwise xor | 3 elements | 407.8 | 173.1 | 2.36× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,560.0 | 2,780.0 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 1,081.2 | 457.7 | 2.36× faster |
| bitwise and | 3 elements | 409.7 | 173.4 | 2.36× faster |
| isfinite | 3 elements | 438.5 | 185.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| dot | 1,024 elements | 937.4 | 395.7 | 2.37× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,080.0 | 4,240.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,930.0 | 10,480.0 | 2.38× faster |
| Array protocol: pickle | 3 int64 elements | 7,200.0 | 3,024.2 | 2.38× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,357.7 | 569.3 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| integer add | 3 elements, int64 | 411.9 | 171.9 | 2.40× faster |
| split | 1,024 elements | 7,416.0 | 3,093.0 | 2.40× faster |
| isnan | 3 elements | 446.0 | 186.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,660.0 | 690.0 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 474.5 | 196.8 | 2.41× faster |
| floor | 3 elements | 386.0 | 159.7 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| column stack | 1,024 elements | 3,643.5 | 1,504.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| isinf | 3 elements | 450.0 | 185.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 2,300.0 | 2.43× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 390.0 | 2.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 33,710.0 | 13,800.0 | 2.44× faster |
| Array method: astype | 3 elements | 368.3 | 150.7 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| integer multiply | 3 elements, int64 | 417.7 | 170.8 | 2.45× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 425.0 | 2.45× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,640.0 | 670.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,100.0 | 5,350.0 | 2.45× faster |
| integer subtract | 3 elements, int64 | 412.4 | 168.3 | 2.45× faster |
| squared length | 1,024 elements | 897.6 | 364.7 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| ceil | 3 elements | 401.1 | 162.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,800.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 2,200.0 | 2.48× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 800.0 | 2.49× faster |
| arange | 3 elements | 439.6 | 176.2 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,250.0 | 500.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 240.0 | 2.50× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,600.0 | 640.0 | 2.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,290.0 | 1,310.0 | 2.51× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 419.5 | 167.0 | 2.51× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,580.0 | 1,425.0 | 2.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,660.0 | 660.0 | 2.52× faster |
| operator.floordiv | 3 elements | 482.6 | 191.8 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,700.0 | 2.52× faster |
| array split | 3 elements | 6,017.5 | 2,389.0 | 2.52× faster |
| Arguments: searchsorted right | 512 elements | 1,110.0 | 440.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| Array method: flatten | 1,024 elements | 499.4 | 197.7 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 2,850.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 735.0 | 290.0 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| squeeze | 1 × 16 × 64 | 396.0 | 155.5 | 2.55× faster |
| squared distance | 1,024 elements | 1,928.2 | 757.1 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| transpose | 16 × 64 | 403.0 | 158.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| integer divmod | 3 elements, int64 | 1,166.9 | 455.1 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,750.0 | 2.57× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,050.0 | 1,575.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 518.0 | 201.4 | 2.57× faster |
| Output reuse: fmax | 8 × 3, float64 | 695.0 | 270.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,550.0 | 600.0 | 2.58× faster |
| copy | 3 elements | 557.0 | 215.5 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,900.0 | 4,600.0 | 2.59× faster |
| Output reuse: stack | 512 × 3, float64 | 10,070.0 | 3,885.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,700.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,000.0 | 2,700.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,600.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 675.0 | 260.0 | 2.60× faster |
| hypot | 3 elements | 429.4 | 165.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| arccos | 3 elements | 426.2 | 163.8 | 2.60× faster |
| inner | 1,024 elements | 1,100.0 | 422.0 | 2.61× faster |
| indices | 32 × 32 | 3,944.5 | 1,511.5 | 2.61× faster |
| Array method: copy | 1,024 elements | 515.2 | 197.4 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| logical not | 3 elements | 374.6 | 143.3 | 2.61× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,065.0 | 1,550.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: interp period | 512 elements | 21,150.0 | 8,040.0 | 2.63× faster |
| integer pow | 3 elements, int64 | 570.7 | 216.7 | 2.63× faster |
| split | 3 elements | 6,578.5 | 2,496.0 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 1,160.0 | 440.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,800.0 | 2.64× faster |
| around.decimals | 3 elements | 2,657.5 | 1,007.0 | 2.64× faster |
| transpose | 1 × 3 | 406.0 | 153.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 2,300.0 | 2.65× faster |
| tan | 3 elements | 381.9 | 143.5 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 61,500.0 | 23,000.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| nanmin | 1,024 elements, finite/NaN | 3,405.0 | 1,270.5 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,750.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,310.0 | 855.0 | 2.70× faster |
| invert | 3 elements | 376.8 | 139.2 | 2.71× faster |
| round.decimals | 3 elements | 2,610.5 | 964.0 | 2.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 62,600.0 | 23,100.0 | 2.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 380.0 | 2.71× faster |
| integer positive | 3 elements, int64 | 381.3 | 140.5 | 2.71× faster |
| bitwise invert | 3 elements | 383.0 | 141.1 | 2.71× faster |
| minimum | 3 elements | 466.5 | 171.8 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,950.0 | 2.72× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,848.0 | 12,075.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| shape | 1,024 elements | 246.5 | 90.5 | 2.72× faster |
| Array protocol: iter | 1,024 int64 elements | 32,260.0 | 11,841.0 | 2.72× faster |
| positive | 3 elements | 377.1 | 138.3 | 2.73× faster |
| nonzero | 3 elements | 604.0 | 221.0 | 2.73× faster |
| bitwise not | 3 elements | 386.5 | 141.3 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| cos | 3 elements | 394.6 | 144.0 | 2.74× faster |
| 2D vector absolute value | pre-existing rows | 414.4 | 151.0 | 2.74× faster |
| nanmax | 1,024 elements, finite/NaN | 3,442.5 | 1,253.5 | 2.75× faster |
| integer negative | 3 elements, int64 | 391.0 | 142.3 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,200.0 | 4,800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| shape | 3 elements | 246.5 | 89.5 | 2.75× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,398.3 | 507.5 | 2.76× faster |
| operator.right shift | 3 elements | 506.1 | 183.2 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,250.0 | 1,900.0 | 2.76× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 720.0 | 260.0 | 2.77× faster |
| unravel index | 3 elements | 910.5 | 328.5 | 2.77× faster |
| operator.xor | 3 elements | 508.9 | 183.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,300.0 | 2.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,030.0 | 370.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.equal | 3 elements, int64 | 483.0 | 173.1 | 2.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| interp.unordered | 1,024 elements | 39,805.5 | 14,197.5 | 2.80× faster |
| Output reuse: less | 8 × 3, float64 | 675.0 | 240.0 | 2.81× faster |
| Output reuse: amin | 512 × 3, float64 | 17,300.0 | 6,140.0 | 2.82× faster |
| integer absolute | 3 elements, int64 | 386.7 | 137.0 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 470.7 | 166.5 | 2.83× faster |
| integer operator.multiply | 3 elements, int64 | 467.9 | 165.2 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,600.0 | 4,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| integer abs | 3 elements, int64 | 388.0 | 136.8 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 476.5 | 168.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 235.0 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| integer maximum | 3 elements, int64 | 427.7 | 149.6 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 489.6 | 171.2 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 492.6 | 171.7 | 2.87× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,960.0 | 1,030.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, reversed | 19,000.0 | 6,600.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 494.0 | 171.3 | 2.88× faster |
| count nonzero | 3 elements | 332.0 | 115.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 518.3 | 179.5 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| operator.divmod | 3 elements | 1,294.3 | 448.0 | 2.89× faster |
| result type | 3 elements | 232.9 | 80.6 | 2.89× faster |
| integer minimum | 3 elements, int64 | 437.2 | 151.2 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 493.1 | 170.0 | 2.90× faster |
| sign | 3 elements | 470.6 | 162.1 | 2.90× faster |
| result type | 1,024 elements | 232.8 | 80.1 | 2.91× faster |
| 3D vector absolute value | pre-existing rows | 413.3 | 142.1 | 2.91× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| integer operator.subtract | 3 elements, int64 | 469.5 | 160.9 | 2.92× faster |
| operator.left shift | 3 elements | 505.1 | 172.8 | 2.92× faster |
| Array method: prod | 3 elements | 727.0 | 248.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.0 | 2,300.0 | 2.93× faster |
| Output reuse: amax | 512 × 3, float64 | 17,375.0 | 5,910.0 | 2.94× faster |
| nonzero | 1,024 elements | 4,594.0 | 1,562.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| linspace: dtype=float64 | 512 samples | 6,340.0 | 2,150.0 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,100.0 | 2.95× faster |
| empty like | 1,024 elements | 496.5 | 168.0 | 2.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,590.0 | 4,920.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 19,000.0 | 6,400.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,700.0 | 4,600.0 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 2,155.0 | 720.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,300.0 | 6,100.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| integer operator.add | 3 elements, int64 | 475.3 | 158.4 | 3.00× faster |
| negative | 3 elements | 407.2 | 135.4 | 3.01× faster |
| integer operator.power | 3 elements, int64 | 545.6 | 179.7 | 3.04× faster |
| integer subtract | 1,024 elements, int64 | 1,064.1 | 350.2 | 3.04× faster |
| around | 1,024 elements | 1,645.0 | 541.0 | 3.04× faster |
| sin | 3 elements | 468.1 | 153.9 | 3.04× faster |
| abs | 3 elements | 409.7 | 134.4 | 3.05× faster |
| reshape | 1,024 elements | 768.5 | 252.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 18,300.0 | 6,000.0 | 3.05× faster |
| where | 1,024 elements | 2,124.4 | 696.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| isneginf | 1,024 elements | 2,754.5 | 895.5 | 3.08× faster |
| reshape | 3 elements | 739.0 | 239.5 | 3.09× faster |
| flatnonzero | 1,024 elements | 5,082.0 | 1,646.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| argmin | 1,024 elements | 1,389.0 | 447.0 | 3.11× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,120.0 | 360.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.0 | 665.0 | 3.13× faster |
| integer add | 1,024 elements, int64 | 1,108.1 | 353.0 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,085.0 | 980.0 | 3.15× faster |
| diag | 3 elements | 1,170.5 | 371.5 | 3.15× faster |
| absolute | 3 elements | 431.8 | 136.9 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 409.0 | 128.2 | 3.19× faster |
| fliplr | 1,024 elements | 409.0 | 128.0 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,000.0 | 2,500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| unique: return counts | 512 elements | 13,395.0 | 4,180.0 | 3.20× faster |
| bool | scalar 1,024 | 280.5 | 87.5 | 3.21× faster |
| copy | 1,024 elements | 906.5 | 282.5 | 3.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: positive | 512 × 3, float64 | 1,100.0 | 340.0 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,695.0 | 2,990.0 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 413.6 | 127.4 | 3.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,405.0 | 740.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 965.5 | 297.0 | 3.25× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,520.0 | 1,080.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,800.0 | 3.26× faster |
| array equal | 1,024 elements | 3,434.5 | 1,052.0 | 3.26× faster |
| integer operator.negative | 3 elements, int64 | 417.5 | 127.8 | 3.27× faster |
| bool | scalar 3 | 284.5 | 87.0 | 3.27× faster |
| fliplr | 3 elements | 409.0 | 125.0 | 3.27× faster |
| isclose | 1,024 elements | 20,064.0 | 6,125.0 | 3.28× faster |
| take | 1,024 elements | 4,527.5 | 1,380.0 | 3.28× faster |
| linspace: retstep=True | 512 samples | 6,070.0 | 1,850.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,750.0 | 3.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,980.0 | 600.0 | 3.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,380.0 | 720.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 427.7 | 129.0 | 3.32× faster |
| array equiv | 1,024 elements | 3,705.5 | 1,114.5 | 3.32× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| linspace: dtype=int64 | 512 samples | 8,290.0 | 2,480.0 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.0 | 650.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 1,800.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 4,150.0 | 3.37× faster |
| linspace: dtype=bool | 512 samples | 7,845.0 | 2,325.0 | 3.37× faster |
| broadcast arrays | 3 elements | 1,316.0 | 390.0 | 3.37× faster |
| broadcast arrays | 1,024 elements | 1,314.0 | 388.5 | 3.38× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 630.0 | 3.40× faster |
| vstack | 1,024 elements | 3,302.5 | 972.0 | 3.40× faster |
| frombuffer.offset | 1,024 elements | 562.5 | 165.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 4,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| moveaxis | 1 × 3 | 2,452.0 | 721.0 | 3.40× faster |
| 2D vector unary plus | pre-existing rows | 425.6 | 125.0 | 3.40× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,555.0 | 750.0 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 417.0 | 122.4 | 3.41× faster |
| Arguments: index range | 512 × 3, float64 | 30,110.0 | 8,835.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,450.0 | 3,650.0 | 3.41× faster |
| frombuffer.offset | 3 elements | 556.0 | 163.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,100.0 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.0 | 4,100.0 | 3.43× faster |
| diag | 32 elements | 1,631.5 | 476.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,200.0 | 350.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,700.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,500.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,485.0 | 723.0 | 3.44× faster |
| 3D vector negation | pre-existing rows | 442.1 | 128.6 | 3.44× faster |
| ptp | 1,024 elements | 3,101.5 | 894.5 | 3.47× faster |
| Array method: min | 3 elements | 661.5 | 190.7 | 3.47× faster |
| integer operator.add | 1,024 elements, int64 | 1,188.8 | 342.4 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| sqrt | 3 elements | 419.0 | 120.4 | 3.48× faster |
| Arguments: searchsorted right | 8 elements | 1,010.0 | 290.0 | 3.48× faster |
| 2D vector negation | pre-existing rows | 438.3 | 125.8 | 3.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,780.0 | 510.0 | 3.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,670.0 | 1,910.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| array equal | 3 elements | 1,660.0 | 474.0 | 3.50× faster |
| eye | 32 × 32 | 1,777.5 | 507.5 | 3.50× faster |
| Arguments: take clip | 512 × 3, float64 | 6,300.0 | 1,795.0 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,027.9 | 292.5 | 3.51× faster |
| Array method: all | 1,024 elements | 2,633.4 | 745.4 | 3.53× faster |
| random.rand | 3 elements | 657.0 | 185.5 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,500.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,400.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,950.0 | 4,200.0 | 3.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,670.0 | 750.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| Array method: sum | 1,024 elements | 978.8 | 274.4 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,650.0 | 4,100.0 | 3.57× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,860.0 | 800.0 | 3.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,220.0 | 900.0 | 3.58× faster |
| cumsum | 1,024 elements | 4,274.0 | 1,194.5 | 3.58× faster |
| vstack | 3 elements | 2,478.0 | 691.0 | 3.59× faster |
| Output reuse: stack | 8 × 3, float64 | 2,870.0 | 800.0 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,230.0 | 342.6 | 3.59× faster |
| column stack | 3 elements | 2,364.5 | 657.5 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,000.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,400.0 | 1,775.0 | 3.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,550.0 | 700.0 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,845.0 | 1,330.0 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,390.0 | 930.0 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,100.0 | 3.66× faster |
| diff | 3 elements | 2,035.0 | 556.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,400.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 995.3 | 270.6 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,750.0 | 3.68× faster |
| flatnonzero | 3 elements | 1,123.5 | 305.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,400.0 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 993.2 | 268.6 | 3.70× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Array protocol: iter | 3 int64 elements | 609.5 | 163.9 | 3.72× faster |
| 2D vector addition | indexed row, tuple as left operand | 980.8 | 263.7 | 3.72× faster |
| Array method: max | 3 elements | 741.4 | 198.5 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 987.9 | 264.4 | 3.74× faster |
| unique: return index | 512 elements | 16,495.0 | 4,410.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| intp | scalar 1,024 | 322.5 | 86.0 | 3.75× faster |
| linspace: endpoint=False | 512 samples | 5,405.0 | 1,440.0 | 3.75× faster |
| distance | 1,024 elements | 3,255.8 | 867.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,475.0 | 3,585.0 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,040.0 | 1,340.0 | 3.76× faster |
| int64 | scalar 1,024 | 331.0 | 88.0 | 3.76× faster |
| integer operator.remainder | 3 elements, int64 | 696.0 | 184.9 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,950.0 | 3,700.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 974.7 | 258.1 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,350.0 | 3.78× faster |
| isposinf | 1,024 elements | 3,394.5 | 898.5 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 3,200.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,003.6 | 265.1 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,037.0 | 273.5 | 3.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 392.5 | 103.5 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,031.0 | 270.6 | 3.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,410.0 | 370.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 981.8 | 257.6 | 3.81× faster |
| intp | scalar 3 | 326.5 | 85.5 | 3.82× faster |
| 2D vector addition | indexed row, tuple as right operand | 997.3 | 261.1 | 3.82× faster |
| array equiv | 3 elements | 2,826.0 | 739.5 | 3.82× faster |
| take | 3 elements | 1,040.0 | 271.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,000.0 | 3,650.0 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,011.6 | 262.9 | 3.85× faster |
| clip | 1,024 elements | 2,695.2 | 700.2 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,026.5 | 266.4 | 3.85× faster |
| trace | 32 × 32 | 1,270.0 | 329.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| divmod | 3 elements | 1,165.1 | 302.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,017.2 | 263.2 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| diff | 1,024 elements | 2,830.0 | 728.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,600.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,900.0 | 3.89× faster |
| int64 | scalar 3 | 329.5 | 84.5 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,550.0 | 3,200.0 | 3.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,140.0 | 1,820.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,046.4 | 265.7 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,011.5 | 256.7 | 3.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,930.0 | 1,250.0 | 3.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,505.0 | 635.0 | 3.94× faster |
| allclose | 1,024 elements | 23,427.0 | 5,931.5 | 3.95× faster |
| rollaxis | 16 × 64 | 747.0 | 189.0 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| determinant | 32 × 32 | 10,654.0 | 2,693.9 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 789.9 | 199.5 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 837.7 | 210.9 | 3.97× faster |
| rollaxis | 1 × 3 | 743.5 | 187.0 | 3.98× faster |
| positive | 1,024 elements | 803.3 | 201.9 | 3.98× faster |
| eye | 2 × 2 | 1,554.5 | 389.0 | 4.00× faster |
| round | 1,024 elements | 1,698.2 | 424.9 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 799.9 | 200.1 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| amax | 1,024 elements | 1,600.0 | 399.5 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 787.3 | 196.2 | 4.01× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,090.0 | 520.0 | 4.02× faster |
| linalg.det | 32 × 32 | 10,948.0 | 2,719.3 | 4.03× faster |
| Output reuse: sum | 512 × 3, float64 | 8,200.0 | 2,035.0 | 4.03× faster |
| amin | 1,024 elements | 1,712.6 | 423.3 | 4.05× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 410.0 | 4.05× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,270.0 | 560.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 834.0 | 205.4 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 330.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 3,600.0 | 4.08× faster |
| stack | 1,024 elements | 3,326.1 | 814.4 | 4.08× faster |
| identity | 32 × 32 | 2,362.0 | 575.0 | 4.11× faster |
| Array method: any | 3 elements | 1,484.5 | 361.0 | 4.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 952.5 | 231.3 | 4.12× faster |
| 3D vector addition | existing row, tuple as right operand | 824.8 | 200.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,265.0 | 790.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,600.0 | 4.14× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 700.0 | 4.14× faster |
| ix  | 1,024 elements | 2,265.5 | 546.8 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,155.0 | 1,240.0 | 4.16× faster |
| trace | 1 × 3 | 1,237.0 | 297.5 | 4.16× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 833.0 | 200.3 | 4.16× faster |
| ravel multi index | 3 elements | 1,101.0 | 264.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| identity | 2 × 2 | 1,777.5 | 425.5 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 828.3 | 198.2 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| broadcast to | 1,024 elements | 2,380.0 | 566.5 | 4.20× faster |
| cross | 1,024 × 3 | 25,865.5 | 6,144.3 | 4.21× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 6,600.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,750.0 | 3,500.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,950.0 | 700.0 | 4.21× faster |
| meshgrid | two 32-element vectors | 13,874.0 | 3,277.0 | 4.23× faster |
| Array protocol: contains | 1,024 int64 elements | 2,564.6 | 603.7 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,750.0 | 880.0 | 4.26× faster |
| ix  | 3 elements | 2,262.4 | 528.9 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 2,850.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,690.0 | 2,260.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,050.0 | 3,500.0 | 4.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,790.0 | 880.0 | 4.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 2,850.0 | 4.32× faster |
| searchsorted | 1,024 elements | 16,059.5 | 3,718.5 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 801.8 | 184.6 | 4.34× faster |
| integer positive | 1,024 elements, int64 | 903.7 | 206.4 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 841.2 | 192.1 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 5,000.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D vector subtraction | existing row, tuple as left operand | 795.5 | 181.1 | 4.39× faster |
| 2D vector addition | existing row, tuple as left operand | 787.2 | 179.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 5,000.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,434.5 | 325.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,300.0 | 4.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 801.2 | 180.9 | 4.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,155.0 | 1,840.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,650.0 | 1,500.0 | 4.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,500.0 | 5,300.0 | 4.43× faster |
| integer true divide | 3 elements, int64 | 992.0 | 223.7 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,420.0 | 320.0 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,060.0 | 1,815.0 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 799.1 | 179.5 | 4.45× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,230.0 | 500.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| degrees | 1,024 elements | 1,990.2 | 444.9 | 4.47× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,450.0 | 5,000.0 | 4.49× faster |
| expand dims | 3 elements | 1,515.0 | 337.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,440.0 | 320.0 | 4.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,380.0 | 1,640.0 | 4.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,800.0 | 5,500.0 | 4.51× faster |
| full like | 3 elements | 1,194.5 | 264.5 | 4.52× faster |
| interp | 3 elements | 1,043.5 | 231.0 | 4.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,050.0 | 5,100.0 | 4.52× faster |
| 3D vector addition | existing row, tuple as left operand | 828.2 | 183.2 | 4.52× faster |
| matmul | 3 elements | 907.0 | 200.2 | 4.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,200.0 | 4,900.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 5,000.0 | 4.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,700.0 | 5,000.0 | 4.54× faster |
| integer divide | 3 elements, int64 | 1,013.7 | 221.8 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,150.0 | 250.0 | 4.60× faster |
| full | 3 elements | 877.5 | 190.5 | 4.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,700.0 | 4,900.0 | 4.63× faster |
| interp.unordered | 3 elements | 941.5 | 203.0 | 4.64× faster |
| broadcast to | 3 elements | 2,364.0 | 508.0 | 4.65× faster |
| 3D vector subtraction | existing row, tuple as left operand | 858.3 | 184.4 | 4.65× faster |
| rad2deg | 1,024 elements | 2,232.7 | 479.4 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,450.0 | 1,595.0 | 4.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| stack | 3 elements | 2,411.0 | 514.9 | 4.68× faster |
| outer | 1,024 elements | 22,217.5 | 4,741.0 | 4.69× faster |
| vecdot | 3 elements | 766.5 | 163.5 | 4.69× faster |
| Arguments: var correction | 512 × 3, float64 | 28,780.0 | 6,135.0 | 4.69× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,540.0 | 6,295.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,000.0 | 2,120.0 | 4.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,760.0 | 1,640.0 | 4.73× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,350.0 | 4.76× faster |
| broadcast shapes | 1,024 elements | 1,359.0 | 285.5 | 4.76× faster |
| full like | 1,024 elements | 1,520.5 | 319.0 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,390.0 | 6,150.0 | 4.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,960.0 | 410.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,200.0 | 4,200.0 | 4.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,200.0 | 4.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 4,800.0 | 4.81× faster |
| Output reuse: radians | 512 × 3, float64 | 2,890.0 | 600.0 | 4.82× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,110.0 | 230.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,700.0 | 4,900.0 | 4.84× faster |
| full | 1,024 elements | 1,237.5 | 255.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: var | 512 × 3, float64 | 30,010.0 | 6,170.0 | 4.86× faster |
| integer operator.positive | 1,024 elements, int64 | 948.7 | 194.8 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,700.0 | 4.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,100.0 | 4,700.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: std | 512 × 3, float64 | 31,185.0 | 6,340.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,750.0 | 6,240.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,305.0 | 670.0 | 4.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,700.0 | 750.0 | 4.93× faster |
| Arguments: std correction | 512 × 3, float64 | 30,495.0 | 6,155.0 | 4.95× faster |
| searchsorted | 3 elements | 1,043.0 | 210.5 | 4.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 23,800.0 | 4,800.0 | 4.96× faster |
| all | 1,024 elements | 3,414.5 | 685.4 | 4.98× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,425.0 | 2,090.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,550.0 | 6,085.0 | 5.02× faster |
| broadcast shapes | 3 elements | 1,379.5 | 274.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,350.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,150.0 | 1,400.0 | 5.11× faster |
| repeat | 3 elements | 1,017.5 | 199.0 | 5.11× faster |
| integer operator.true divide | 3 elements, int64 | 1,114.6 | 216.9 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| hstack | 1,024 elements | 3,106.8 | 600.5 | 5.17× faster |
| where | 3 elements | 933.8 | 180.2 | 5.18× faster |
| Array method: mean | 1,024 elements | 2,621.5 | 505.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,220.0 | 610.0 | 5.28× faster |
| fabs | 1,024 elements | 2,666.0 | 504.5 | 5.28× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: unique equal nan | 512 elements | 13,990.0 | 2,640.0 | 5.30× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,620.0 | 1,060.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 800.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 700.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 926.1 | 167.7 | 5.52× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,600.0 | 650.0 | 5.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,950.0 | 530.0 | 5.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,790.0 | 860.0 | 5.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,620.0 | 470.0 | 5.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,685.0 | 840.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,145.0 | 1,095.0 | 5.61× faster |
| array | 1,024 elements | 35,253.5 | 6,262.9 | 5.63× faster |
| Array protocol: repr | 1,024 int64 elements | 35,414.5 | 6,262.5 | 5.66× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 270.0 | 5.67× faster |
| meshgrid | two 3-element vectors | 12,541.5 | 2,212.5 | 5.67× faster |
| Output reuse: amin | 8 × 3, float64 | 2,270.0 | 400.0 | 5.67× faster |
| Output reuse: take | 512 × 3, float64 | 8,775.0 | 1,540.0 | 5.70× faster |
| Output reuse: amax | 8 × 3, float64 | 2,280.0 | 400.0 | 5.70× faster |
| argmax | 3 elements | 1,098.5 | 192.0 | 5.72× faster |
| argsort | 3 elements, non-monotonic | 1,282.0 | 222.5 | 5.76× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,320.0 | 1,270.0 | 5.76× faster |
| argmin | 3 elements | 1,107.0 | 192.0 | 5.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Array method: sum | 3 elements | 636.8 | 108.1 | 5.89× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,275.0 | 1,910.0 | 5.90× faster |
| sum | 1,024 elements | 1,737.1 | 291.4 | 5.96× faster |
| operator.matmul | 3 elements | 954.0 | 159.5 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,920.0 | 320.0 | 6.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,760.0 | 790.0 | 6.03× faster |
| repeat | 1,024 elements | 7,100.5 | 1,176.5 | 6.04× faster |
| ravel multi index | 1,024 elements | 6,160.0 | 1,015.0 | 6.07× faster |
| Output reuse: mean | 512 × 3, float64 | 12,115.0 | 1,990.0 | 6.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,835.0 | 12,025.0 | 6.14× faster |
| radians | 1,024 elements | 2,243.3 | 362.4 | 6.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,610.0 | 1,065.0 | 6.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,925.0 | 12,030.0 | 6.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,530.0 | 10,275.0 | 6.28× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| zeros like: dtype=bool | 512 elements | 1,260.0 | 200.0 | 6.30× faster |
| Output reuse: sum | 8 × 3, float64 | 2,080.0 | 330.0 | 6.30× faster |
| 2D vector cross product | pre-existing rows | 531.0 | 84.1 | 6.31× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,980.0 | 310.0 | 6.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,500.0 | 1,800.0 | 6.39× faster |
| argwhere | 1,024 elements | 7,117.5 | 1,112.6 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,490.0 | 3,180.0 | 6.44× faster |
| around | 3 elements | 1,133.0 | 175.5 | 6.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,100.0 | 480.0 | 6.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,745.0 | 730.0 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,990.0 | 2,140.0 | 6.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,075.0 | 470.0 | 6.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 220.0 | 6.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,585.0 | 10,400.0 | 6.59× faster |
| deg2rad | 1,024 elements | 2,133.8 | 323.0 | 6.61× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,330.0 | 500.0 | 6.66× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 300.0 | 6.67× faster |
| zeros like: dtype=bool | 8 elements | 1,340.0 | 200.0 | 6.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,985.0 | 4,900.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,940.0 | 430.0 | 6.84× faster |
| nansum | 1,024 elements, finite/NaN | 10,801.5 | 1,579.0 | 6.84× faster |
| Arguments: unique options | 512 elements | 33,310.0 | 4,850.0 | 6.87× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,200.0 | 4,100.0 | 6.88× faster |
| Output reuse: prod | 512 × 3, float64 | 7,345.0 | 1,065.0 | 6.90× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,560.0 | 370.0 | 6.92× faster |
| std | 1,024 elements | 12,466.5 | 1,800.5 | 6.92× faster |
| ones | 1,024 elements | 1,293.7 | 186.3 | 6.94× faster |
| Array method: mean | 3 elements | 2,322.0 | 332.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 210.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| Array method: all | 3 elements | 1,360.6 | 194.2 | 7.01× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,380.0 | 910.0 | 7.01× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.0 | 270.0 | 7.04× faster |
| ones like | 3 elements | 1,345.5 | 189.0 | 7.12× faster |
| inner | 3 elements | 947.0 | 132.5 | 7.15× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,940.0 | 2,910.0 | 7.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,620.0 | 500.0 | 7.24× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 319,030.0 | 44,005.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,100.0 | 700.0 | 7.29× faster |
| Arguments: interp period | 8 elements | 10,520.0 | 1,430.0 | 7.36× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,295.0 | 990.0 | 7.37× faster |
| ones like | 1,024 elements | 1,794.5 | 243.0 | 7.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 5,200.0 | 700.0 | 7.43× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,680.0 | 630.0 | 7.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Array method: any | 1,024 elements | 2,628.0 | 349.5 | 7.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,040.0 | 670.0 | 7.52× faster |
| round | 3 elements | 1,217.5 | 161.3 | 7.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,300.0 | 700.0 | 7.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,900.0 | 2,100.0 | 7.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,200.0 | 290.0 | 7.59× faster |
| prod | 3 elements | 1,470.0 | 193.0 | 7.62× faster |
| indices | 2 × 2 | 2,769.0 | 360.0 | 7.69× faster |
| zeros like | 1,024 elements | 1,360.7 | 176.8 | 7.70× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,780.0 | 230.0 | 7.74× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,970.0 | 250.0 | 7.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 2,000.0 | 7.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,340.0 | 675.0 | 7.91× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,650.0 | 4,000.0 | 7.91× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,920.0 | 620.0 | 7.94× faster |
| cumsum | 3 elements | 1,616.0 | 200.5 | 8.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,860.0 | 600.0 | 8.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| Output reuse: all | 8 × 3, float64 | 2,295.0 | 280.0 | 8.20× faster |
| mean | 1,024 elements | 3,428.0 | 417.5 | 8.21× faster |
| isneginf | 3 elements | 1,559.0 | 186.0 | 8.38× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 220.0 | 8.41× faster |
| Output reuse: any | 8 × 3, float64 | 2,360.0 | 280.0 | 8.43× faster |
| unique: return index | 8 elements | 5,480.0 | 650.0 | 8.43× faster |
| ones | 3 elements | 1,010.9 | 119.5 | 8.46× faster |
| random.uniform | 3 elements | 1,988.0 | 233.0 | 8.53× faster |
| hstack | 3 elements | 1,880.9 | 220.4 | 8.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| clip | 3 elements | 2,043.7 | 236.7 | 8.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| linspace | 1,024 elements | 6,386.6 | 734.8 | 8.69× faster |
| zeros like | 3 elements | 1,079.2 | 123.4 | 8.75× faster |
| dot | 3 elements | 769.0 | 87.4 | 8.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 190.0 | 8.95× faster |
| diagflat | 32 elements | 4,856.0 | 541.5 | 8.97× faster |
| linspace: dtype=int64 | 8 samples | 6,565.0 | 730.0 | 8.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| outer | 3 elements | 2,407.0 | 263.0 | 9.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,650.0 | 180.0 | 9.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,630.0 | 610.0 | 9.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,800.0 | 9.39× faster |
| 3D vector dot product | pre-existing rows | 779.3 | 82.9 | 9.40× faster |
| 2D vector dot product | pre-existing rows | 772.0 | 82.1 | 9.40× faster |
| any | 3 elements | 2,365.0 | 251.5 | 9.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,100.0 | 1,900.0 | 9.53× faster |
| interp.periodic | 3 elements | 11,577.0 | 1,207.0 | 9.59× faster |
| tile | 1,024 elements | 3,354.0 | 347.5 | 9.65× faster |
| ptp | 3 elements | 2,598.5 | 269.0 | 9.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,900.0 | 9.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,530.0 | 560.0 | 9.88× faster |
| diagflat | 3 elements | 4,330.5 | 437.5 | 9.90× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,570.0 | 560.0 | 9.95× faster |
| amin | 3 elements | 1,403.9 | 138.8 | 10.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,090.0 | 2,180.0 | 10.13× faster |
| amax | 3 elements | 1,358.6 | 132.9 | 10.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,460.0 | 240.0 | 10.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,265.0 | 2,160.0 | 10.31× faster |
| linspace: dtype=float64 | 8 samples | 5,805.0 | 560.0 | 10.37× faster |
| cumprod | 3 elements | 1,456.2 | 139.5 | 10.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,080.0 | 2,010.0 | 10.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,100.0 | 200.0 | 10.50× faster |
| isposinf | 3 elements | 1,989.0 | 183.5 | 10.84× faster |
| sum | 3 elements | 1,448.1 | 132.9 | 10.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 20,750.0 | 1,900.0 | 10.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,125.0 | 5,445.0 | 11.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,955.0 | 5,035.0 | 11.11× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,565.0 | 5,445.0 | 11.31× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,310.0 | 380.0 | 11.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,805.0 | 4,910.0 | 11.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,645.0 | 320.0 | 11.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,450.0 | 390.0 | 11.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,770.0 | 330.0 | 11.42× faster |
| Output reuse: all | 512 × 3, float64 | 10,770.0 | 940.0 | 11.46× faster |
| squared length | 3 elements | 817.4 | 71.2 | 11.48× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,520.0 | 5,180.0 | 11.49× faster |
| linspace: dtype=bool | 8 samples | 6,210.0 | 540.0 | 11.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,155.0 | 5,105.0 | 11.59× faster |
| unique: axis=0, return counts | 512 × 2 | 229,940.0 | 19,470.0 | 11.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,955.0 | 5,060.0 | 11.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,425.0 | 1,465.0 | 11.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,605.0 | 5,080.0 | 11.93× faster |
| mean | 3 elements | 2,864.5 | 236.5 | 12.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,670.0 | 220.0 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 1,100.0 | 12.45× faster |
| unique: axis=0, return index | 512 × 2 | 243,565.0 | 19,415.0 | 12.55× faster |
| linspace: retstep=True | 8 samples | 5,230.0 | 415.0 | 12.60× faster |
| linspace: endpoint=False | 8 samples | 4,845.0 | 380.0 | 12.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 266,425.0 | 20,085.0 | 13.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,300.0 | 1,000.0 | 13.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,450.0 | 1,000.0 | 13.45× faster |
| tile | 3 elements | 2,721.0 | 202.0 | 13.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 1,000.0 | 13.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,520.0 | 260.0 | 13.54× faster |
| unravel index | 1,024 elements | 15,382.5 | 1,134.0 | 13.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| 3D vector squared length | pre-existing rows | 950.0 | 68.9 | 13.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,950.0 | 1,000.0 | 13.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| nansum | 3 elements, finite/NaN | 5,318.0 | 379.0 | 14.03× faster |
| distance | 3 elements | 2,070.8 | 146.9 | 14.10× faster |
| Output reuse: mean | 8 × 3, float64 | 4,590.0 | 320.0 | 14.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,400.0 | 1,000.0 | 14.40× faster |
| 2D vector squared length | pre-existing rows | 991.7 | 67.5 | 14.69× faster |
| squared distance | 3 elements | 1,310.8 | 89.2 | 14.70× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,665.0 | 4,030.0 | 14.81× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,710.0 | 4,030.0 | 14.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,850.0 | 1,000.0 | 14.85× faster |
| determinant | 3 × 3 | 2,830.0 | 188.9 | 14.98× faster |
| linalg.det | 3 × 3 | 2,852.3 | 189.7 | 15.04× faster |
| any | 1,024 elements | 3,841.0 | 251.5 | 15.27× faster |
| all | 3 elements | 2,110.6 | 137.7 | 15.33× faster |
| argwhere | 3 elements | 2,310.8 | 149.5 | 15.46× faster |
| roll | 1,024 elements | 8,225.0 | 531.5 | 15.48× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,935.0 | 3,860.0 | 15.53× faster |
| Output reuse: var | 8 × 3, float64 | 11,165.0 | 710.0 | 15.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,431.9 | 91.0 | 15.74× faster |
| linalg.norm | 3 elements | 1,527.3 | 96.2 | 15.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,135.0 | 1,000.0 | 16.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,075.0 | 190.0 | 16.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,270.0 | 3,785.0 | 16.19× faster |
| 2D vector distance | pre-existing rows | 2,313.3 | 137.7 | 16.80× faster |
| 3D vector distance | pre-existing rows | 2,362.9 | 140.0 | 16.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 800.0 | 17.00× faster |
| Output reuse: std | 8 × 3, float64 | 11,625.0 | 680.0 | 17.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 800.0 | 17.31× faster |
| random.randint | 3 elements | 4,839.5 | 279.5 | 17.31× faster |
| 2D vector length (norm) | pre-existing rows | 1,569.9 | 89.6 | 17.52× faster |
| 2D vector squared distance | pre-existing rows | 1,523.3 | 86.8 | 17.55× faster |
| unique: return counts | 8 elements | 9,850.0 | 550.0 | 17.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,770.0 | 210.0 | 17.95× faster |
| roll | 3 elements | 7,840.0 | 432.5 | 18.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,810.0 | 320.0 | 18.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,650.0 | 750.0 | 18.20× faster |
| normalize | 3 elements | 2,342.5 | 128.0 | 18.30× faster |
| 3D vector squared distance | pre-existing rows | 1,593.1 | 84.9 | 18.76× faster |
| nanmax | 3 elements, finite/NaN | 3,038.5 | 160.5 | 18.93× faster |
| 2D vector normalization | pre-existing rows | 2,432.2 | 125.5 | 19.38× faster |
| nanmin | 3 elements, finite/NaN | 3,007.5 | 154.5 | 19.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,490.0 | 2,880.0 | 19.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 700.0 | 20.14× faster |
| Output reuse: any | 512 × 3, float64 | 10,295.0 | 500.0 | 20.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 700.0 | 20.71× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,600.0 | 700.0 | 20.86× faster |
| Arguments: unique equal nan | 8 elements | 9,690.0 | 460.0 | 21.07× faster |
| linspace | 3 elements | 5,210.8 | 247.0 | 21.10× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,045.0 | 900.0 | 21.16× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,850.0 | 700.0 | 21.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 700.0 | 21.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 700.0 | 21.43× faster |
| Arguments: unique options | 8 elements | 17,240.0 | 800.0 | 21.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,245.0 | 240.0 | 21.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,175.0 | 2,500.0 | 22.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,730.0 | 2,490.0 | 22.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,200.0 | 700.0 | 23.14× faster |
| 3D vector normalization | pre-existing rows | 2,960.6 | 127.9 | 23.15× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,240.0 | 485.0 | 23.18× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,750.0 | 700.0 | 23.93× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,265.0 | 2,350.0 | 24.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 500.0 | 24.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 500.0 | 24.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,965.0 | 440.0 | 24.92× faster |
| Arguments: var correction | 8 × 3, float64 | 11,215.0 | 450.0 | 24.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 500.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,877.9 | 72.3 | 25.97× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,170.0 | 460.0 | 26.46× faster |
| Arguments: std correction | 8 × 3, float64 | 11,325.0 | 420.0 | 26.96× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,990.0 | 420.0 | 28.55× faster |
| unique | 3 elements | 7,600.0 | 255.2 | 29.78× faster |
| std | 3 elements | 10,432.5 | 295.5 | 35.30× faster |
| isclose | 3 elements | 15,467.5 | 414.0 | 37.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,275.0 | 970.0 | 42.55× faster |
| unique: axis=0, return index | 8 × 2 | 34,165.0 | 650.0 | 52.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,130.0 | 910.0 | 55.09× faster |
| unique: axis=0, return counts | 8 × 2 | 39,100.0 | 660.0 | 59.24× faster |
| allclose | 3 elements | 18,901.0 | 267.0 | 70.79× faster |
| cross | 3 elements | 17,118.5 | 132.4 | 129.29× faster |
| 3D vector cross product | pre-existing rows | 19,085.0 | 139.0 | 137.30× faster |
| Array protocol: repr | 3 int64 elements | 23,738.0 | 109.5 | 216.79× faster |
| coplanar | 4 points | 22,335.5 | 69.0 | 323.70× faster |
| coplanar | 1,024 points | 1,572,159.5 | 2,062.0 | 762.44× faster |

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
